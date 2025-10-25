package lk.jiat.app.core.remote;

import jakarta.ejb.Remote;
import lk.jiat.app.core.entity.AuditLog;

import java.util.List;

@Remote
public interface AuditLogService {
    void save(AuditLog log);
    List<AuditLog> getAllLogs();

    List<AuditLog> filterLogs(String actor, String fromDate, String toDate);

}
