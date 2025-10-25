package lk.jiat.app.core.remote;

import jakarta.ejb.Remote;
import lk.jiat.app.core.entity.ScheduledTransfer;
import lk.jiat.app.core.entity.Transaction;

import java.util.List;

@Remote
public interface TransactionService {

    Transaction transferFunds(Long fromAccountId, Long toAccountId, double amount);

    List<Transaction> getTransactionsByAccount(Long accountId);

    List<Transaction> getTransactionsForCustomer(Long customerId);

    List<Transaction> getAllTransactions();


    Transaction findById(Long transactionId);

    void scheduleTransfer(Long fromAccountId, Long toAccountId, double amount, String timestampISO);

    void executeScheduledTransfers();

    List<ScheduledTransfer> getScheduledTransfersForCustomer(Long customerId);

    List<ScheduledTransfer> getAllScheduledTransfers();

    List<Transaction> filterUserTransactions(Long userId, String account, String transactionType, String from, String to);

    List<Transaction> filterTransactions(String accountNo, String type, String fromDate, String toDate);

    List<ScheduledTransfer> filterTransfers(String fromAccount, String toAccount, String status, String fromDate);

    long getTransactionCount();

    long getScheduledTransferCount();

    void cancelScheduledTransfer(Long id) throws Exception;

}
