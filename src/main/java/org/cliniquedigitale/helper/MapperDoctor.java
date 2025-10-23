package org.cliniquedigitale.helper;

import jakarta.enterprise.context.ApplicationScoped;
import org.cliniquedigitale.domaine.entities.Doctor;
import org.cliniquedigitale.domaine.model.doctor.DoctorCreateDTO;
import org.cliniquedigitale.domaine.model.doctor.DoctorDTO;
import org.cliniquedigitale.domaine.model.doctor.DoctorUpdateDTO;
import org.cliniquedigitale.enumeration.Role;

@ApplicationScoped
public class MapperDoctor {

    public static Doctor toEntity(DoctorCreateDTO dto) {
        if (dto == null) return null;

        Doctor doctor = new Doctor();
        doctor.setFirstName(dto.getFirstName());
        doctor.setLastName(dto.getLastName());
        doctor.setEmail(dto.getEmail());
        doctor.setPassword(dto.getPassword());
        doctor.setRegistration(dto.getRegistration());
        doctor.setTitle(dto.getTitle());

        if (doctor.getSpeciality() != null) {
            dto.setSpecialityId(doctor.getSpeciality().getId());

        }

        doctor.setRole(Role.DOCTOR);
        return doctor;
    }
    public static Doctor toEntityDoctor(DoctorDTO dto) {
        if (dto == null) return null;

        Doctor doctor = new Doctor();
        doctor.setId(dto.getId());
        doctor.setFirstName(dto.getFirstName());
        doctor.setLastName(dto.getLastName());
        doctor.setEmail(dto.getEmail());
        doctor.setRegistration(dto.getRegistration());
        doctor.setTitle(dto.getTitle());
        doctor.setRole(Role.DOCTOR);

        return doctor;
    }

    public static DoctorDTO toDTO(Doctor doctor) {
        if (doctor == null) return null;

        DoctorDTO dto = new DoctorDTO();
        dto.setId(doctor.getId());
        dto.setFirstName(doctor.getFirstName());
        dto.setLastName(doctor.getLastName());
        dto.setEmail(doctor.getEmail());
        dto.setRegistration(doctor.getRegistration());
        dto.setTitle(doctor.getTitle());
        dto.setIsActive(doctor.getIsActive());
        if (doctor.getSpeciality() != null) dto.setSpecialityName(doctor.getSpeciality().getName());

        return dto;
    }

    public static Doctor fromUpdateDTO(DoctorUpdateDTO dto, Doctor existing) {
        if (dto == null || existing == null) return existing;

        if (dto.getFirstName() != null) existing.setFirstName(dto.getFirstName());
        if (dto.getLastName() != null) existing.setLastName(dto.getLastName());
        if (dto.getEmail() != null) existing.setEmail(dto.getEmail());
        if (dto.getPassword() != null) existing.setPassword(dto.getPassword());
        if (dto.getRegistration() != null) existing.setRegistration(dto.getRegistration());
        if (dto.getTitle() != null) existing.setTitle(dto.getTitle());
        if (dto.getSpecialityId() != null) {
            if (existing.getSpeciality() == null) existing.setSpeciality(new org.cliniquedigitale.domaine.entities.Speciality());
            existing.getSpeciality().setId(dto.getSpecialityId());
        }

        return existing;
    }
}
