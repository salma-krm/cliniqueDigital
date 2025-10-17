package org.cliniquedigitale.domaine.repositories.interfaces;

import org.cliniquedigitale.domaine.entities.Staff;
import java.util.List;

public interface StaffRepo {
    Staff create(Staff staff);
    Staff getById(Long id);
    List<Staff> getAll();
    Staff update(Staff staff);
    void delete(Long id);

}
