package lk.jiat.app.ejb.impl;

import jakarta.annotation.Resource;
import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.Schedule;
import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import jakarta.persistence.*;
import jakarta.transaction.Transactional;

import lk.jiat.app.core.entity.*;
import lk.jiat.app.core.enums.TransactionType;
import lk.jiat.app.core.exception.InsufficientFundsException;
import lk.jiat.app.core.remote.TransactionService;
import lk.jiat.app.ejb.interceptor.AuditLogger;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeParseException;
import java.util.Arrays;
import java.util.List;

@Stateless
public class TransactionServiceBean implements TransactionService {

    @PersistenceContext(unitName = "BankPU")
    private EntityManager em;

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    public Transaction transferFunds(Long fromAccountId, Long toAccountId, double amount) {
        if (amount <= 0) throw new IllegalArgumentException("Transfer amount must be positive");

        Account from = em.find(Account.class, fromAccountId);
        Account to = em.find(Account.class, toAccountId);

        if (from == null || to == null) throw new IllegalArgumentException("Invalid account ID");
        if (from.getBalance() < amount) {
            throw new InsufficientFundsException("Not enough funds to complete the transfer.");
        }

        from.setBalance(from.getBalance() - amount);
        to.setBalance(to.getBalance() + amount);
        em.merge(from);
        em.merge(to);

        Transaction tx = new Transaction();
        tx.setAccount(from);
        tx.setTargetAccountNo(to.getAccountNumber());
        tx.setAmount(amount);
        tx.setDescription("Money Transfer from "+from.getAccountNumber()+" to "+to.getAccountNumber());
        tx.setType(TransactionType.TRANSFER);
        tx.setTimestamp(LocalDateTime.now());

        em.persist(tx);
        return tx;
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.NOT_SUPPORTED)
    public List<Transaction> getTransactionsByAccount(Long accountId) {
        TypedQuery<Transaction> query = em.createQuery(
                "SELECT t FROM Transaction t WHERE t.fromAccount.id = :accountId OR t.toAccount.id = :accountId ORDER BY t.timestamp DESC",
                Transaction.class
        );
        query.setParameter("accountId", accountId);
        return query.getResultList();
    }

    @Override
    public List<Transaction> getTransactionsForCustomer(Long customerId) {

        List<String> accountNumbers = em.createQuery(
                        "SELECT a.accountNumber FROM Account a WHERE a.customer.id = :customerId", String.class)
                .setParameter("customerId", customerId)
                .getResultList();

        if (accountNumbers.isEmpty()) return List.of();


        return em.createQuery(
                        "SELECT t FROM Transaction t " +
                                "WHERE t.account.customer.id = :customerId " +
                                "   OR t.targetAccountNo IN :accountNumbers " +
                                "ORDER BY t.timestamp DESC", Transaction.class)
                .setParameter("customerId", customerId)
                .setParameter("accountNumbers", accountNumbers)
                .getResultList();
    }



    @Override
    public List<ScheduledTransfer> getScheduledTransfersForCustomer(Long customerId) {
        return em.createQuery(
                "SELECT s FROM ScheduledTransfer s WHERE s.fromAccount.customer.id = :customerId ORDER BY s.scheduledAt DESC",
                ScheduledTransfer.class
        ).setParameter("customerId", customerId).getResultList();
    }


    @Override
    @TransactionAttribute(TransactionAttributeType.NOT_SUPPORTED)
    public Transaction findById(Long transactionId) {
        return em.find(Transaction.class, transactionId);
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    public void scheduleTransfer(Long fromAccountId, Long toAccountId, double amount, String timestampISO) {
        Account from = em.find(Account.class, fromAccountId);
        Account to = em.find(Account.class, toAccountId);

        if (from == null || to == null) throw new IllegalArgumentException("Invalid account");

        LocalDateTime scheduledAt;
        try {
            scheduledAt = LocalDateTime.parse(timestampISO);
        } catch (DateTimeParseException e) {
            throw new IllegalArgumentException("Invalid date format. Use ISO-8601.");
        }

        if (scheduledAt.isBefore(LocalDateTime.now()))
            throw new IllegalArgumentException("Scheduled time must be in the future");

        ScheduledTransfer scheduledTransfer = new ScheduledTransfer();
        scheduledTransfer.setFromAccount(from);
        scheduledTransfer.setToAccount(to);
        scheduledTransfer.setAmount(amount);
        scheduledTransfer.setScheduledAt(scheduledAt);
        scheduledTransfer.setExecuted(false);

        em.persist(scheduledTransfer);
    }

    @Override
    @Schedule(hour = "*", minute = "*/1", persistent = false)
    @TransactionAttribute(TransactionAttributeType.REQUIRES_NEW)
    public void executeScheduledTransfers() {
        TypedQuery<ScheduledTransfer> query = em.createQuery(
                "SELECT s FROM ScheduledTransfer s WHERE s.executed = false AND s.scheduledAt <= :now",
                ScheduledTransfer.class
        );
        query.setParameter("now", LocalDateTime.now());

        List<ScheduledTransfer> dueTransfers = query.getResultList();

        for (ScheduledTransfer s : dueTransfers) {
            try {
                Transaction tx = transferFunds(
                        s.getFromAccount().getId(),
                        s.getToAccount().getId(),
                        s.getAmount()
                );
                tx.setType(TransactionType.SCHEDULED);
                tx.setDescription("Schedule Transfer from "+s.getFromAccount().getAccountNumber()+" to "+s.getToAccount().getAccountNumber());
                em.merge(tx);

                s.setExecuted(true);
                s.setExecutedAt(LocalDateTime.now());
                em.merge(s);
            } catch (Exception e) {

                System.err.println("Failed scheduled transfer ID " + s.getId() + ": " + e.getMessage());
            }
        }
    }

    @RolesAllowed("ADMIN")
    @Override
    public List<ScheduledTransfer> getAllScheduledTransfers() {
        return em.createQuery("SELECT s FROM ScheduledTransfer s ORDER BY s.scheduledAt DESC", ScheduledTransfer.class)
                .getResultList();
    }

    @AuditLogger
    @Override
    public void cancelScheduledTransfer(Long id) throws Exception {
        ScheduledTransfer transfer = em.find(ScheduledTransfer.class, id);
        if (transfer == null) {
            throw new Exception("Scheduled transfer not found.");
        }
        if (transfer.isExecuted()) {
            throw new Exception("Cannot cancel an already executed transfer.");
        }

        em.remove(transfer);
    }

    @RolesAllowed("ADMIN")
    @Override
    public List<Transaction> getAllTransactions() {
        return em.createQuery("SELECT t FROM Transaction t ORDER BY t.timestamp DESC", Transaction.class)
                .getResultList();
    }

    @Override
    public long getTransactionCount() {
        return em.createQuery("SELECT COUNT(t) FROM Transaction t", Long.class).getSingleResult();
    }

    @Override
    public long getScheduledTransferCount() {
        return em.createQuery("SELECT COUNT(s) FROM ScheduledTransfer s", Long.class).getSingleResult();
    }

    @Override
    public List<Transaction> filterUserTransactions(Long userId, String accNo, String typeStr, String from, String to) {

        if (userId == null) {
            throw new IllegalArgumentException("User ID cannot be null");
        }


        StringBuilder jpql = new StringBuilder("SELECT t FROM Transaction t WHERE t.account.customer.id = :userId");

        if (accNo != null && !accNo.isBlank()) {
            jpql.append(" AND t.account.accountNumber LIKE :accNo");
        }
        if (typeStr != null && !typeStr.isBlank()) {
            jpql.append(" AND t.type = :type");
        }
        if (from != null && !from.isBlank()) {
            jpql.append(" AND t.timestamp >= :fromDate");
        }
        if (to != null && !to.isBlank()) {
            jpql.append(" AND t.timestamp <= :toDate");
        }
        jpql.append(" ORDER BY t.timestamp DESC");


        TypedQuery<Transaction> query = em.createQuery(jpql.toString(), Transaction.class)
                .setParameter("userId", userId);


        if (accNo != null && !accNo.isBlank()) {
            query.setParameter("accNo", "%" + accNo + "%");
        }
        if (typeStr != null && !typeStr.isBlank()) {
            try {
                TransactionType type = TransactionType.valueOf(typeStr.toUpperCase());
                query.setParameter("type", type);
            } catch (IllegalArgumentException e) {
                throw new IllegalArgumentException("Invalid transaction type: " + typeStr +
                        ". Valid values are: " + Arrays.toString(TransactionType.values()));
            }
        }
        if (from != null && !from.isBlank()) {
            try {
                query.setParameter("fromDate", LocalDate.parse(from).atStartOfDay());
            } catch (DateTimeParseException e) {
                throw new IllegalArgumentException("Invalid from date format. Use yyyy-MM-dd");
            }
        }
        if (to != null && !to.isBlank()) {
            try {
                query.setParameter("toDate", LocalDate.parse(to).atTime(23, 59, 59));
            } catch (DateTimeParseException e) {
                throw new IllegalArgumentException("Invalid to date format. Use yyyy-MM-dd");
            }
        }


        return query.getResultList();
    }


    @Override
    public List<Transaction> filterTransactions(String accountNo, String type, String fromDateStr, String toDateStr) {
        StringBuilder jpql = new StringBuilder("SELECT t FROM Transaction t WHERE 1=1");

        if (accountNo != null && !accountNo.isBlank()) {
            jpql.append(" AND t.account.accountNumber = :accountNo");
        }
        if (type != null && !type.isBlank()) {
            jpql.append(" AND t.type = :type");
        }
        if (fromDateStr != null && !fromDateStr.isBlank()) {
            jpql.append(" AND t.timestamp >= :fromDate");
        }
        if (toDateStr != null && !toDateStr.isBlank()) {
            jpql.append(" AND t.timestamp <= :toDate");
        }

        jpql.append(" ORDER BY t.timestamp DESC");

        TypedQuery<Transaction> query = em.createQuery(jpql.toString(), Transaction.class);

        if (accountNo != null && !accountNo.isBlank()) {
            query.setParameter("accountNo", accountNo);
        }
        if (type != null && !type.isBlank()) {
            query.setParameter("type", TransactionType.valueOf(type));
        }
        if (fromDateStr != null && !fromDateStr.isBlank()) {
            query.setParameter("fromDate", LocalDate.parse(fromDateStr).atStartOfDay());
        }
        if (toDateStr != null && !toDateStr.isBlank()) {
            query.setParameter("toDate", LocalDate.parse(toDateStr).atTime(LocalTime.MAX));
        }

        return query.getResultList();
    }

    @Override
    public List<ScheduledTransfer> filterTransfers(String fromAcc, String toAcc, String status, String fromDateStr) {
        StringBuilder jpql = new StringBuilder("SELECT s FROM ScheduledTransfer s WHERE 1=1");

        if (fromAcc != null && !fromAcc.isBlank()) {
            jpql.append(" AND s.fromAccount.accountNumber = :fromAcc");
        }
        if (toAcc != null && !toAcc.isBlank()) {
            jpql.append(" AND s.toAccount.accountNumber = :toAcc");
        }
        if ("pending".equalsIgnoreCase(status)) {
            jpql.append(" AND s.executed = false");
        } else if ("executed".equalsIgnoreCase(status)) {
            jpql.append(" AND s.executed = true");
        }
        if (fromDateStr != null && !fromDateStr.isBlank()) {
            jpql.append(" AND s.scheduledAt >= :fromDate");
        }

        jpql.append(" ORDER BY s.scheduledAt DESC");

        TypedQuery<ScheduledTransfer> query = em.createQuery(jpql.toString(), ScheduledTransfer.class);

        if (fromAcc != null && !fromAcc.isBlank()) {
            query.setParameter("fromAcc", fromAcc);
        }
        if (toAcc != null && !toAcc.isBlank()) {
            query.setParameter("toAcc", toAcc);
        }
        if (fromDateStr != null && !fromDateStr.isBlank()) {
            LocalDate fromDate = LocalDate.parse(fromDateStr);
            query.setParameter("fromDate", fromDate.atStartOfDay());
        }

        return query.getResultList();
    }





}
