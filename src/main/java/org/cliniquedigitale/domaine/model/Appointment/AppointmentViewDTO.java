package org.cliniquedigitale.domaine.model.Appointment;

import org.cliniquedigitale.domaine.entities.Appointment;
import org.cliniquedigitale.enumeration.AppointmentStatus;
import org.cliniquedigitale.enumeration.AppointmentType;

import java.time.format.DateTimeFormatter;

/**
 * Flat, presentation-ready view of an Appointment for the admin list.
 * Pre-formats names, dates and labels so the JSP never touches lazy relations.
 */
public class AppointmentViewDTO {

    private static final DateTimeFormatter DATE = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final DateTimeFormatter TIME = DateTimeFormatter.ofPattern("HH:mm");
    private static final DateTimeFormatter ISO_MIN = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    private Long id;
    private String doctorName;
    private String doctorSpecialty;
    private String patientName;
    private String patientEmail;
    private String date;
    private String time;
    private String startAtIso;
    private String endAtIso;
    private String status;       // enum name (PLANNED/CONFIRMED/DONE/CANCELLED)
    private String statusLabel;  // human label
    private String type;         // enum name (LOCAL/ONLINE)
    private String typeLabel;
    private String executor;

    public static AppointmentViewDTO from(Appointment a) {
        AppointmentViewDTO v = new AppointmentViewDTO();
        v.id = a.getId();

        if (a.getDoctor() != null) {
            v.doctorName = "Dr. " + safe(a.getDoctor().getFirstName()) + " " + safe(a.getDoctor().getLastName());
            v.doctorSpecialty = (a.getDoctor().getSpeciality() != null)
                    ? a.getDoctor().getSpeciality().getName() : "—";
        } else {
            v.doctorName = "—";
            v.doctorSpecialty = "—";
        }

        if (a.getPatient() != null) {
            v.patientName = (safe(a.getPatient().getFirstName()) + " " + safe(a.getPatient().getLastName())).trim();
            v.patientEmail = a.getPatient().getEmail();
        } else {
            v.patientName = "—";
            v.patientEmail = "";
        }

        if (a.getStartAt() != null) {
            v.date = a.getStartAt().format(DATE);
            v.startAtIso = a.getStartAt().format(ISO_MIN);
            String endStr = (a.getEndAt() != null) ? a.getEndAt().format(TIME) : "";
            v.time = a.getStartAt().format(TIME) + (endStr.isEmpty() ? "" : " - " + endStr);
        } else {
            v.date = "—";
            v.time = "—";
            v.startAtIso = "";
        }
        v.endAtIso = (a.getEndAt() != null) ? a.getEndAt().format(ISO_MIN) : "";

        AppointmentStatus st = a.getStatus() != null ? a.getStatus() : AppointmentStatus.PLANNED;
        v.status = st.name();
        v.statusLabel = statusLabel(st);

        AppointmentType tp = a.getType() != null ? a.getType() : AppointmentType.LOCAL;
        v.type = tp.name();
        v.typeLabel = (tp == AppointmentType.ONLINE) ? "Online" : "In-person";

        v.executor = a.getExecutor();
        return v;
    }

    public static String statusLabel(AppointmentStatus st) {
        switch (st) {
            case PLANNED:   return "Scheduled";
            case CONFIRMED: return "Confirmed";
            case DONE:      return "Completed";
            case CANCELLED: return "Cancelled";
            default:        return st.name();
        }
    }

    private static String safe(String s) { return s == null ? "" : s; }

    public Long getId() { return id; }
    public String getDoctorName() { return doctorName; }
    public String getDoctorSpecialty() { return doctorSpecialty; }
    public String getPatientName() { return patientName; }
    public String getPatientEmail() { return patientEmail; }
    public String getDate() { return date; }
    public String getTime() { return time; }
    public String getStartAtIso() { return startAtIso; }
    public String getEndAtIso() { return endAtIso; }
    public String getStatus() { return status; }
    public String getStatusLabel() { return statusLabel; }
    public String getType() { return type; }
    public String getTypeLabel() { return typeLabel; }
    public String getExecutor() { return executor; }
}
