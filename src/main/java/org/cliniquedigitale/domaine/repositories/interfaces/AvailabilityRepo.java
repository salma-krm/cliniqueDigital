package org.cliniquedigitale.domaine.repositories.interfaces;

import org.cliniquedigitale.domaine.entities.Availability;
import org.cliniquedigitale.domaine.entities.Doctor;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;

public interface AvailabilityRepo {
    Availability create(Availability availability);
    Availability findById(Long id);
    List<Availability> getAll();
    List<Availability> getAllByDoctor(Long doctorId);
    Availability update(Availability availability);
    void delete(Long id);
    Map<Doctor, List<LocalTime>> getDoctorsWithAvailabilityBySpeciality(String name, LocalDate date);
}