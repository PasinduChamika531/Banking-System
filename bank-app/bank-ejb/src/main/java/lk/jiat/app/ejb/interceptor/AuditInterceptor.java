package lk.jiat.app.ejb.interceptor;

import jakarta.annotation.Priority;
import jakarta.enterprise.context.Dependent;
import jakarta.inject.Inject;
import jakarta.interceptor.AroundInvoke;
import jakarta.interceptor.Interceptor;
import jakarta.interceptor.InvocationContext;
import jakarta.security.enterprise.SecurityContext;
import lk.jiat.app.core.entity.AuditLog;
import lk.jiat.app.core.remote.AuditLogService;

import javax.naming.InitialContext;
import javax.naming.NamingException;
import java.util.Arrays;
import java.util.Optional;
import java.util.logging.Level;
import java.util.logging.Logger;

@AuditLogger
@Interceptor
@Dependent
@Priority(Interceptor.Priority.APPLICATION + 200)
public class AuditInterceptor {

    private static final Logger LOG = Logger.getLogger(AuditInterceptor.class.getName());

    private AuditLogService getAuditLogService() {
        try {
            return (AuditLogService) new InitialContext()
                    .lookup("java:global/bank-app-ear/ejb-module/AuditLogServiceBean!lk.jiat.app.core.remote.AuditLogService");
        } catch (NamingException e) {
            LOG.log(Level.SEVERE, "Failed to lookup AuditLogService", e);
            throw new IllegalStateException("AuditLogService not available", e);
        }
    }

    @Inject
    private SecurityContext securityContext;

    @AroundInvoke
    public Object logMethod(InvocationContext ctx) throws Exception {
        AuditLogService auditService = getAuditLogService();

        String actor = Optional.ofNullable(securityContext.getCallerPrincipal())
                .map(p -> p.getName())
                .orElse("USER");

        AuditLog log = new AuditLog();
        log.setActor(actor);
        log.setAction(getMethodSignature(ctx));
        log.setDetails(getParametersAsString(ctx));

        try {
            Object result = ctx.proceed();
            auditService.save(log);
            return result;
        } catch (Exception e) {
            throw e;
        }
    }

    private String getMethodSignature(InvocationContext ctx) {
        return ctx.getMethod().getDeclaringClass().getSimpleName() +
                "." + ctx.getMethod().getName();
    }

    private String getParametersAsString(InvocationContext ctx) {
        return Arrays.toString(
                Optional.ofNullable(ctx.getParameters())
                        .orElse(new Object[0])
        );
    }
}