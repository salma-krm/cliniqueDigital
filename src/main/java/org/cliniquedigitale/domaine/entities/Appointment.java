package org.cliniquedigitale.domaine.entities;

import jakarta.persistence.*;
import org.cliniquedigitale.enumeration.AppointmentStatus;
import org.cliniquedigitale.enumeration.AppointmentType;

import java.time.LocalDateTime;

@Entity
@Table(name = "appointments")
public class Appointment {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private LocalDateTime startAt;
    private LocalDateTime endAt;
    private AppointmentStatus status;

    @ManyToOne
    @JoinColumn(name = "doctor_id")
    private Doctor doctor;

    @ManyToOne
    @JoinColumn(name = "patient_id")
    private Patient patient;

    private AppointmentType type;
    private String executor;

    public Appointment() {}

    public Appointment(Long id, LocalDateTime startAt, LocalDateTime endAt, AppointmentStatus status,
                       Doctor doctor, Patient patient, AppointmentType type, String executor) {
        this.id = id;
        this.startAt = startAt;
        this.endAt = endAt;
        this.status = status;
        this.doctor = doctor;
        this.patient = patient;
        this.type = type;
        this.executor = executor;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public LocalDateTime getStartAt() { return startAt; }
    public void setStartAt(LocalDateTime startAt) { this.startAt = startAt; }

    public LocalDateTime getEndAt() { return endAt; }
    public void setEndAt(LocalDateTime endAt) { this.endAt = endAt; }

    public AppointmentStatus getStatus() { return status; }
    public void setStatus(AppointmentStatus status) { this.status = status; }

    public Doctor getDoctor() { return doctor; }
    public void setDoctor(Doctor doctor) { this.doctor = doctor; }

    public Patient getPatient() { return patient; }
    public void setPatient(Patient patient) { this.patient = patient; }

    public AppointmentType getType() { return type; }
    public void setType(AppointmentType type) { this.type = type; }

    public String getExecutor() { return executor; }
    public void setExecutor(String executor) { this.executor = executor; }
}
