package lk.jiat.app.ejb.impl;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import lk.jiat.app.core.entity.Admin;
import lk.jiat.app.core.remote.AdminService;

@Stateless
public class AdminServiceBean implements AdminService {

    @PersistenceContext
    private EntityManager em;


    @Override
    public Admin getUserByEmail(String email) {
        return em.createNamedQuery("Admin.findByEmail", Admin.class).setParameter("email", email).getSingleResult();

    }

    @Override
    public boolean validate(String email, String password) {

        try {
            Admin admin = em.createNamedQuery("Admin.findByEmailandPassword", Admin.class)
                    .setParameter("email", email)
                    .setParameter("password", password).getSingleResult();

            return admin !=null;
        } catch (NoResultException e) {
            return false;
        }
    }
}
