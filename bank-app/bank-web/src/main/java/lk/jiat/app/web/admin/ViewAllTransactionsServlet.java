package lk.jiat.app.web.admin;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lk.jiat.app.core.entity.Transaction;
import lk.jiat.app.core.remote.TransactionService;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/view-transactions")
public class ViewAllTransactionsServlet extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String accountNo = req.getParameter("account");
        String type = req.getParameter("type");
        String fromDate = req.getParameter("fromDate");
        String toDate = req.getParameter("toDate");

        List<Transaction> transactions = transactionService.filterTransactions(accountNo, type, fromDate, toDate);

        req.setAttribute("transactions", transactions);
        req.getRequestDispatcher("/admin/view-transactions.jsp").forward(req, resp);
    }
}

