package lk.jiat.app.web.admin;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lk.jiat.app.core.remote.*;

import java.io.IOException;

@WebServlet("/admin/admin-dashboard")
public class AdminDashboardServlet extends HttpServlet {

    @EJB
    private CustomerService customerService;

    @EJB
    private AccountService accountService;

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("totalCustomers", customerService.getCustomerCount());
        req.setAttribute("totalAccounts", accountService.getAccountCount());
        req.setAttribute("totalBalance", accountService.getTotalBalance());
        req.setAttribute("totalTransactions", transactionService.getTransactionCount());
        req.setAttribute("totalScheduledTransfers", transactionService.getScheduledTransferCount());

        req.getRequestDispatcher("/admin/admin-dashboard.jsp").forward(req, resp);
    }
}
