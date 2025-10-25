package lk.jiat.app.web.admin;

import jakarta.annotation.security.DeclareRoles;
import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lk.jiat.app.core.entity.AuditLog;
import lk.jiat.app.core.remote.AuditLogService;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/view-audit-logs")
@DeclareRoles("ADMIN")
@RolesAllowed("ADMIN")
public class AuditLogServlet extends HttpServlet {

    @EJB
    private AuditLogService auditLogService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String actor = req.getParameter("actor");
        String fromDate = req.getParameter("fromDate");
        String toDate = req.getParameter("toDate");
        String export = req.getParameter("export");

        List<AuditLog> logs = auditLogService.filterLogs(actor, fromDate, toDate);

        req.setAttribute("logs", logs);
        req.getRequestDispatcher("/admin/view-audit-logs.jsp").forward(req, resp);
    }
}
