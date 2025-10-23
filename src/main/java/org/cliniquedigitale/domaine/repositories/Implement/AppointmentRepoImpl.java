package org.cliniquedigitale.domaine.repositories.Implement;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.*;
import org.cliniquedigitale.domaine.entities.Appointment;
import org.cliniquedigitale.domaine.entities.Doctor;
import org.cliniquedigitale.domaine.entities.Patient;
import org.cliniquedigitale.domaine.repositories.interfaces.AppointmentRepo;
import org.cliniquedigitale.enumeration.AppointmentStatus;

import java.time.LocalDateTime;
import java.util.List;

@ApplicationScoped
public class AppointmentRepoImpl implements AppointmentRepo {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("default");

    @Override
    public Appointment create(Appointment appointment) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();

            Doctor attachedDoctor = em.find(Doctor.class, appointment.getDoctor().getId());
            Patient attachedPatient = em.find(Patient.class, appointment.getPatient().getId());

            if (attachedDoctor == null) throw new IllegalArgumentException("Doctor introuvable en base");
            if (attachedPatient == null) throw new IllegalArgumentException("Patient introuvable en base");

            appointment.setDoctor(attachedDoctor);
            appointment.setPatient(attachedPatient);

            em.persist(appointment);

            em.getTransaction().commit();
            return appointment;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw new RuntimeException("Erreur lors de la création du rendez-vous", e);
        } finally {
            em.close();
        }
    }

    @Override
    public Appointment update(Appointment appointment) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();
            Appointment updated = em.merge(appointment);
            em.getTransaction().commit();
            return updated;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw new RuntimeException("Erreur lors de la mise à jour du rendez-vous", e);
        } finally {
            em.close();
        }
    }

    @Override
    public void delete(Long id) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();
            Appointment a = em.find(Appointment.class, id);
            if (a != null) em.remove(a);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw new RuntimeException("Erreur lors de la suppression", e);
        } finally {
            em.close();
        }
    }

    @Override
    public Appointment findById(Long id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.find(Appointment.class, id);
        } finally {
            em.close();
        }
    }

    @Override
    public List<Appointment> findAll() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("SELECT a FROM Appointment a", Appointment.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Appointment> findByPatientId(Long patientId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT a FROM Appointment a " +
                                    "JOIN FETCH a.doctor d " +
                                    "LEFT JOIN FETCH d.speciality s " +
                                    "WHERE a.patient.id = :pid", Appointment.class)
                    .setParameter("pid", patientId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Appointment> findByDoctorId(Long doctorId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT a FROM Appointment a WHERE a.doctor.id = :doctorId",
                            Appointment.class)
                    .setParameter("doctorId", doctorId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Appointment> getByPatientId(Long patientId) {
        EntityManager em = null;
        List<Appointment> appointments = null;

        try {
            em = emf.createEntityManager();
            appointments = em.createQuery(
                            "SELECT a FROM Appointment a " +
                                    "LEFT JOIN FETCH a.doctor d " +
                                    "LEFT JOIN FETCH d.speciality " +
                                    "LEFT JOIN FETCH a.patient " +
                                    "WHERE a.patient.id = :pid", Appointment.class)
                    .setParameter("pid", patientId)
                    .getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("Erreur lors de la récupération des rendez-vous du patient", e);
        } finally {
            if (em != null && em.isOpen()) {
                em.close();
            }
        }

        return appointments;
    }

    @Override
    public List<Appointment> getByDoctorId(Long doctorId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT a FROM Appointment a WHERE a.doctor.id = :did", Appointment.class)
                    .setParameter("did", doctorId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public boolean isTimeSlotBooked(Long doctorId, LocalDateTime startTime) {
        EntityManager em = emf.createEntityManager();
        try {
            Long count = em.createQuery(
                            "SELECT COUNT(a) FROM Appointment a " +
                                    "WHERE a.doctor.id = :doctorId " +
                                    "AND a.startAt = :startTime " +
                                    "AND a.status != :cancelled",
                            Long.class)
                    .setParameter("doctorId", doctorId)
                    .setParameter("startTime", startTime)
                    .setParameter("cancelled", AppointmentStatus.CANCELLED)
                    .getSingleResult();

            return count > 0;
        } finally {
            em.close();
        }
    }
}