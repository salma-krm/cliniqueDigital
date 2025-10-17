package org.cliniquedigitale.helper;

import org.cliniquedigitale.domaine.entities.Availability;
import org.cliniquedigitale.domaine.model.availability.AvailabilityCreateDTO;
import org.cliniquedigitale.domaine.model.availability.AvailabilityDTO;
import org.cliniquedigitale.domaine.entities.Doctor;

public class AvailabilityMapper {

    public static Availability toEntity(AvailabilityCreateDTO dto, Doctor doctor) {
        Availability availability = new Availability();
        availability.setDay(dto.getDay());
        availability.setStartTime(dto.getStartTime());
        availability.setEndTime(dto.getEndTime());
        availability.setStatus(org.cliniquedigitale.enumeration.AvailabilityStatus.valueOf(dto.getStatus().toUpperCase()));
        availability.setDoctor(doctor);
        return availability;
    }

    public static AvailabilityDTO toDTO(Availability availability) {
        AvailabilityDTO dto = new AvailabilityDTO();
        dto.setId(availability.getId());
        dto.setDay(availability.getDay());
        dto.setStartTime(availability.getStartTime());
        dto.setEndTime(availability.getEndTime());
        dto.setStatus(availability.getStatus().name());
        if (availability.getDoctor() != null) {
            dto.setDoctorId(availability.getDoctor().getId());
            dto.setDoctorName(availability.getDoctor().getFirstName() + " " + availability.getDoctor().getLastName());
        }
        return dto;
    }
}
