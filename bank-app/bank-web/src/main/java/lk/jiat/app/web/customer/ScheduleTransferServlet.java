package lk.jiat.app.web.customer;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;

import lk.jiat.app.core.entity.*;
import lk.jiat.app.core.remote.*;

@WebServlet("/customer/schedule-transfer")
public class ScheduleTransferServlet extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @EJB
    private AccountService accountService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Customer customer = (Customer) req.getSession().getAttribute("customer");
        if (customer == null) {
            resp.sendRedirect(req.getContextPath()+"/customer-login.jsp");
            return;
        }

        List<Account> accounts = accountService.getAccountsByCustomer(customer.getId());

        List<ScheduledTransfer> transfers = transactionService.getScheduledTransfersForCustomer(customer.getId());

        req.setAttribute("accounts", accounts);
        req.setAttribute("scheduledTransfers", transfers);
        req.getRequestDispatcher("/customer/schedule-transfer.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Customer customer = (Customer) req.getSession().getAttribute("customer");
        if (customer == null) {
            resp.sendRedirect(req.getContextPath()+"/customer-login.jsp");
            return;
        }

        try {
            Long fromAccountId = Long.parseLong(req.getParameter("fromAccountId"));
            String toAccountNumber = req.getParameter("toAccountNumber");
            double amount = Double.parseDouble(req.getParameter("amount"));
            String dateTime = req.getParameter("scheduledAt");

            Account toAccount = accountService.findByAccountNumber(toAccountNumber);
            if (toAccount == null){
                req.setAttribute("error", "Target Account not found");
            } else{

                transactionService.scheduleTransfer(fromAccountId, toAccount.getId(), amount, dateTime);
                req.setAttribute("success", "Scheduled transfer created successfully.");
            }

        } catch (Exception e) {
            req.setAttribute("error", "Error: " + e.getMessage());
        }

        doGet(req, resp); // reload
    }
}
