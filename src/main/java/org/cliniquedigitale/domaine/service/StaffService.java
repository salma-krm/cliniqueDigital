package org.cliniquedigitale.domaine.service;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.persistence.PersistenceException;
import org.cliniquedigitale.domaine.entities.Staff;
import org.cliniquedigitale.domaine.entities.User;
import org.cliniquedigitale.domaine.model.staff.StaffCreateDTO;
import org.cliniquedigitale.domaine.model.staff.StaffDTO;
import org.cliniquedigitale.domaine.model.staff.StaffUpdateDTO;
import org.cliniquedigitale.domaine.repositories.interfaces.StaffRepo;
import org.cliniquedigitale.domaine.repositories.interfaces.UserRepo;
import org.cliniquedigitale.helper.StaffMapper;
import java.util.List;
import java.util.stream.Collectors;
import org.mindrot.jbcrypt.BCrypt;


@ApplicationScoped
public class StaffService {

    @Inject
    private StaffRepo staffRepo;
    @Inject
    private UserRepo userRepo;

    public StaffDTO create(StaffCreateDTO dto) {
        try {

            User existingUser = userRepo.getByEmail(dto.getEmail());
            if (existingUser != null) {
                throw new IllegalArgumentException("Cet email est déjà utilisé.");
            }


            Staff staff = StaffMapper.fromCreateDTO(dto);


            if (staff.getPassword() != null && !staff.getPassword().isEmpty()) {
                String hashed = BCrypt.hashpw(staff.getPassword(), BCrypt.gensalt(12));
                staff.setPassword(hashed);
            }


            staff = staffRepo.create(staff);
            return StaffMapper.toDTO(staff);

        } catch (PersistenceException e) {
            if (e.getCause() != null && e.getCause().getMessage().contains("duplicate key")) {
                throw new IllegalArgumentException("Cet email est déjà utilisé (en base de données).");
            }
            throw e;
        }
    }


    public StaffDTO update(StaffUpdateDTO dto) {
        Staff existing = staffRepo.getById(dto.getId());
        if (existing == null) return null;
        existing = StaffMapper.fromUpdateDTO(dto, existing);
        existing = staffRepo.update(existing);
        return StaffMapper.toDTO(existing);
    }

    public void delete(Long id) {
        staffRepo.delete(id);
    }

    public StaffDTO getById(Long id) {
        return StaffMapper.toDTO(staffRepo.getById(id));
    }

    public List<StaffDTO> getAll() {
        return staffRepo.getAll()
                .stream()
                .map(StaffMapper::toDTO)
                .collect(Collectors.toList());
    }

   
}
