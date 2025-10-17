package org.cliniquedigitale.domaine.repositories.Implement;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import org.cliniquedigitale.domaine.entities.Staff;
import org.cliniquedigitale.domaine.repositories.interfaces.StaffRepo;
import java.util.List;

@ApplicationScoped
public class StaffRepoImpl implements StaffRepo {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("default");
    private final EntityManager em = emf.createEntityManager();

    @Override
    public Staff create(Staff staff) {
        try {
            em.getTransaction().begin();
            em.persist(staff);
            em.getTransaction().commit();
            return staff;
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        }
    }

    @Override
    public Staff getById(Long id) {
        return em.find(Staff.class, id);
    }

    @Override
    public List<Staff> getAll() {
        return em.createQuery("SELECT s FROM Staff s", Staff.class).getResultList();
    }

    @Override
    public Staff update(Staff staff) {
        try {
            em.getTransaction().begin();
            Staff updated = em.merge(staff);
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
            Staff staff = em.find(Staff.class, id);
            if (staff != null) em.remove(staff);
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        }
    }
}
