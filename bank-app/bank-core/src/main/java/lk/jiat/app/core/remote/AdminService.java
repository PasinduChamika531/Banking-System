package lk.jiat.app.core.remote;

import jakarta.ejb.Remote;
import lk.jiat.app.core.entity.Admin;

@Remote
public interface AdminService {
    boolean validate(String email, String password);
    Admin getUserByEmail(String email);
}
