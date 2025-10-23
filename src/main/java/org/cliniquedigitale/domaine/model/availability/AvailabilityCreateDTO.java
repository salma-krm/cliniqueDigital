package org.cliniquedigitale.domaine.model.availability;

import org.cliniquedigitale.enumeration.DayOfWeek;

import java.time.LocalDate;
import java.time.LocalTime;

public class AvailabilityCreateDTO {
    private LocalDate day;
    private LocalTime startTime;
    private LocalTime endTime;
    private String status;
    private Long doctorId;

    // getters & setters
    public LocalDate getDay() { return day; }
    public void setDay(LocalDate day) { this.day = day; }
    public LocalTime getStartTime() { return startTime; }
    public void setStartTime(LocalTime startTime) { this.startTime = startTime; }
    public LocalTime getEndTime() { return endTime; }
    public void setEndTime(LocalTime endTime) { this.endTime = endTime; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Long getDoctorId() { return doctorId; }
    public void setDoctorId(Long doctorId) { this.doctorId = doctorId; }
}
