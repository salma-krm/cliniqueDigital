package org.cliniquedigitale.domaine.repositories.Implement;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import org.cliniquedigitale.domaine.entities.Department;
import org.cliniquedigitale.domaine.repositories.interfaces.DepartmentRepo;

import java.util.List;
import java.util.Optional;

@ApplicationScoped
public class DepartementRepoImpl implements DepartmentRepo {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("default");
    private final EntityManager em = emf.createEntityManager();

    @Override
    @Transactional
    public Department create(Department department) {
        em.persist(department);
        return department;
    }

    @Override
    public Department getById(Long id) {
        return em.find(Department.class, id);
    }

    @Override
    public Optional<Department> findById(Long id) {
        Department department = em.find(Department.class, id);
        return Optional.ofNullable(department);
    }

    @Override
    public boolean existsById(Long id) {
        Long count = em.createQuery(
                        "SELECT COUNT(d) FROM Department d WHERE d.id = :id", Long.class)
                .setParameter("id", id)
                .getSingleResult();
        return count > 0;
    }

    @Override
    public List<Department> getAll() {
        return em.createQuery("SELECT d FROM Department d ORDER BY d.name", Department.class)
                .getResultList();
    }

    @Override
    @Transactional
    public Department update(Department department) {
        return em.merge(department);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        Department dept = em.find(Department.class, id);
        if (dept != null) {
            em.remove(dept);
        }
    }
}
