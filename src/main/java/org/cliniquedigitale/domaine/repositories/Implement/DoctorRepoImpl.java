package org.cliniquedigitale.domaine.repositories.Implement;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.NoResultException;
import jakarta.persistence.Persistence;
import org.cliniquedigitale.domaine.entities.Doctor;
import org.cliniquedigitale.domaine.repositories.interfaces.DoctorRepo;

import java.util.List;

@ApplicationScoped
public class DoctorRepoImpl implements DoctorRepo {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("default");
    private final EntityManager em = emf.createEntityManager();

    @Override
    public Doctor create(Doctor doctor) {
        try {
            em.getTransaction().begin();
            em.persist(doctor);
            em.getTransaction().commit();
            return doctor;
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        }
    }

    @Override
    public Doctor getById(Long id) {
        return em.find(Doctor.class, id);
    }
@Override

public Doctor getDoctorByUserId(Long id) {
    try {
        return em.createQuery(
                        "SELECT d FROM Doctor d WHERE d.id = :id",
                        Doctor.class
                )
                .setParameter("id", id)
                .getSingleResult();
    } catch (NoResultException e) {
        return null;
    }
}



    @Override
    public List<Doctor> getAll() {
        return em.createQuery("SELECT d FROM Doctor d", Doctor.class).getResultList();
    }

    @Override
    public Doctor update(Doctor doctor) {
        try {
            em.getTransaction().begin();
            Doctor updated = em.merge(doctor);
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
            Doctor d = em.find(Doctor.class, id);
            if (d != null) em.remove(d);
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        }
    }

    @Override
    public Doctor getByRegistration(String registration) {
        try {
            return em.createQuery("SELECT d FROM Doctor d WHERE d.registration = :reg", Doctor.class)
                    .setParameter("reg", registration)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }
    @Override
    public Doctor getByName(String firstName) {
        try {
            return em.createQuery(
                            "SELECT d FROM Doctor d WHERE d.firtName = :firstName ",
                            Doctor.class
                    )
                    .setParameter("firstName", firstName)
                    .getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }
}
