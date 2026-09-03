package org.cliniquedigitale.domaine.service;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.cliniquedigitale.domaine.entities.Appointment;
import org.cliniquedigitale.domaine.entities.Doctor;
import org.cliniquedigitale.domaine.entities.Patient;
import org.cliniquedigitale.domaine.model.Appointment.AppointmentCreateDTO;
import org.cliniquedigitale.domaine.model.Appointment.AppointmentUpdateDTO;
import org.cliniquedigitale.domaine.model.PatientDTO;
import org.cliniquedigitale.domaine.model.doctor.DoctorDTO;
import org.cliniquedigitale.domaine.repositories.interfaces.AppointmentRepo;
import org.cliniquedigitale.enumeration.AppointmentStatus;
import org.cliniquedigitale.enumeration.AppointmentType;
import org.cliniquedigitale.helper.MapperDoctor;
import org.cliniquedigitale.helper.MapperPatient;

import java.time.LocalDateTime;
import java.util.List;

@ApplicationScoped
public class AppointmentService {

    @Inject
    private AppointmentRepo appointmentRepo;

    @Inject
    private DoctorService doctorService;

    @Inject
    private PatientService patientService;



    public Appointment create(AppointmentCreateDTO dto) {

        if (dto.getDoctorId() == null || dto.getPatientId() == null)
            throw new IllegalArgumentException("ID docteur et patient obligatoires");

        DoctorDTO doctorDTO = doctorService.getDoctorById(dto.getDoctorId());
        PatientDTO patientDTO = patientService.getPatientById(dto.getPatientId());

        if (doctorDTO == null) throw new IllegalArgumentException("Docteur introuvable");
        if (patientDTO == null) throw new IllegalArgumentException("Patient introuvable");

        LocalDateTime start = dto.getStartAt();
        LocalDateTime end = dto.getEndAt();

        if (start == null) throw new IllegalArgumentException("Date début requise");
        if (start.isBefore(LocalDateTime.now().plusHours(2)))
            throw new IllegalArgumentException("Rendez-vous doit être pris 2h avant");
        if (end != null && end.isBefore(start)) throw new IllegalArgumentException("Date fin invalide");

        boolean isBooked = appointmentRepo.isTimeSlotBooked(dto.getDoctorId(), start);
        if (isBooked) {
            throw new IllegalArgumentException("Ce créneau est déjà réservé pour ce médecin !");
        }

        if (dto.getType() == null) dto.setType(AppointmentType.ONLINE);

        List<Appointment> patientAppointments = appointmentRepo.findByPatientId(patientDTO.getId());

        for (Appointment existingAppointment : patientAppointments) {
            LocalDateTime existingStart = existingAppointment.getStartAt();
            LocalDateTime existingEnd = existingAppointment.getEndAt();

            if (existingEnd == null) existingEnd = existingStart.plusMinutes(30);

            boolean overlap = start.isBefore(existingEnd) && (end == null || end.isAfter(existingStart));
            if (overlap) {
                throw new IllegalArgumentException("Le patient a déjà un rendez-vous qui se chevauche avec cette plage horaire.");
            }
        }

        Doctor doctor = MapperDoctor.toEntityDoctor(doctorDTO);
        Patient patient = MapperPatient.toEntityFromDTO(patientDTO);

        Appointment appointment = new Appointment();
        appointment.setDoctor(doctor);
        appointment.setPatient(patient);
        appointment.setStartAt(start);
        appointment.setEndAt(end);
        appointment.setType(dto.getType());
        appointment.setStatus(dto.getStatus() != null ? dto.getStatus() : AppointmentStatus.PLANNED);

        return appointmentRepo.create(appointment);
    }






    public Appointment update(AppointmentUpdateDTO dto) {
        if (dto == null || dto.getId() == null) {
            throw new IllegalArgumentException("Les données du rendez-vous sont invalides.");
        }

        Appointment existing = appointmentRepo.findById(dto.getId());
        if (existing == null) {
            throw new IllegalArgumentException("Aucun rendez-vous trouvé avec l'ID " + dto.getId());
        }

        existing.setStartAt(dto.getStartAt());
        existing.setEndAt(dto.getEndAt());
        existing.setType(dto.getType());

        if (dto.getStatus() != null) {
            existing.setStatus(dto.getStatus());
        }

        if (dto.getExecutor() != null) {
            existing.setExecutor(dto.getExecutor());
        }

        if (existing.getEndAt() != null && existing.getEndAt().isBefore(existing.getStartAt())) {
            throw new IllegalArgumentException("La date de fin ne peut pas être avant la date de début.");
        }

        return appointmentRepo.update(existing);
    }

    public Appointment getById(Long id) {
        if (id == null) {
            throw new IllegalArgumentException("L'ID du rendez-vous est requis.");
        }

        Appointment appointment = appointmentRepo.findById(id);
        if (appointment == null) {
            throw new IllegalArgumentException("Aucun rendez-vous trouvé avec l'ID " + id);
        }

        return appointment;
    }

    public List<Appointment> getAll() {
        return appointmentRepo.findAll();
    }

    public List<Appointment> getByPatientId(Long patientId) {
        if (patientId == null) {
            throw new IllegalArgumentException("L'ID du patient est requis.");
        }
        return appointmentRepo.findByPatientId(patientId);
    }

    public List<Appointment> getByDoctorId(Long doctorId) {
        if (doctorId == null) {
            throw new IllegalArgumentException("L'ID du docteur est requis.");
        }
        return appointmentRepo.findByDoctorId(doctorId);
    }

    public void delete(Long id) {
        if (id == null) {
            throw new IllegalArgumentException("L'ID du rendez-vous est requis.");
        }

        Appointment appointment = appointmentRepo.findById(id);
        if (appointment == null) {
            throw new IllegalArgumentException("Aucun rendez-vous trouvé avec l'ID " + id);
        }

        appointmentRepo.delete(id);
    }

    public Appointment cancel(Long id) {
        Appointment appointment = getById(id);
        appointment.setStatus(AppointmentStatus.CANCELLED);
        return appointmentRepo.update(appointment);
    }

    public Appointment confirm(Long id) {
        Appointment appointment = getById(id);
        appointment.setStatus(AppointmentStatus.CONFIRMED);
        return appointmentRepo.update(appointment);
    }

    public Appointment complete(Long id) {
        Appointment appointment = getById(id);
        appointment.setStatus(AppointmentStatus.DONE);
        return appointmentRepo.update(appointment);
    }




}
