package org.cliniquedigitale.domaine.repositories.Implement;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.TypedQuery;
import org.cliniquedigitale.domaine.entities.Availability;
import org.cliniquedigitale.domaine.repositories.interfaces.AvailabilityRepo;

import java.util.List;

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
            em.getTransaction().rollback();
            throw e;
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
            TypedQuery<Availability> query = em.createQuery("SELECT a FROM Availability a", Availability.class);
            return query.getResultList();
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
            em.getTransaction().rollback();
            throw e;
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
            em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }
}
