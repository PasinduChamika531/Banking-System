package lk.jiat.app.web.customer;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lk.jiat.app.core.entity.Account;
import lk.jiat.app.core.entity.Customer;
import lk.jiat.app.core.remote.AccountService;

import java.io.IOException;
import java.util.List;

@WebServlet("/customer/dashboard")
public class CustomerDashboardServlet extends HttpServlet {

    @EJB
    private AccountService accountService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("customer") == null) {
            response.sendRedirect(request.getContextPath() + "/customer-login.jsp");
            return;
        }

        Customer customer = (Customer) session.getAttribute("customer");


        List<Account> accounts = accountService.getAccountsByCustomer(customer.getId());
        request.setAttribute("accounts", accounts);


        request.getRequestDispatcher("/customer/customer-dashboard.jsp").forward(request, response);
    }
}
