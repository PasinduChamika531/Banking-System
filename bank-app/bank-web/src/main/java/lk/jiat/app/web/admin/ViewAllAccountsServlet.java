package lk.jiat.app.web.admin;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lk.jiat.app.core.entity.Account;
import lk.jiat.app.core.remote.AccountService;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/view-accounts")
public class ViewAllAccountsServlet extends HttpServlet {

    @EJB
    private AccountService accountService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String query = req.getParameter("query");

        List<Account> accounts;

        if (query != null && !query.trim().isEmpty()) {
            accounts = accountService.searchAccounts(query.trim());
        } else {
            accounts = accountService.getAllAccounts();
        }

        req.setAttribute("accounts", accounts);
        req.getRequestDispatcher("/admin/view-accounts.jsp").forward(req, resp);
    }
}
