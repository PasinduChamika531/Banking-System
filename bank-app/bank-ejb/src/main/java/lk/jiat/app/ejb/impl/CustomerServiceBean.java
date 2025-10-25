package lk.jiat.app.ejb.impl;

import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;

import lk.jiat.app.core.entity.Admin;
import lk.jiat.app.core.entity.Customer;
import lk.jiat.app.core.remote.CustomerService;

import java.util.List;

@Stateless
public class CustomerServiceBean implements CustomerService {

    @PersistenceContext(unitName = "BankPU")
    private EntityManager em;

    @Override
    public Customer register(Customer customer) {
        em.persist(customer);
        return customer;
    }

    @Override
    public Customer login(String email, String password) {
        TypedQuery<Customer> query = em.createQuery(
                "SELECT c FROM Customer c WHERE c.email = :email AND c.password = :password",
                Customer.class
        );
        query.setParameter("email", email);
        query.setParameter("password", password);

        return query.getResultStream().findFirst().orElse(null);
    }

    @Override
    public Customer findByEmail(String email) {
        TypedQuery<Customer> query = em.createQuery(
                "SELECT c FROM Customer c WHERE c.email = :email", Customer.class);
        query.setParameter("email", email);
        return query.getResultStream().findFirst().orElse(null);
    }

    @Override
    public Customer findById(Long id) {
        return em.find(Customer.class, id);
    }

    @Override
    public List<Customer> searchCustomers(String query) {
        return em.createQuery(
                        "SELECT c FROM Customer c WHERE " +
                                "LOWER(c.name) LIKE :q OR " +
                                "LOWER(c.email) LIKE :q OR " +
                                "LOWER(c.phoneNumber) LIKE :q", Customer.class)
                .setParameter("q", "%" + query.toLowerCase() + "%")
                .getResultList();
    }


    @RolesAllowed("ADMIN")
    @Override
    public List<Customer> getAllCustomers() {
        return em.createQuery("SELECT c FROM Customer c", Customer.class).getResultList();
    }

    @RolesAllowed("ADMIN")
    @Override
    public long getCustomerCount() {
        return em.createQuery("SELECT COUNT(c) FROM Customer c", Long.class).getSingleResult();
    }

    @Override
    public boolean validate(String email, String password) {

        try {
            Customer customer = em.createNamedQuery("Customer.findByEmailandPassword", Customer.class)
                    .setParameter("email", email)
                    .setParameter("password", password).getSingleResult();

            return customer !=null;
        } catch (NoResultException e) {
            return false;
        }
    }


}
