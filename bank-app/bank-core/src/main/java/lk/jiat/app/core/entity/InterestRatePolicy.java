package lk.jiat.app.core.entity;

import jakarta.persistence.*;
import lk.jiat.app.core.enums.AccountType;

import java.io.Serializable;

@Entity
public class InterestRatePolicy implements Serializable {

    @Id
    @Enumerated(EnumType.STRING)
    private AccountType accountType;

    private double rate;

    public InterestRatePolicy() {}

    public InterestRatePolicy(AccountType accountType, double rate) {
        this.accountType = accountType;
        this.rate = rate;
    }

    public AccountType getAccountType() {
        return accountType;
    }

    public void setAccountType(AccountType accountType) {
        this.accountType = accountType;
    }

    public double getRate() {
        return rate;
    }

    public void setRate(double rate) {
        this.rate = rate;
    }
}
