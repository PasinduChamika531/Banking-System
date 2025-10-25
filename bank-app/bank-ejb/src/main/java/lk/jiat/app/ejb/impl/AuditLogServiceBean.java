package lk.jiat.app.ejb.impl;

import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import lk.jiat.app.core.entity.AuditLog;
import lk.jiat.app.core.remote.AuditLogService;

import java.time.LocalDateTime;
import java.util.List;

@Stateless
public class AuditLogServiceBean implements AuditLogService {

    @PersistenceContext
    private EntityManager em;

    @Override
    public void save(AuditLog log) {
        em.persist(log);
    }

    @Override
    public List<AuditLog> getAllLogs() {
        return em.createQuery("SELECT a FROM AuditLog a ORDER BY a.timestamp DESC", AuditLog.class)
                .getResultList();
    }

    @Override
    public List<AuditLog> filterLogs(String actor, String fromDateStr, String toDateStr) {
        StringBuilder jpql = new StringBuilder("SELECT l FROM AuditLog l WHERE 1=1");

        if (actor != null && !actor.isBlank()) {
            jpql.append(" AND LOWER(l.actor) LIKE :actor");
        }
        if (fromDateStr != null && !fromDateStr.isBlank()) {
            jpql.append(" AND l.timestamp >= :fromDate");
        }
        if (toDateStr != null && !toDateStr.isBlank()) {
            jpql.append(" AND l.timestamp <= :toDate");
        }

        jpql.append(" ORDER BY l.timestamp DESC");

        TypedQuery<AuditLog> query = em.createQuery(jpql.toString(), AuditLog.class);

        if (actor != null && !actor.isBlank()) {
            query.setParameter("actor", "%" + actor.toLowerCase() + "%");
        }
        if (fromDateStr != null && !fromDateStr.isBlank()) {
            query.setParameter("fromDate", LocalDateTime.parse(fromDateStr));
        }
        if (toDateStr != null && !toDateStr.isBlank()) {
            query.setParameter("toDate", LocalDateTime.parse(toDateStr));
        }

        return query.getResultList();
    }

}
