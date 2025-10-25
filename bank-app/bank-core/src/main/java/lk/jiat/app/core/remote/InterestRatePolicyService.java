package lk.jiat.app.core.remote;

import jakarta.ejb.Remote;
import lk.jiat.app.core.entity.InterestRatePolicy;
import lk.jiat.app.core.enums.AccountType;

import java.util.List;

@Remote
public interface InterestRatePolicyService {
    List<InterestRatePolicy> getAllPolicies();
    void updateInterestRate(AccountType type, double newRate);
    InterestRatePolicy findByAccountType(AccountType type);
}
