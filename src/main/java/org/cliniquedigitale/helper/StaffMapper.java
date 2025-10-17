package org.cliniquedigitale.helper;

import jakarta.enterprise.context.ApplicationScoped;
import org.cliniquedigitale.domaine.entities.Staff;
import org.cliniquedigitale.domaine.model.staff.StaffCreateDTO;
import org.cliniquedigitale.domaine.model.staff.StaffDTO;
import org.cliniquedigitale.domaine.model.staff.StaffUpdateDTO;

@ApplicationScoped
public class StaffMapper {

    public static StaffDTO toDTO(Staff staff) {
        if (staff == null) return null;
        return new StaffDTO(
                staff.getId(),
                staff.getEmail(),
                staff.getFirstName(),
                staff.getLastName(),
                staff.getRole(),
                staff.getIsActive(),
                staff.getPosition()
        );
    }

    public static Staff fromCreateDTO(StaffCreateDTO dto) {
        if (dto == null) return null;
        Staff staff = new Staff();
        staff.setEmail(dto.getEmail());
        staff.setPassword(dto.getPassword());
        staff.setFirstName(dto.getFirstName());
        staff.setLastName(dto.getLastName());
        staff.setPosition(dto.getPosition());
        staff.setRole(org.cliniquedigitale.enumeration.Role.STAFF); 
        staff.setIsActive(true);
        return staff;
    }

    public static Staff fromUpdateDTO(StaffUpdateDTO dto, Staff existing) {
        if (dto == null || existing == null) return null;
        existing.setEmail(dto.getEmail());
        existing.setFirstName(dto.getFirstName());
        existing.setLastName(dto.getLastName());
        existing.setPosition(dto.getPosition());
        existing.setIsActive(dto.getIsActive());
        return existing;
    }
}
