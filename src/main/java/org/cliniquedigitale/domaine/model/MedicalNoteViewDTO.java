package org.cliniquedigitale.domaine.model;

import org.cliniquedigitale.domaine.entities.Appointment;
import org.cliniquedigitale.domaine.entities.MedicalNote;

import java.time.format.DateTimeFormatter;

/** Flat, presentation-ready view of a MedicalNote for the notes list. */
public class MedicalNoteViewDTO {

    private static final DateTimeFormatter DT = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    private Long id;
    private String content;
    private boolean locked;
    private Long appointmentId;
    private String patientName;
    private String appointmentInfo;
    private String doctorName;

    public static MedicalNoteViewDTO from(MedicalNote n) {
        MedicalNoteViewDTO v = new MedicalNoteViewDTO();
        v.id = n.getId();
        v.content = n.getContent();
        v.locked = n.isLocked();

        Appointment a = n.getAppointment();
        if (a != null) {
            v.appointmentId = a.getId();
            if (a.getPatient() != null) {
                v.patientName = (safe(a.getPatient().getFirstName()) + " " + safe(a.getPatient().getLastName())).trim();
            } else {
                v.patientName = "—";
            }
            v.appointmentInfo = (a.getStartAt() != null ? a.getStartAt().format(DT) : "—");
        } else {
            v.patientName = "—";
            v.appointmentInfo = "—";
        }

        if (n.getDoctor() != null) {
            v.doctorName = "Dr. " + safe(n.getDoctor().getFirstName()) + " " + safe(n.getDoctor().getLastName());
        } else {
            v.doctorName = "—";
        }
        return v;
    }

    private static String safe(String s) { return s == null ? "" : s; }

    public Long getId() { return id; }
    public String getContent() { return content; }
    public boolean isLocked() { return locked; }
    public Long getAppointmentId() { return appointmentId; }
    public String getPatientName() { return patientName; }
    public String getAppointmentInfo() { return appointmentInfo; }
    public String getDoctorName() { return doctorName; }
}
