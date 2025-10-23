package org.cliniquedigitale.domaine.repositories.interfaces;

import org.cliniquedigitale.domaine.entities.Doctor;

import java.util.List;

public interface DoctorRepo {
    Doctor create(Doctor doctor);
    Doctor getById(Long id);
    Doctor getDoctorByUserId(Long id);
    Doctor getByName(String firstName);
    List<Doctor> getAll();
    Doctor update(Doctor doctor);
    void delete(Long id);
    Doctor getByRegistration(String registration);
}
