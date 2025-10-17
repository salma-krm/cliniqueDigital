package org.cliniquedigitale.domaine.repositories.Implement;

import jakarta.enterprise.context.ApplicationScoped;
import org.cliniquedigitale.domaine.entities.Speciality;
import org.cliniquedigitale.domaine.repositories.interfaces.SpecialityRepo;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import java.util.List;

@ApplicationScoped
public class SpecialityRepoImpl implements SpecialityRepo {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("default");
    private final EntityManager em = emf.createEntityManager();

    @Override
    public Speciality create(Speciality speciality) {
        em.getTransaction().begin();
        em.persist(speciality);
        em.getTransaction().commit();
        return speciality;
    }

    @Override
    public Speciality getById(Long id) {
        return em.find(Speciality.class, id);
    }

    @Override
    public List<Speciality> getAll() {
        return em.createQuery("SELECT s FROM Speciality s", Speciality.class).getResultList();
    }

    @Override
    public Speciality update(Speciality speciality) {
        em.getTransaction().begin();
        Speciality updated = em.merge(speciality);
        em.getTransaction().commit();
        return updated;
    }

    @Override
    public void delete(Long id) {
        em.getTransaction().begin();
        Speciality speciality = em.find(Speciality.class, id);
        if (speciality != null) {
            em.remove(speciality);
        }
        em.getTransaction().commit();
    }

    public void close() {
        em.close();
        emf.close();
    }
}
