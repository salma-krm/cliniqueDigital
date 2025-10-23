package org.cliniquedigitale.domaine.service;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.cliniquedigitale.domaine.entities.Availability;
import org.cliniquedigitale.domaine.entities.Doctor;
import org.cliniquedigitale.domaine.model.availability.*;
import org.cliniquedigitale.domaine.model.doctor.DoctorDTO;
import org.cliniquedigitale.domaine.model.speciality.SpecialityDTO;
import org.cliniquedigitale.domaine.repositories.interfaces.AvailabilityRepo;
import org.cliniquedigitale.domaine.repositories.interfaces.DoctorRepo;
import org.cliniquedigitale.enumeration.AvailabilityStatus;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@ApplicationScoped
public class AvailabilityService {



    @Inject
    private AvailabilityRepo availabilityRepo;

    @Inject
    private DoctorRepo doctorRepo;

    public AvailabilityDTO create(AvailabilityCreateDTO dto, Long doctorId) {
        if (!dto.getDoctorId().equals(doctorId)) {
            throw new IllegalArgumentException("Vous ne pouvez créer que vos propres disponibilités");
        }

        Availability availability = mapToEntity(dto);
        validateAvailability(availability);
        Availability saved = availabilityRepo.create(availability);
        return mapToDTO(saved);
    }

    public AvailabilityDTO update(AvailabilityUpdateDTO dto, Long doctorId) {
        Availability availability = availabilityRepo.findById(dto.getId());
        if (availability == null) {
            throw new IllegalArgumentException("Disponibilité introuvable");
        }

        if (!availability.getDoctor().getId().equals(doctorId)) {
            throw new IllegalArgumentException("Vous ne pouvez modifier que vos propres disponibilités");
        }

        availability.setDay(dto.getDay());
        availability.setStartTime(dto.getStartTime());
        availability.setEndTime(dto.getEndTime());
        availability.setStatus(AvailabilityStatus.valueOf(dto.getStatus().toUpperCase()));

        validateAvailability(availability);
        Availability updated = availabilityRepo.update(availability);
        return mapToDTO(updated);
    }

    public void delete(Long id, Long doctorId) {
        Availability availability = availabilityRepo.findById(id);
        if (availability == null) {
            throw new IllegalArgumentException("Disponibilité introuvable");
        }

        if (!availability.getDoctor().getId().equals(doctorId)) {
            throw new IllegalArgumentException("Vous ne pouvez supprimer que vos propres disponibilités");
        }

        availabilityRepo.delete(id);
    }

    public AvailabilityDTO findById(Long id, Long doctorId) {
        Availability availability = availabilityRepo.findById(id);
        if (availability != null && !availability.getDoctor().getId().equals(doctorId)) {
            throw new IllegalArgumentException("Accès non autorisé");
        }
        return mapToDTO(availability);
    }

    public List<AvailabilityDTO> getAllByDoctor(Long doctorId) {
        return availabilityRepo.getAllByDoctor(doctorId).stream()
                .map(this::mapToDTO)
                .collect(Collectors.toList());
    }

    public List<AvailabilityDTO> getAll() {
        return availabilityRepo.getAll().stream()
                .map(this::mapToDTO)
                .collect(Collectors.toList());
    }

    private Availability mapToEntity(AvailabilityCreateDTO dto) {
        Availability availability = new Availability();
        availability.setDay(dto.getDay());
        availability.setStartTime(dto.getStartTime());
        availability.setEndTime(dto.getEndTime());
        availability.setStatus(AvailabilityStatus.valueOf(dto.getStatus().toUpperCase()));
        Doctor doctor = doctorRepo.getById(dto.getDoctorId());
        if (doctor == null) {
            throw new IllegalArgumentException("Docteur introuvable");
        }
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

    private void validateAvailability(Availability availability) {
        if (availability.getDay() == null) {
            throw new IllegalArgumentException("Le jour est obligatoire");
        }
        if (availability.getStartTime() == null || availability.getEndTime() == null) {
            throw new IllegalArgumentException("Heures début/fin obligatoires");
        }
        if (!availability.getStartTime().isBefore(availability.getEndTime())) {
            throw new IllegalArgumentException("L'heure de début doit être avant l'heure de fin");
        }
        if (availability.getDoctor() == null) {
            throw new IllegalArgumentException("Médecin obligatoire");
        }
        if (availability.getStatus() == null) {
            throw new IllegalArgumentException("Statut obligatoire");
        }
    }public Map<DoctorDTO, List<LocalTime>> getDoctorsWithAvailabilityBySpeciality(String name, LocalDate date) {
        Map<Doctor, List<LocalTime>> entityMap = availabilityRepo.getDoctorsWithAvailabilityBySpeciality(name, date);

        Map<DoctorDTO, List<LocalTime>> dtoMap = new LinkedHashMap<>();

        for (Map.Entry<Doctor, List<LocalTime>> entry : entityMap.entrySet()) {
            DoctorDTO doctorDTO = mapDoctorToDTO(entry.getKey());
            dtoMap.put(doctorDTO, entry.getValue());
        }

        return dtoMap;
    }


    private DoctorDTO mapDoctorToDTO(Doctor doctor) {
        DoctorDTO dto = new DoctorDTO();
        dto.setId(doctor.getId());
        dto.setFirstName(doctor.getFirstName());
        dto.setLastName(doctor.getLastName());
        dto.setEmail(doctor.getEmail());

        if (doctor.getSpeciality() != null) {
            SpecialityDTO specialityDTO = new SpecialityDTO();
            specialityDTO.setId(doctor.getSpeciality().getId());
            specialityDTO.setName(doctor.getSpeciality().getName());
            dto.setSpeciality(specialityDTO);
        }

        return dto;
    }


}