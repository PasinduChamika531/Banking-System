package lk.jiat.app.core.remote;

import jakarta.ejb.Remote;
import lk.jiat.app.core.entity.Account;
import lk.jiat.app.core.entity.Customer;
import lk.jiat.app.core.enums.AccountType;
import lk.jiat.app.core.enums.AccountStatus;

import java.util.List;

@Remote
public interface AccountService {

    Account createAccount(Customer customer, AccountType accountType);

    List<Account> getAccountsByCustomer(Long customerId);

    Account findById(Long accountId);

    Account findByAccountNumber(String accountNumber);

    List<Account> getAllAccounts();

    List<Account> searchAccounts(String query);

    long getAccountCount();

    double getTotalBalance();

    void updateAccountStatus(Long accountId, AccountStatus newStatus);


}
