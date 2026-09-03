package org.cliniquedigitale.helper;

import jakarta.enterprise.context.ApplicationScoped;
import org.cliniquedigitale.domaine.entities.Patient;
import org.cliniquedigitale.domaine.model.PatientCreateDTO;
import org.cliniquedigitale.domaine.model.PatientDTO;
import org.cliniquedigitale.enumeration.BloodType;
import org.cliniquedigitale.enumeration.Role;

import java.time.LocalDate;
@ApplicationScoped
public class MapperPatient {


    public static Patient toEntity(PatientCreateDTO dto) {
        Patient p = new Patient();
        p.setFirstName(dto.getFirstName());
        p.setLastName(dto.getLastName());
        p.setEmail(dto.getEmail());
        p.setPassword(dto.getPassword());
        p.setCin(dto.getCin());
        if (dto.getBirthDate() != null && !dto.getBirthDate().isEmpty()) {
            p.setBirthDate(LocalDate.parse(dto.getBirthDate()));
        }

        p.setSex(dto.getSex());
        p.setPhone(dto.getPhone());
        p.setAddress(dto.getAddress());

        if (dto.getBlood() != null && !dto.getBlood().isEmpty()) {
            try {
                p.setBlood(BloodType.valueOf(dto.getBlood()));
            } catch (IllegalArgumentException e) {
                p.setBlood(null);
            }
        }

        p.setRole(Role.PATIENT);
        return p;
    }

    // Entity -> DTO
    public static PatientDTO toDTO(Patient p) {
        PatientDTO dto = new PatientDTO();
        dto.setId(p.getId());
        dto.setFirstName(p.getFirstName());
        dto.setLastName(p.getLastName());
        dto.setEmail(p.getEmail());
        dto.setCin(p.getCin());
        dto.setBirthDate(p.getBirthDate());
        dto.setSex(p.getSex());
        dto.setPhone(p.getPhone());
        dto.setAddress(p.getAddress());

        dto.setBlood(p.getBlood() != null ? p.getBlood().name() : null); // Enum -> String
        dto.setCreatedAt(p.getCreatedAt());

        return dto;
    }
    public static Patient toEntityFromDTO(PatientDTO dto) {
        if (dto == null) return null;

        Patient p = new Patient();
        p.setId(dto.getId());
        p.setFirstName(dto.getFirstName());
        p.setLastName(dto.getLastName());
        p.setEmail(dto.getEmail());
        p.setCin(dto.getCin());
        p.setBirthDate(dto.getBirthDate());
        p.setSex(dto.getSex());
        p.setPhone(dto.getPhone());
        p.setAddress(dto.getAddress());

        if (dto.getBlood() != null && !dto.getBlood().isEmpty()) {
            try {
                p.setBlood(BloodType.valueOf(dto.getBlood()));
            } catch (IllegalArgumentException e) {
                p.setBlood(null);
            }
        }

        p.setRole(Role.PATIENT);
        return p;
    }
}
