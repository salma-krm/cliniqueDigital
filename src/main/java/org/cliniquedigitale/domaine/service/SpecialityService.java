package org.cliniquedigitale.domaine.service;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.cliniquedigitale.domaine.entities.Department;
import org.cliniquedigitale.domaine.entities.Speciality;
import org.cliniquedigitale.domaine.model.speciality.*;
import org.cliniquedigitale.domaine.repositories.interfaces.SpecialityRepo;
import org.cliniquedigitale.helper.SpecialityMapper;

import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

@ApplicationScoped
public class SpecialityService {

    @Inject
    private SpecialityRepo specialityRepo;

    @Inject
    private DepartementService departementService;

    public SpecialityDTO create(SpecialityCreateDTO dto) {
        Department department = departementService.getEntityById(dto.getDepartmentId());
        Speciality speciality = SpecialityMapper.fromCreateDTO(dto, department);
        speciality = specialityRepo.create(speciality);
        return SpecialityMapper.toDTO(speciality);
    }

    public SpecialityDTO update(SpecialityUpdateDTO dto) {
        Department department = departementService.getEntityById(dto.getDepartmentId());
        Speciality speciality = SpecialityMapper.fromUpdateDTO(dto, department);
        speciality = specialityRepo.update(speciality);
        return SpecialityMapper.toDTO(speciality);
    }

    public void delete(Long id) {
        specialityRepo.delete(id);
    }

    public SpecialityDTO getById(Long id) {
        Speciality speciality = specialityRepo.getById(id);
        return SpecialityMapper.toDTO(speciality);
    }





public List<SpecialityDTO> getAll() {
        return specialityRepo.getAll()
                .stream()
                .map(SpecialityMapper::toDTO)
                .collect(Collectors.toList());
    }

}

