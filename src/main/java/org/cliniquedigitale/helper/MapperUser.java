package org.cliniquedigitale.helper;

import jakarta.enterprise.context.ApplicationScoped;
import org.cliniquedigitale.domaine.entities.User;
import org.cliniquedigitale.domaine.model.UserLoginDTO;

@ApplicationScoped
public class MapperUser {

    // Transforme le DTO login en entité User complète (email + mot de passe + rôle)
    public static User toEntity(UserLoginDTO dto) {
        if (dto == null) return null;

        User user = new User();
        user.setEmail(dto.getEmail());
        user.setPassword(dto.getPassword());
        user.setRole(dto.getRole()); // ajout du rôle
        return user;
    }

    // Transforme l'entité User en DTO login pour session ou retour API
    public static UserLoginDTO toDTO(User user) {
        if (user == null) return null;
        UserLoginDTO dto = new UserLoginDTO();
        dto.setEmail(user.getEmail());
        dto.setRole(user.getRole());
        // On n’inclut pas le mot de passe pour sécurité
        return dto;
    }
}
