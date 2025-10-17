package org.cliniquedigitale.domaine.model.doctor;

public class DoctorCreateDTO {

    private String firstName;
    private String lastName;
    private String email;
    private String password;
    private String registration;
    private String title;
    private Long specialityId;

    // --- Getters & Setters ---
    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getRegistration() { return registration; }
    public void setRegistration(String registration) { this.registration = registration; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public Long getSpecialityId() { return specialityId; }
    public void setSpecialityId(Long specialityId) { this.specialityId = specialityId; }
}
