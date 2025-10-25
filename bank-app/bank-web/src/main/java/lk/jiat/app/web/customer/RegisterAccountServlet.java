package lk.jiat.app.web.customer;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lk.jiat.app.core.entity.Account;
import lk.jiat.app.core.entity.Customer;
import lk.jiat.app.core.enums.AccountStatus;
import lk.jiat.app.core.enums.AccountType;
import lk.jiat.app.core.remote.AccountService;

import java.io.IOException;

@WebServlet("/customer/register-account")
public class RegisterAccountServlet extends HttpServlet {

    @EJB
    private AccountService accountService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        request.setAttribute("accountTypes", AccountType.values());
        request.getRequestDispatcher("/customer/register-account.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("customer") == null) {
            response.sendRedirect(request.getContextPath() + "/customer/login");
            return;
        }

        Customer customer = (Customer) session.getAttribute("customer");
        String typeStr = request.getParameter("accountType");

        try {
            AccountType type = AccountType.valueOf(typeStr);
            accountService.createAccount(customer,type);

            response.sendRedirect(request.getContextPath() + "/customer/dashboard");

        } catch (IllegalArgumentException e) {
            request.setAttribute("error", "Invalid account type.");
            request.setAttribute("accountTypes", AccountType.values());
            request.getRequestDispatcher("/customer/register-account.jsp").forward(request, response);
        }
    }
}
