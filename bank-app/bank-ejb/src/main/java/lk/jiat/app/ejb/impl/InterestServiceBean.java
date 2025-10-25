package lk.jiat.app.ejb.impl;

import jakarta.ejb.*;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import lk.jiat.app.core.entity.Account;
import lk.jiat.app.core.entity.DailyBalance;
import lk.jiat.app.core.entity.InterestRatePolicy;
import lk.jiat.app.core.enums.AccountType;
import lk.jiat.app.core.remote.InterestService;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Singleton
public class InterestServiceBean implements InterestService {

    @PersistenceContext
    private EntityManager em;

    @Schedule(hour = "23", minute = "55", persistent = false)
    @TransactionAttribute(TransactionAttributeType.REQUIRES_NEW)
    public void saveDailyBalances() {
        List<Account> accounts = em.createQuery("SELECT a FROM Account a WHERE a.status = lk.jiat.app.core.enums.AccountStatus.ACTIVE", Account.class)
                .getResultList();

        for (Account account : accounts) {
            DailyBalance snapshot = new DailyBalance();
            snapshot.setAccount(account);
            snapshot.setBalance(account.getBalance());
            snapshot.setDate(LocalDate.now());

            em.persist(snapshot);
        }
    }


    @Schedule(hour = "23", minute = "59", persistent = false)
    @TransactionAttribute(TransactionAttributeType.REQUIRES_NEW)
    public void applyDailyInterest() {
        List<Account> accounts = em.createQuery("SELECT a FROM Account a WHERE a.status = lk.jiat.app.core.enums.AccountStatus.ACTIVE", Account.class)
                .getResultList();

        for (Account account : accounts) {
            AccountType type = account.getType();

            TypedQuery<InterestRatePolicy> query = em.createQuery(
                    "SELECT i FROM InterestRatePolicy i WHERE i.accountType = :type", InterestRatePolicy.class);
            query.setParameter("type", type);

            InterestRatePolicy policy;
            try {
                policy = query.getSingleResult();
            } catch (Exception e) {
                System.err.println("No interest policy found for account type: " + type);
                continue;
            }


            double rate = policy.getRate();
            double interest = account.getBalance() * (rate / 365);

            BigDecimal roundedInterest = BigDecimal.valueOf(interest)
                    .setScale(2, RoundingMode.HALF_UP);

            if (roundedInterest.doubleValue() > 0) {
                account.setBalance(account.getBalance() + roundedInterest.doubleValue());
                em.merge(account);
            }


            }
    }

    @Override
    public List<DailyBalance> getAllDailyBalances() {
        return em.createQuery(
                "SELECT d FROM DailyBalance d ORDER BY d.date DESC", DailyBalance.class
        ).getResultList();
    }

    @Override
    public List<DailyBalance> getBalancesBetween(LocalDate from, LocalDate to) {
        return em.createQuery("SELECT d FROM DailyBalance d WHERE d.date BETWEEN :from AND :to ORDER BY d.date DESC", DailyBalance.class)
                .setParameter("from", from)
                .setParameter("to", to)
                .getResultList();
    }

}
