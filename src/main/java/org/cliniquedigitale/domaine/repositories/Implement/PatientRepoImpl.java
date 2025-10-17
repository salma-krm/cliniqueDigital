package org.cliniquedigitale.domaine.repositories.Implement;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.*;
import org.cliniquedigitale.domaine.entities.Patient;
import org.cliniquedigitale.domaine.repositories.interfaces.PatientRepo;

import java.util.List;
@ApplicationScoped
public class PatientRepoImpl implements PatientRepo {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("default");
    private final EntityManager em = emf.createEntityManager();

    @Override
    public Patient create(Patient patient) {
        try {
            em.getTransaction().begin();
            em.persist(patient);
            em.getTransaction().commit();
            return patient;
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        }
    }

    @Override
    public Patient getById(Long id) {
        return em.find(Patient.class, id);
    }

    @Override
    public List<Patient> getAll() {
        return em.createQuery("SELECT p FROM Patient p", Patient.class).getResultList();
    }

    @Override
    public Patient update(Patient patient) {
        try {
            em.getTransaction().begin();
            Patient updated = em.merge(patient);
            em.getTransaction().commit();
            return updated;
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        }
    }

    @Override
    public void delete(Long id) {
        try {
            em.getTransaction().begin();
            Patient p = em.find(Patient.class, id);
            if (p != null) em.remove(p);
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        }
    }

    @Override
    public boolean existsByEmail(String email) {
        Long count = em.createQuery("SELECT COUNT(p) FROM Patient p WHERE p.email = :email", Long.class)
                .setParameter("email", email)
                .getSingleResult();
        return count != null && count > 0;
    }

    @Override
    public boolean existsByCin(String cin) {
        Long count = em.createQuery("SELECT COUNT(p) FROM Patient p WHERE p.cin = :cin", Long.class)
                .setParameter("cin", cin)
                .getSingleResult();
        return count != null && count > 0;
    }
}
