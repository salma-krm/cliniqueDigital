package org.cliniquedigitale.domaine.repositories.interfaces;

import org.cliniquedigitale.domaine.entities.MedicalNote;

import java.util.List;

public interface MedicalNoteRepo {
    MedicalNote create(MedicalNote note);
    MedicalNote update(MedicalNote note);
    void delete(Long id);
    MedicalNote findById(Long id);
    List<MedicalNote> findAll();
    List<MedicalNote> findByDoctorId(Long doctorId);
}
