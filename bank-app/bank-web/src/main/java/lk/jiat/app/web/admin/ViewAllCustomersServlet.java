package lk.jiat.app.web.admin;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lk.jiat.app.core.entity.Customer;
import lk.jiat.app.core.remote.CustomerService;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/customers")
public class ViewAllCustomersServlet extends HttpServlet {

    @EJB
    private CustomerService customerService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String query = req.getParameter("query");
        List<Customer> customers;

        if (query != null && !query.trim().isEmpty()) {
            customers = customerService.searchCustomers(query.trim());
        } else {
            customers = customerService.getAllCustomers();
        }

        req.setAttribute("customers", customers);
        req.getRequestDispatcher("/admin/view-customers.jsp").forward(req, resp);
    }
}
