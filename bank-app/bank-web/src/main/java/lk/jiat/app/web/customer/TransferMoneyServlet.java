package lk.jiat.app.web.customer;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lk.jiat.app.core.entity.Account;
import lk.jiat.app.core.entity.Customer;
import lk.jiat.app.core.remote.AccountService;
import lk.jiat.app.core.remote.TransactionService;

import java.io.IOException;
import java.util.List;

@WebServlet("/customer/transfer")
public class TransferMoneyServlet extends HttpServlet {

    @EJB
    private AccountService accountService;

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("customer") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Customer customer = (Customer) session.getAttribute("customer");
        List<Account> accounts = accountService.getAccountsByCustomer(customer.getId());
        request.setAttribute("accounts", accounts);
        request.getRequestDispatcher("/customer/transfer-money.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("customer") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Customer customer = (Customer) session.getAttribute("customer");
        String fromId = request.getParameter("fromAccount");
        String toNumber = request.getParameter("toAccountNumber");
        String amountStr = request.getParameter("amount");

        try {
            long fromAccountId = Long.parseLong(fromId);
            double amount = Double.parseDouble(amountStr);

            Account from = accountService.findById(fromAccountId);

            if (!from.getCustomer().getId().equals(customer.getId())) {
                throw new SecurityException("Unauthorized transfer.");
            }

            Account toAccount = accountService.findByAccountNumber(toNumber);
            if (toAccount == null) {
                request.setAttribute("error", "Target account not found.");
            } else {
                transactionService.transferFunds(from.getId(), toAccount.getId(), amount);
                request.setAttribute("message", "Transfer successful.");
            }


        } catch (RuntimeException e) {
            request.setAttribute("error", "Transfer failed: " + e.getMessage());
        }


        List<Account> accounts = accountService.getAccountsByCustomer(customer.getId());
        request.setAttribute("accounts", accounts);
        request.getRequestDispatcher("/customer/transfer-money.jsp").forward(request, response);
    }
}
