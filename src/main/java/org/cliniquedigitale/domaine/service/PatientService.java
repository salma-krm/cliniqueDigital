package org.cliniquedigitale.domaine.service;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.cliniquedigitale.domaine.entities.Doctor;
import org.cliniquedigitale.domaine.entities.Patient;
import org.cliniquedigitale.domaine.model.PatientCreateDTO;
import org.cliniquedigitale.domaine.model.PatientDTO;
import org.cliniquedigitale.domaine.model.UpdateDTO;
import org.cliniquedigitale.domaine.model.doctor.DoctorDTO;
import org.cliniquedigitale.domaine.repositories.interfaces.PatientRepo;
import org.cliniquedigitale.helper.MapperDoctor;
import org.cliniquedigitale.helper.MapperPatient;
import org.mindrot.jbcrypt.BCrypt;

import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;
@ApplicationScoped
public class PatientService {
    @Inject
    private  PatientRepo patientRepo ;

    public PatientDTO createPatient(PatientCreateDTO dto) {
        if (patientRepo.existsByEmail(dto.getEmail())) {
            throw new IllegalArgumentException("Un patient avec cet email existe déjà");
        }
        if (dto.getCin() != null && patientRepo.existsByCin(dto.getCin())) {
            throw new IllegalArgumentException("Un patient avec ce CIN existe déjà");
        }

        Patient entity = MapperPatient.toEntity(dto);
        if (entity.getPassword() != null && !entity.getPassword().isEmpty()) {
            String hashed = BCrypt.hashpw(entity.getPassword(), BCrypt.gensalt(12));
            entity.setPassword(hashed);
        }

        Patient created = patientRepo.create(entity);
        return MapperPatient.toDTO(created);
    }
    public PatientDTO getPatientUserId(Long id) {
        Patient patient = patientRepo.getById(id);
        if (patient == null) {
            throw new IllegalArgumentException("Patient introuvable.");
        }
        return MapperPatient.toDTO(patient);
    }

    public List<PatientDTO> getAllPatients() {
        return patientRepo.getAll()
                .stream()
                .map(MapperPatient::toDTO)
                .collect(Collectors.toList());
    }

    public PatientDTO getPatientById(Long id) {
        Patient p = patientRepo.getById(id);
        if (p == null) {
            throw new IllegalArgumentException("Patient non trouvé");
        }
        return MapperPatient.toDTO(p);
    }

    public PatientDTO updatePatient(Long id, UpdateDTO dto) {
        Patient existing = patientRepo.getById(id);
        if (existing == null) {
            throw new IllegalArgumentException("Patient introuvable");
        }

        if (dto.getFirstName() != null) existing.setFirstName(dto.getFirstName());
        if (dto.getLastName() != null) existing.setLastName(dto.getLastName());
        if (dto.getEmail() != null) existing.setEmail(dto.getEmail());
        if (dto.getCin() != null) existing.setCin(dto.getCin());
        if (dto.getSex() != null) existing.setSex(dto.getSex());
        if (dto.getPhone() != null) existing.setPhone(dto.getPhone());
        if (dto.getAddress() != null) existing.setAddress(dto.getAddress());
        if (dto.getBlood() != null) existing.setBlood(org.cliniquedigitale.enumeration.BloodType.valueOf(dto.getBlood()));
        if (dto.getBirthDate() != null) {
            existing.setBirthDate(LocalDate.parse(dto.getBirthDate()));
        }
        if (dto.getPassword() != null && !dto.getPassword().isEmpty()) {
            existing.setPassword(BCrypt.hashpw(dto.getPassword(), BCrypt.gensalt(12)));
        }

        Patient updated = patientRepo.update(existing);
        return MapperPatient.toDTO(updated);
    }

    public void deletePatient(Long id) {
        patientRepo.delete(id);
    }
}
