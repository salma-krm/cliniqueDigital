package org.cliniquedigitale.helper;

import jakarta.enterprise.context.ApplicationScoped;
import org.cliniquedigitale.domaine.entities.Department;
import org.cliniquedigitale.domaine.model.departement.DepartementCreateDTO;
import org.cliniquedigitale.domaine.model.departement.DepartementDTO;

import java.util.List;
import java.util.stream.Collectors;

@ApplicationScoped
public class MapperDepartement {

    public static Department toEntity(DepartementCreateDTO dto) {
        if (dto == null) return null;
        Department department = new Department();
        department.setCode(dto.getCode());
        department.setName(dto.getName());
        department.setDescription(dto.getDescription());
        return department;
    }

    public static DepartementDTO toDTO(Department department) {
        if (department == null) return null;
        return new DepartementDTO(
                department.getId(),
                department.getCode(),
                department.getName(),
                department.getDescription()
        );
    }

    public static List<DepartementDTO> toDTOList(List<Department> departments) {
        return departments.stream()
                .map(MapperDepartement::toDTO)
                .collect(Collectors.toList());
    }
}
