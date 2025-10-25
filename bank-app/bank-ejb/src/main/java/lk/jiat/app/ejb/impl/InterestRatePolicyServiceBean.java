package lk.jiat.app.ejb.impl;

import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import lk.jiat.app.core.entity.InterestRatePolicy;
import lk.jiat.app.core.enums.AccountType;
import lk.jiat.app.core.remote.InterestRatePolicyService;
import lk.jiat.app.ejb.interceptor.AuditLogger;

import java.util.List;

@Stateless
@RolesAllowed("ADMIN")
public class InterestRatePolicyServiceBean implements InterestRatePolicyService {

    @PersistenceContext
    private EntityManager em;

    @Override
    public List<InterestRatePolicy> getAllPolicies() {
        return em.createQuery("SELECT i FROM InterestRatePolicy i", InterestRatePolicy.class)
                .getResultList();
    }

    @AuditLogger
    @Override
    public void updateInterestRate(AccountType type, double newRate) {
        InterestRatePolicy policy = findByAccountType(type);
        if (policy != null) {
            policy.setRate(newRate);
            em.merge(policy);
        } else {

            InterestRatePolicy newPolicy = new InterestRatePolicy();
            newPolicy.setAccountType(type);
            newPolicy.setRate(newRate);
            em.persist(newPolicy);
        }
    }

    @Override
    public InterestRatePolicy findByAccountType(AccountType type) {
        try {
            return em.createQuery(
                            "SELECT i FROM InterestRatePolicy i WHERE i.accountType = :type", InterestRatePolicy.class)
                    .setParameter("type", type)
                    .getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }
}
