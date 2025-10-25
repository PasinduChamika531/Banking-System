package lk.jiat.app.web.admin;

import jakarta.ejb.EJB;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import lk.jiat.app.core.remote.TransactionService;

import java.io.IOException;

@WebServlet("/admin/cancel-scheduled-transfer")
public class AdminCancelScheduledTransferServlet extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam != null) {
            try {
                Long id = Long.parseLong(idParam);
                transactionService.cancelScheduledTransfer(id);
            } catch (NumberFormatException e) {
                // log
            } catch (Exception e) {
                throw new RuntimeException(e);
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/view-scheduled-transfers");
    }
}
