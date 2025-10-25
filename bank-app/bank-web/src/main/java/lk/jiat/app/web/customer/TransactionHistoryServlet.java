package lk.jiat.app.web.customer;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.entity.Customer;
import lk.jiat.app.core.entity.Transaction;
import lk.jiat.app.core.remote.TransactionService;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.List;

@WebServlet("/customer/transaction-history")
public class TransactionHistoryServlet extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        Customer customer = (Customer) req.getSession().getAttribute("customer");
        if (customer == null) {
            resp.sendRedirect(req.getContextPath() + "/customer-login.jsp");
            return;
        }

        Long userId;
        try {
            userId = customer.getId();
        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid user ID format");
            return;
        }


        String account = req.getParameter("account");
        String type = req.getParameter("type");
        String fromDate = req.getParameter("fromDate");
        String toDate = req.getParameter("toDate");

        try {

            List<Transaction> transactions = transactionService.filterUserTransactions(
                    userId,
                    account,
                    type,
                    fromDate,
                    toDate
            );


            req.setAttribute("transactions", transactions);
            req.getRequestDispatcher("/customer/transaction-history.jsp").forward(req, resp);

        } catch (IllegalArgumentException e) {

            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/customer/transaction-history.jsp").forward(req, resp);
        } catch (Exception e) {

            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error processing request");
        }
    }
}