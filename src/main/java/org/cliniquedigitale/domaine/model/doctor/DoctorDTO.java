package org.cliniquedigitale.domaine.model.doctor;

import org.cliniquedigitale.domaine.model.speciality.SpecialityDTO;

public class DoctorDTO {
    private Long id;
    private String title;
    private String firstName;
    private String lastName;
    private String email;
    private String registration;
    private boolean isActive;

    private Long specialityId;
    private String specialityName;

    private SpecialityDTO speciality; // 🔹 Ajout pour setSpeciality()

    public DoctorDTO() {}

    // Getters & Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getRegistration() { return registration; }
    public void setRegistration(String registration) { this.registration = registration; }

    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }

    public Long getSpecialityId() { return specialityId; }
    public void setSpecialityId(Long specialityId) { this.specialityId = specialityId; }

    public String getSpecialityName() { return specialityName; }
    public void setSpecialityName(String specialityName) { this.specialityName = specialityName; }

    public SpecialityDTO getSpeciality() { return speciality; }
    public void setSpeciality(SpecialityDTO speciality) {
        this.speciality = speciality;
        if (speciality != null) {
            this.specialityId = speciality.getId();
            this.specialityName = speciality.getName();
        }
    }

    public void setIsActive(Boolean isActive) {
        this.isActive = isActive;
    }
}
