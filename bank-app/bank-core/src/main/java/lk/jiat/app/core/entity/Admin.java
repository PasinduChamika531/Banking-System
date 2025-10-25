package lk.jiat.app.core.entity;

import jakarta.persistence.*;

import java.io.Serializable;

@Entity
@NamedQueries({
        @NamedQuery(name = "Admin.findByEmail",query = "select u from Admin u where u.email=:email"),
        @NamedQuery(name = "Admin.findByEmailandPassword",query = "select u from Admin u where u.email=:email and u.password=:password")
})
@Cacheable(false)
public class Admin implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    private String email = "admin@gmail.com";
    private String password = "admin";

    public Admin() {
    }



    public int getId() {
        return id;
    }

    public String getEmail() {
        return email;
    }

    public String getPassword() {
        return password;
    }
}
