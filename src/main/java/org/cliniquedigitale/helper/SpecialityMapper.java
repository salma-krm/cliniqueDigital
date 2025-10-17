package org.cliniquedigitale.helper;


import jakarta.enterprise.context.ApplicationScoped;
import org.cliniquedigitale.domaine.entities.*;
import org.cliniquedigitale.domaine.model.speciality.SpecialityCreateDTO;
import org.cliniquedigitale.domaine.model.speciality.SpecialityDTO;
import org.cliniquedigitale.domaine.model.speciality.SpecialityUpdateDTO;
@ApplicationScoped
public class SpecialityMapper {

    public static SpecialityDTO toDTO(Speciality speciality) {
        if (speciality == null) return null;
        Long deptId = speciality.getDepartment() != null ? speciality.getDepartment().getId() : null;

        return new SpecialityDTO(
                speciality.getId(),
                speciality.getCode(),
                speciality.getName(),
                speciality.getDescription(),
                deptId
        );
    }

    public static Speciality fromCreateDTO(SpecialityCreateDTO dto, Department department) {
        if (dto == null) return null;

        Speciality speciality = new Speciality();
        speciality.setCode(dto.getCode());
        speciality.setName(dto.getName());
        speciality.setDescription(dto.getDescription());
        speciality.setDepartment(department);
        return speciality;
    }

    public static Speciality fromUpdateDTO(SpecialityUpdateDTO dto, Department department) {
        if (dto == null) return null;

        Speciality speciality = new Speciality();
        speciality.setId(dto.getId());
        speciality.setCode(dto.getCode());
        speciality.setName(dto.getName());
        speciality.setDescription(dto.getDescription());
        speciality.setDepartment(department);
        return speciality;
    }
}
