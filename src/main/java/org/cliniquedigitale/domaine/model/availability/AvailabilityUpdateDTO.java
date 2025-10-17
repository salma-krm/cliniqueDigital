package org.cliniquedigitale.domaine.model.availability;

import java.time.LocalDate;
import java.time.LocalTime;

public class AvailabilityUpdateDTO extends AvailabilityCreateDTO {
    private Long id;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
}
