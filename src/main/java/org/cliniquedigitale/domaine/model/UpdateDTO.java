package org.cliniquedigitale.domaine.model;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UpdateDTO {
    private String firstName;
    private String lastName;
    private String email;
    private String password;
    private String cin;
    private String birthDate; // format "YYYY-MM-DD"
    private String sex;
    private String phone;
    private String address;
    private String blood; // ex: "A_POS", "O_NEG"
}
