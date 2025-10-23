package org.cliniquedigitale.domaine.model.Appointment;

import jakarta.validation.constraints.NotNull;

public class AppointmentUpdateDTO extends AppointmentCreateDTO {

    @NotNull
    private Long id;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
}