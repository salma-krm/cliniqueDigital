package org.cliniquedigitale.domaine.repositories.interfaces;

import org.cliniquedigitale.domaine.entities.Department;
import java.util.List;
import java.util.Optional;

public interface DepartmentRepo {
    Department create(Department department);
    Department getById(Long id);
    Optional<Department> findById(Long id);
    List<Department> getAll();
    Department update(Department department);
    void delete(Long id);
    boolean existsById(Long id);
}