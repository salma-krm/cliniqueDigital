package org.cliniquedigitale.domaine.repositories.interfaces;

import org.cliniquedigitale.domaine.entities.Speciality;
import java.util.List;

public interface SpecialityRepo {
    Speciality create(Speciality speciality);
    Speciality getById(Long id);
    List<Speciality> getAll();
    Speciality update(Speciality speciality);
    void delete(Long id);
}
