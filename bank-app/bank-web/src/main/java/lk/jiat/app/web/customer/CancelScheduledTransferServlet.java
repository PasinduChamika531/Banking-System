package lk.jiat.app.web.customer;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.remote.TransactionService;

import java.io.IOException;

@WebServlet("/customer/cancel-transfer")
public class CancelScheduledTransferServlet extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null) {
            resp.sendRedirect("schedule-transfer.jsp");
            return;
        }

        try {
            Long id = Long.parseLong(idParam);
            transactionService.cancelScheduledTransfer(id);
        } catch (Exception e) {

            System.err.println("Cancel failed: " + e.getMessage());
        }

        resp.sendRedirect(req.getContextPath() + "/customer/schedule-transfer");
    }
}
