package org.cliniquedigitale.domaine.repositories.interfaces;

import org.cliniquedigitale.domaine.entities.Patient;
import java.util.List;

public interface PatientRepo {
    Patient create(Patient patient);
    Patient getById(Long id);
    List<Patient> getAll();
    Patient update(Patient patient);
    void delete(Long id);

    boolean existsByEmail(String email);
    boolean existsByCin(String cin);
}
