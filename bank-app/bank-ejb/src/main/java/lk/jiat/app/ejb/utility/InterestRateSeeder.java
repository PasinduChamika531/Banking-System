package lk.jiat.app.ejb.utility;

import jakarta.annotation.PostConstruct;
import jakarta.ejb.Singleton;
import jakarta.ejb.Startup;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.jiat.app.core.entity.InterestRatePolicy;
import lk.jiat.app.core.enums.AccountType;

@Singleton
@Startup
public class InterestRateSeeder {

    @PersistenceContext
    private EntityManager em;

    @PostConstruct
    public void init() {
        for (AccountType type : AccountType.values()) {
            if (em.find(InterestRatePolicy.class, type) == null) {
                InterestRatePolicy policy = new InterestRatePolicy(type, getDefaultRate(type));
                em.persist(policy);
            }
        }
    }

    private double getDefaultRate(AccountType type) {
        if (type == AccountType.SAVINGS) {
            return 0.02;
        } else if (type == AccountType.CHECKING) {
            return 0.01;
        } else if (type == AccountType.FIXED_DEPOSIT) {
            return 0.06;
        } else {
            throw new IllegalArgumentException("Unknown account type: " + type);
        }
    }
}

