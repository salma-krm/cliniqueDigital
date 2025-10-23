package org.cliniquedigitale.domaine.model.speciality;

import java.time.LocalDate;
import java.time.LocalTime;

public class SpecialitySerachDTO {
    private LocalDate date ;
    private String specialityName;

    public SpecialitySerachDTO(LocalDate date, String specialityName) {

        this.specialityName = specialityName;
        this.date = date;

    }

    public String getName() {
        return specialityName;
    }

    public void setName(String name) {
        this.specialityName = name;
    }
    public LocalDate getdate() {
        return date;
    }

    public void setDate(LocalDate date) {
        this.date = date;
    }
}
