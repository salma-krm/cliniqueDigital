package org.cliniquedigitale.domaine.service;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.cliniquedigitale.domaine.entities.Appointment;
import org.cliniquedigitale.domaine.entities.Doctor;
import org.cliniquedigitale.domaine.entities.MedicalNote;
import org.cliniquedigitale.domaine.repositories.interfaces.MedicalNoteRepo;

import java.util.List;

@ApplicationScoped
public class MedicalNoteService {

    @Inject
    private MedicalNoteRepo medicalNoteRepo;

    @Inject
    private AppointmentService appointmentService;

    /** A doctor creates a note attached to one of their own appointments. */
    public MedicalNote create(Long doctorId, Long appointmentId, String content, boolean locked) {
        if (doctorId == null) throw new IllegalArgumentException("Docteur requis.");
        if (appointmentId == null) throw new IllegalArgumentException("Veuillez sélectionner un rendez-vous.");
        if (content == null || content.trim().isEmpty())
            throw new IllegalArgumentException("Le contenu de la note est obligatoire.");

        Appointment appointment = appointmentService.getById(appointmentId);
        if (appointment.getDoctor() == null || !doctorId.equals(appointment.getDoctor().getId())) {
            throw new IllegalArgumentException("Ce rendez-vous ne vous appartient pas.");
        }

        MedicalNote note = new MedicalNote();
        note.setContent(content.trim());
        note.setLocked(locked);

        Doctor doctorRef = new Doctor();
        doctorRef.setId(doctorId);
        Appointment appointmentRef = new Appointment();
        appointmentRef.setId(appointmentId);
        note.setDoctor(doctorRef);
        note.setAppointment(appointmentRef);

        return medicalNoteRepo.create(note);
    }

    public MedicalNote update(Long id, Long doctorId, String content, boolean locked) {
        MedicalNote existing = getOwned(id, doctorId);
        if (existing.isLocked()) {
            throw new IllegalArgumentException("Cette note est verrouillée et ne peut plus être modifiée.");
        }
        if (content == null || content.trim().isEmpty())
            throw new IllegalArgumentException("Le contenu de la note est obligatoire.");

        existing.setContent(content.trim());
        existing.setLocked(locked);
        return medicalNoteRepo.update(existing);
    }

    public MedicalNote lock(Long id, Long doctorId) {
        MedicalNote existing = getOwned(id, doctorId);
        existing.setLocked(true);
        return medicalNoteRepo.update(existing);
    }

    public void delete(Long id, Long doctorId) {
        MedicalNote existing = getOwned(id, doctorId);
        if (existing.isLocked()) {
            throw new IllegalArgumentException("Une note verrouillée ne peut pas être supprimée.");
        }
        medicalNoteRepo.delete(id);
    }

    public List<MedicalNote> getByDoctor(Long doctorId) {
        if (doctorId == null) throw new IllegalArgumentException("Docteur requis.");
        return medicalNoteRepo.findByDoctorId(doctorId);
    }

    public List<MedicalNote> getAll() {
        return medicalNoteRepo.findAll();
    }

    private MedicalNote getOwned(Long id, Long doctorId) {
        if (id == null) throw new IllegalArgumentException("Identifiant de note requis.");
        MedicalNote note = medicalNoteRepo.findById(id);
        if (note == null) throw new IllegalArgumentException("Note introuvable.");
        if (note.getDoctor() == null || !doctorId.equals(note.getDoctor().getId())) {
            throw new IllegalArgumentException("Cette note ne vous appartient pas.");
        }
        return note;
    }
}
