package org.cliniquedigitale.domaine.service;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.cliniquedigitale.domaine.entities.User;
import org.cliniquedigitale.domaine.model.UserLoginDTO;
import org.cliniquedigitale.domaine.repositories.interfaces.UserRepo;
import org.mindrot.jbcrypt.BCrypt;

@ApplicationScoped
public class UserService {

    @Inject
    private UserRepo userRepo;

    public User login(UserLoginDTO dto) {
        if (dto == null || dto.getEmail() == null || dto.getPassword() == null) {
            throw new IllegalArgumentException("Email et mot de passe sont requis.");
        }

        User user = userRepo.getByEmail(dto.getEmail());
        if (user == null) return null;

        if (BCrypt.checkpw(dto.getPassword(), user.getPassword())) {

            User safeUser = new User();
            safeUser.setId(user.getId());
            safeUser.setEmail(user.getEmail());
            safeUser.setRole(user.getRole());
            safeUser.setFirstName(user.getFirstName());
            safeUser.setLastName(user.getLastName());
            return safeUser;
        }

        return null;
    }

    public User create(User user) {
        String hashedPassword = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
        user.setPassword(hashedPassword);
        return userRepo.create(user);
    }

    public User getById(Long id) {
        return userRepo.getById(id);
    }

    public User getByEmail(String email) {
        return userRepo.getByEmail(email);
    }
}
