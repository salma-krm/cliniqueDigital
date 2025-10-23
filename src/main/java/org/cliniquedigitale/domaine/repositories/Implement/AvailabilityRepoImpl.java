package org.cliniquedigitale.domaine.repositories.Implement;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.TypedQuery;
import org.cliniquedigitale.domaine.entities.Availability;
import org.cliniquedigitale.domaine.entities.Doctor;
import org.cliniquedigitale.domaine.repositories.interfaces.AvailabilityRepo;
import org.cliniquedigitale.enumeration.AppointmentStatus;
import org.cliniquedigitale.enumeration.AvailabilityStatus;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@ApplicationScoped
public class AvailabilityRepoImpl implements AvailabilityRepo {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("default");

    @Override
    public Availability create(Availability availability) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(availability);
            em.getTransaction().commit();
            return availability;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("Erreur lors de la création de la disponibilité", e);
        } finally {
            em.close();
        }
    }

    @Override
    public Availability findById(Long id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.find(Availability.class, id);
        } finally {
            em.close();
        }
    }

    @Override
    public List<Availability> getAll() {
        EntityManager em = emf.createEntityManager();
        try {
            TypedQuery<Availability> query = em.createQuery(
                    "SELECT a FROM Availability a ORDER BY a.day DESC, a.startTime",
                    Availability.class
            );
            return query.getResultList();
        } catch (Exception e) {
            throw new RuntimeException("Erreur lors de la récupération des disponibilités", e);
        } finally {
            em.close();
        }
    }

    @Override
    public List<Availability> getAllByDoctor(Long doctorId) {
        EntityManager em = emf.createEntityManager();
        try {
            TypedQuery<Availability> query = em.createQuery(
                    "SELECT a FROM Availability a WHERE a.doctor.id = :doctorId ORDER BY a.day DESC, a.startTime",
                    Availability.class
            );
            query.setParameter("doctorId", doctorId);
            return query.getResultList();
        } catch (Exception e) {
            throw new RuntimeException("Erreur lors de la récupération des disponibilités du docteur", e);
        } finally {
            em.close();
        }
    }

    @Override
    public Availability update(Availability availability) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();
            Availability updated = em.merge(availability);
            em.getTransaction().commit();
            return updated;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("Erreur lors de la mise à jour de la disponibilité", e);
        } finally {
            em.close();
        }
    }

    @Override
    public void delete(Long id) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();
            Availability availability = em.find(Availability.class, id);
            if (availability != null) {
                em.remove(availability);
            }
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("Erreur lors de la suppression de la disponibilité", e);
        } finally {
            em.close();
        }
    }

    @Override
    public Map<Doctor, List<LocalTime>> getDoctorsWithAvailabilityBySpeciality(String specialityName, LocalDate date) {
        EntityManager em = emf.createEntityManager();
        try {
            TypedQuery<Doctor> doctorQuery = em.createQuery(
                    "SELECT DISTINCT d FROM Doctor d " +
                            "JOIN d.speciality s " +
                            "WHERE s.name = :name",
                    Doctor.class
            );
            doctorQuery.setParameter("name", specialityName);
            List<Doctor> doctors = doctorQuery.getResultList();

            Map<Doctor, List<LocalTime>> result = new LinkedHashMap<>();

            for (Doctor doctor : doctors) {
                TypedQuery<Availability> availQuery = em.createQuery(
                        "SELECT a FROM Availability a " +
                                "WHERE a.doctor.id = :doctorId AND a.day = :date " +
                                "AND a.status = :status " +
                                "ORDER BY a.startTime",
                        Availability.class
                );
                availQuery.setParameter("doctorId", doctor.getId());
                availQuery.setParameter("date", date);
                availQuery.setParameter("status", AvailabilityStatus.AVAILABLE);

                List<Availability> availabilities = availQuery.getResultList();
                List<LocalTime> creneaux = generateTimeSlots(availabilities, doctor.getId(), date, em);

                if (!creneaux.isEmpty()) {
                    result.put(doctor, creneaux);
                }
            }

            return result;
        } finally {
            em.close();
        }
    }

    private List<LocalTime> generateTimeSlots(List<Availability> availabilities, Long doctorId, LocalDate date, EntityManager em) {
        List<LocalTime> creneaux = new ArrayList<>();

        for (Availability a : availabilities) {
            LocalTime start = a.getStartTime();
            LocalTime end = a.getEndTime();

            while (!start.plusMinutes(30).isAfter(end)) {
                LocalTime slotEnd = start.plusMinutes(30);
                LocalDateTime slotDateTime = LocalDateTime.of(date, start);

                Long count = em.createQuery(
                                "SELECT COUNT(ap) FROM Appointment ap " +
                                        "WHERE ap.doctor.id = :doctorId " +
                                        "AND ap.startAt = :startTime " +
                                        "AND ap.status != :cancelled",
                                Long.class)
                        .setParameter("doctorId", doctorId)
                        .setParameter("startTime", slotDateTime)
                        .setParameter("cancelled", AppointmentStatus.CANCELLED)
                        .getSingleResult();

                if (count == 0) {
                    creneaux.add(start);
                }

                start = slotEnd.plusMinutes(5);
            }
        }

        return creneaux;
    }
}