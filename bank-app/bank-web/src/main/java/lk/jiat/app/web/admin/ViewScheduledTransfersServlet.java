package lk.jiat.app.web.admin;

import jakarta.ejb.EJB;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import lk.jiat.app.core.entity.ScheduledTransfer;
import lk.jiat.app.core.remote.TransactionService;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/view-scheduled-transfers")
public class ViewScheduledTransfersServlet extends HttpServlet {

    @EJB
    private TransactionService scheduledTransferService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String fromAccount = req.getParameter("fromAccount");
        String toAccount = req.getParameter("toAccount");
        String status = req.getParameter("status");
        String fromDate = req.getParameter("fromDate");

        List<ScheduledTransfer> transfers = scheduledTransferService.filterTransfers(
                fromAccount, toAccount, status, fromDate);

        req.setAttribute("scheduledTransfers", transfers);
        req.getRequestDispatcher("/admin/view-scheduled-transfers.jsp").forward(req, resp);
    }
}

