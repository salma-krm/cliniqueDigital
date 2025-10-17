package org.cliniquedigitale.domaine.service;

import jakarta.inject.Inject;
import org.cliniquedigitale.domaine.entities.Availability;
import org.cliniquedigitale.domaine.entities.Doctor;
import org.cliniquedigitale.domaine.model.availability.*;
import org.cliniquedigitale.domaine.repositories.Implement.DoctorRepoImpl;
import org.cliniquedigitale.domaine.repositories.interfaces.AvailabilityRepo;
import org.cliniquedigitale.domaine.repositories.interfaces.DoctorRepo;
import org.cliniquedigitale.enumeration.AvailabilityStatus;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.stream.Collectors;

public class AvailabilityService {

    @Inject
    private AvailabilityRepo availabilityRepo;

    @Inject
    private DoctorRepo doctorRepo;

    // CREATE
    public AvailabilityDTO create(AvailabilityCreateDTO dto) {
        Availability availability = mapToEntity(dto);
        validateAvailability(availability);
        Availability saved = availabilityRepo.create(availability);
        return mapToDTO(saved);
    }

    // UPDATE
    public AvailabilityDTO update(AvailabilityUpdateDTO dto) {
        Availability availability = availabilityRepo.findById(dto.getId());
        if (availability == null) throw new IllegalArgumentException("Disponibilité introuvable");
        availability.setDay(dto.getDay());
        availability.setStartTime(dto.getStartTime());
        availability.setEndTime(dto.getEndTime());
        availability.setStatus(AvailabilityStatus.valueOf(dto.getStatus().toUpperCase()));
        Doctor doctor = doctorRepo.getById(dto.getDoctorId());
        availability.setDoctor(doctor);

        validateAvailability(availability);
        Availability updated = availabilityRepo.update(availability);
        return mapToDTO(updated);
    }

    // DELETE
    public void delete(Long id) {
        availabilityRepo.delete(id);
    }

    // FIND
    public AvailabilityDTO findById(Long id) {
        Availability availability = availabilityRepo.findById(id);
        return mapToDTO(availability);
    }

    // LIST
    public List<AvailabilityDTO> getAll() {
        return availabilityRepo.getAll().stream()
                .map(this::mapToDTO)
                .collect(Collectors.toList());
    }

    // ===== Mapping =====
    private Availability mapToEntity(AvailabilityCreateDTO dto) {
        Availability availability = new Availability();
        availability.setDay(dto.getDay());
        availability.setStartTime(dto.getStartTime());
        availability.setEndTime(dto.getEndTime());
        availability.setStatus(AvailabilityStatus.valueOf(dto.getStatus().toUpperCase()));
        Doctor doctor = doctorRepo.getById(dto.getDoctorId());
        availability.setDoctor(doctor);
        return availability;
    }

    private AvailabilityDTO mapToDTO(Availability entity) {
        if (entity == null) return null;
        AvailabilityDTO dto = new AvailabilityDTO();
        dto.setId(entity.getId());
        dto.setDay(entity.getDay());
        dto.setStartTime(entity.getStartTime());
        dto.setEndTime(entity.getEndTime());
        dto.setStatus(entity.getStatus().name());
        dto.setDoctorId(entity.getDoctor() != null ? entity.getDoctor().getId() : null);
        return dto;
    }

    // ===== Validation =====
    private void validateAvailability(Availability availability) {
        if (availability.getDay() == null) throw new IllegalArgumentException("Le jour est obligatoire.");
        if (availability.getStartTime() == null || availability.getEndTime() == null)
            throw new IllegalArgumentException("Heures début/fin obligatoires.");
        if (!availability.getStartTime().isBefore(availability.getEndTime()))
            throw new IllegalArgumentException("Heure de début doit être avant heure de fin.");
        if (availability.getDoctor() == null) throw new IllegalArgumentException("Médecin obligatoire.");
        if (availability.getStatus() == null) throw new IllegalArgumentException("Statut obligatoire.");
    }
}
