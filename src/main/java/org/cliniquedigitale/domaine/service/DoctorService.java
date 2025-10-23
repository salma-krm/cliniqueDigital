package org.cliniquedigitale.domaine.service;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.persistence.PersistenceException;
import org.cliniquedigitale.domaine.entities.Doctor;
import org.cliniquedigitale.domaine.entities.Speciality;
import org.cliniquedigitale.domaine.entities.User;
import org.cliniquedigitale.domaine.model.doctor.DoctorCreateDTO;
import org.cliniquedigitale.domaine.model.doctor.DoctorDTO;
import org.cliniquedigitale.domaine.model.doctor.DoctorUpdateDTO;
import org.cliniquedigitale.domaine.repositories.interfaces.DoctorRepo;
import org.cliniquedigitale.domaine.repositories.interfaces.SpecialityRepo;
import org.cliniquedigitale.domaine.repositories.interfaces.UserRepo;
import org.cliniquedigitale.helper.MapperDoctor;
import org.mindrot.jbcrypt.BCrypt;

import java.util.List;
import java.util.stream.Collectors;

@ApplicationScoped
public class DoctorService {

    @Inject
    private DoctorRepo doctorRepo;

    @Inject
    private UserRepo userRepo;

    @Inject
    private SpecialityRepo specialityRepo;

    public DoctorDTO createDoctor(DoctorCreateDTO dto) {
        // Validation email
        User existingEmail = userRepo.getByEmail(dto.getEmail());
        if (existingEmail != null) {
            throw new IllegalArgumentException("Un utilisateur avec cet email existe déjà.");
        }

        // Validation registration
        Doctor existingReg = doctorRepo.getByRegistration(dto.getRegistration());
        if (existingReg != null) {
            throw new IllegalArgumentException("Un docteur avec ce numéro d'inscription existe déjà.");
        }


        if (dto.getSpecialityId() == null) {
            throw new IllegalArgumentException("La spécialité est obligatoire.");
        }

        Speciality speciality = specialityRepo.getById(dto.getSpecialityId());
        if (speciality == null) {
            throw new IllegalArgumentException("Spécialité introuvable avec l'ID : " + dto.getSpecialityId());
        }

        // Créer l'entité Doctor
        Doctor entity = MapperDoctor.toEntity(dto);

        // IMPORTANT: Assigner la spécialité à l'entité
        entity.setSpeciality(speciality);

        // Hash du mot de passe
        if (entity.getPassword() != null && !entity.getPassword().isEmpty()) {
            entity.setPassword(BCrypt.hashpw(entity.getPassword(), BCrypt.gensalt(12)));
        }

        try {
            Doctor created = doctorRepo.create(entity);
            return MapperDoctor.toDTO(created);
        } catch (PersistenceException e) {
            throw new IllegalArgumentException("Erreur lors de la création du docteur : " + e.getMessage());
        }
    }

    public List<DoctorDTO> getAllDoctors() {
        return doctorRepo.getAll().stream()
                .map(MapperDoctor::toDTO)
                .collect(Collectors.toList());
    }

    public DoctorDTO getDoctorById(Long id) {
        Doctor doctor = doctorRepo.getById(id);
        if (doctor == null) {
            throw new IllegalArgumentException("Docteur introuvable.");
        }
        return MapperDoctor.toDTO(doctor);
    }
    public DoctorDTO getDoctorByUserId(Long id) {
        Doctor doctor = doctorRepo.getById(id);
        if (doctor == null) {
            throw new IllegalArgumentException("Docteur introuvable.");
        }
        return MapperDoctor.toDTO(doctor);
    }


    public DoctorDTO updateDoctor(Long id, DoctorUpdateDTO dto) {
        Doctor existing = doctorRepo.getById(id);
        if (existing == null) {
            throw new IllegalArgumentException("Docteur introuvable.");
        }


        if (dto.getSpecialityId() != null) {
            Speciality speciality = specialityRepo.getById(dto.getSpecialityId());
            if (speciality == null) {
                throw new IllegalArgumentException("Spécialité introuvable avec l'ID : " + dto.getSpecialityId());
            }

            existing.setSpeciality(speciality);
        }


        MapperDoctor.fromUpdateDTO(dto, existing);


        if (dto.getPassword() != null && !dto.getPassword().isEmpty()) {
            existing.setPassword(BCrypt.hashpw(dto.getPassword(), BCrypt.gensalt(12)));
        }

        Doctor updated = doctorRepo.update(existing);
        return MapperDoctor.toDTO(updated);
    }

    public void deleteDoctor(Long id) {
        Doctor existing = doctorRepo.getById(id);
        if (existing == null) {
            throw new IllegalArgumentException("Docteur introuvable.");
        }
        doctorRepo.delete(id);
    }
    public DoctorDTO getDoctorByName(String firstName) {
        Doctor doctor = doctorRepo.getByName(firstName);
        if (doctor == null) {
            throw new IllegalArgumentException("Docteur introuvable avec le nom : " + firstName);
        }
        return MapperDoctor.toDTO(doctor);
    }



}