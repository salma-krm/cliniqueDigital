package org.cliniquedigitale.helper;

import jakarta.enterprise.context.ApplicationScoped;
import org.cliniquedigitale.domaine.entities.User;
import org.cliniquedigitale.domaine.model.UserLoginDTO;
@ApplicationScoped
public class MapperUser {

    public static User toEntity(UserLoginDTO dto) {
        if (dto == null) return null;
        User user = new User();
        user.setEmail(dto.getEmail());
        user.setPassword(dto.getPassword());
        return user;
    }
}
