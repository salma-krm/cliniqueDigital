package org.cliniquedigitale.domaine.service;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.cliniquedigitale.domaine.entities.Department;
import org.cliniquedigitale.domaine.model.departement.DepartementCreateDTO;
import org.cliniquedigitale.domaine.model.departement.DepartementDTO;
import org.cliniquedigitale.domaine.repositories.interfaces.DepartmentRepo;
import org.cliniquedigitale.helper.MapperDepartement;

import java.util.List;

@ApplicationScoped
public class DepartementService {

    @Inject
    private DepartmentRepo departementRepo;

    @Inject
    private MapperDepartement mapper;

    // Crée un département à partir d'un DTO
    public DepartementDTO create(DepartementCreateDTO dto) {
        Department department = mapper.toEntity(dto);
        Department created = departementRepo.create(department);
        return mapper.toDTO(created);
    }

    // Retourne un DTO
    public DepartementDTO getById(Long id) {
        Department department = departementRepo.getById(id);
        return mapper.toDTO(department);
    }

    // Retourne directement l'entité (pour SpecialityService)
    public Department getEntityById(Long id) {
        return departementRepo.getById(id);
    }

    public List<DepartementDTO> getAll() {
        List<Department> departments = departementRepo.getAll();
        return mapper.toDTOList(departments);
    }

    public DepartementDTO update(DepartementDTO dto) {
        Department existing = departementRepo.getById(dto.getId());
        existing.setCode(dto.getCode());
        existing.setName(dto.getName());
        existing.setDescription(dto.getDescription());
        Department updated = departementRepo.update(existing);
        return mapper.toDTO(updated);
    }

    public void delete(Long id) {
        departementRepo.delete(id);
    }
}
