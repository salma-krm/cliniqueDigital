package org.cliniquedigitale.domaine.repositories.interfaces;

import org.cliniquedigitale.domaine.entities.Availability;

import java.util.List;

public interface AvailabilityRepo {
    Availability create(Availability availability);
    Availability findById(Long id);
    List<Availability> getAll();
    Availability update(Availability speciality);
    void delete(Long id);
}
