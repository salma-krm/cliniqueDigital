package org.cliniquedigitale.domaine.repositories.interfaces;

import org.cliniquedigitale.domaine.entities.User;
import java.util.List;

public interface UserRepo {
    User create(User user);
    User getById(Long id);
    User getByEmail(String email);
    List<User> getAll();
    User update(User user);
    void delete(Long id);
}
