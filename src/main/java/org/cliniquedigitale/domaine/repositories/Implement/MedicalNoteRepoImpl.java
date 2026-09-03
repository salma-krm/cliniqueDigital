package org.cliniquedigitale.domaine.repositories.Implement;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import org.cliniquedigitale.domaine.entities.Appointment;
import org.cliniquedigitale.domaine.entities.Doctor;
import org.cliniquedigitale.domaine.entities.MedicalNote;
import org.cliniquedigitale.domaine.repositories.interfaces.MedicalNoteRepo;

import java.util.List;

@ApplicationScoped
public class MedicalNoteRepoImpl implements MedicalNoteRepo {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("default");

    @Override
    public MedicalNote create(MedicalNote note) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();

            // Re-attach doctor & appointment by their ids (they arrive detached / id-only)
            Doctor doctor = em.find(Doctor.class, note.getDoctor().getId());
            Appointment appointment = em.find(Appointment.class, note.getAppointment().getId());
            if (doctor == null) throw new IllegalArgumentException("Docteur introuvable en base");
            if (appointment == null) throw new IllegalArgumentException("Rendez-vous introuvable en base");

            note.setDoctor(doctor);
            note.setAppointment(appointment);

            em.persist(note);
            em.getTransaction().commit();
            return note;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw new RuntimeException("Erreur lors de la création de la note médicale", e);
        } finally {
            em.close();
        }
    }

    @Override
    public MedicalNote update(MedicalNote note) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();
            MedicalNote merged = em.merge(note);
            em.getTransaction().commit();
            return merged;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw new RuntimeException("Erreur lors de la mise à jour de la note médicale", e);
        } finally {
            em.close();
        }
    }

    @Override
    public void delete(Long id) {
        EntityManager em = emf.createEntityManager();
        try {
            em.getTransaction().begin();
            MedicalNote n = em.find(MedicalNote.class, id);
            if (n != null) em.remove(n);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw new RuntimeException("Erreur lors de la suppression de la note médicale", e);
        } finally {
            em.close();
        }
    }

    @Override
    public MedicalNote findById(Long id) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT n FROM MedicalNote n " +
                                    "LEFT JOIN FETCH n.appointment a " +
                                    "LEFT JOIN FETCH a.patient " +
                                    "LEFT JOIN FETCH n.doctor " +
                                    "WHERE n.id = :id", MedicalNote.class)
                    .setParameter("id", id)
                    .getResultStream().findFirst().orElse(null);
        } finally {
            em.close();
        }
    }

    @Override
    public List<MedicalNote> findAll() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT n FROM MedicalNote n " +
                                    "LEFT JOIN FETCH n.appointment a " +
                                    "LEFT JOIN FETCH a.patient " +
                                    "LEFT JOIN FETCH n.doctor " +
                                    "ORDER BY n.id DESC", MedicalNote.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<MedicalNote> findByDoctorId(Long doctorId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery(
                            "SELECT n FROM MedicalNote n " +
                                    "LEFT JOIN FETCH n.appointment a " +
                                    "LEFT JOIN FETCH a.patient " +
                                    "LEFT JOIN FETCH n.doctor " +
                                    "WHERE n.doctor.id = :did " +
                                    "ORDER BY n.id DESC", MedicalNote.class)
                    .setParameter("did", doctorId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}
