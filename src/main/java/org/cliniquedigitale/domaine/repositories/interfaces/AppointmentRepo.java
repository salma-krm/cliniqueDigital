package org.cliniquedigitale.domaine.repositories.interfaces;

import org.cliniquedigitale.domaine.entities.Appointment;

import java.time.LocalDateTime;
import java.util.List;

public interface AppointmentRepo {

    Appointment create(Appointment appointment);
    Appointment update(Appointment appointment);

    void delete(Long id);
    Appointment findById(Long id);

    List<Appointment> findAll();


    List<Appointment> findByPatientId(Long patientId);
    boolean isTimeSlotBooked(Long doctorId, LocalDateTime startTime);
    List<Appointment> findByDoctorId(Long doctorId);
    List<Appointment> getByDoctorId(Long doctorId);
    List<Appointment> getByPatientId(Long patientId);
}