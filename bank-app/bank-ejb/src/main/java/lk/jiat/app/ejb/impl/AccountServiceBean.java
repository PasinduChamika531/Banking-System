package lk.jiat.app.ejb.impl;

import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import lk.jiat.app.core.entity.Account;
import lk.jiat.app.core.entity.Customer;
import lk.jiat.app.core.enums.AccountStatus;
import lk.jiat.app.core.enums.AccountType;
import lk.jiat.app.core.remote.AccountService;
import lk.jiat.app.ejb.interceptor.AuditLogger;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.List;

@Stateless
public class AccountServiceBean implements AccountService {

    @PersistenceContext(unitName = "BankPU")
    private EntityManager em;

    @Override
    public Account createAccount(Customer customer, AccountType accountType) {
        Account account = new Account();
        account.setCustomer(customer);
        account.setType(accountType);
        account.setBalance(0.0); // default starting balance
        account.setStatus(AccountStatus.ACTIVE);
        account.setCreatedAt(LocalDateTime.now());

        account.setAccountNumber(generateUniqueAccountNumber());

        em.persist(account);
        return account;
    }

    @Override
    public List<Account> getAccountsByCustomer(Long customerId) {

        TypedQuery<Account> query = em.createQuery(
                "SELECT a FROM Account a WHERE a.customer.id = :customerId", Account.class
        );
        query.setParameter("customerId", customerId);

        return query.getResultList();
    }

    @Override
    public Account findById(Long accountId) {
        return em.find(Account.class, accountId);
    }

    @Override
    public Account findByAccountNumber(String accountNumber) {
        try {
            return em.createQuery("SELECT a FROM Account a WHERE a.accountNumber = :num", Account.class)
                    .setParameter("num", accountNumber)
                    .getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }


    @RolesAllowed("ADMIN")
    @Override
    public List<Account> getAllAccounts() {
        return em.createQuery("SELECT a FROM Account a", Account.class).getResultList();
    }

    @AuditLogger
    @RolesAllowed("ADMIN")
    @Override
    public void updateAccountStatus(Long accountId, AccountStatus newStatus) {
        Account account = em.find(Account.class, accountId);
        if (account != null) {
            account.setStatus(newStatus);
            em.merge(account);
        }
    }

    @RolesAllowed("ADMIN")
    @Override
    public long getAccountCount() {
        return em.createQuery("SELECT COUNT(a) FROM Account a", Long.class).getSingleResult();
    }

    @RolesAllowed("ADMIN")
    @Override
    public double getTotalBalance() {
        double total = em.createQuery("SELECT COALESCE(SUM(a.balance), 0.0) FROM Account a", Double.class)
                .getSingleResult();

        return BigDecimal.valueOf(total)
                .setScale(2, RoundingMode.HALF_UP)
                .doubleValue();
    }

    @Override
    public List<Account> searchAccounts(String query) {
        return em.createQuery(
                        "SELECT a FROM Account a " +
                                "WHERE LOWER(a.accountNumber) LIKE :q " +
                                "OR LOWER(a.customer.name) LIKE :q " +
                                "OR LOWER(a.type) LIKE :q " +
                                "OR LOWER(a.status) LIKE :q", Account.class)
                .setParameter("q", "%" + query.toLowerCase() + "%")
                .getResultList();
    }


    private String generateUniqueAccountNumber() {
        String number;
        do {
            number = String.format("%08d", (int)(Math.random() * 100_000_000));
        } while (isAccountNumberExists(number));
        return number;
    }

    private boolean isAccountNumberExists(String number) {
        Long count = em.createQuery(
                        "SELECT COUNT(a) FROM Account a WHERE a.accountNumber = :num", Long.class)
                .setParameter("num", number)
                .getSingleResult();
        return count > 0;
    }



}
