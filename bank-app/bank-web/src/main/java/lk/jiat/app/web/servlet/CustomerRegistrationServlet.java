package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.regex.Pattern;

import lk.jiat.app.core.entity.Customer;
import lk.jiat.app.core.enums.CustomerType;
import lk.jiat.app.core.remote.CustomerService;
import lk.jiat.app.core.util.Encryption;

@WebServlet("/register")
public class CustomerRegistrationServlet extends HttpServlet {

    @EJB
    private CustomerService customerService;

    private static final String EMAIL_REGEX = "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$";
    private static final Pattern EMAIL_PATTERN = Pattern.compile(EMAIL_REGEX);

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");


        if (name.isEmpty() || email.isEmpty() || password.isEmpty()|| phone.isEmpty()) {
            request.setAttribute("error", "All fields are required!");
            request.getRequestDispatcher("customer-register.jsp").forward(request, response);
            return;
        }


        if (!isValidEmail(email)) {
            request.setAttribute("error", "Invalid email format!");
            request.getRequestDispatcher("customer-register.jsp").forward(request, response);
            return;
        }


        if (customerService.findByEmail(email) != null) {
            request.setAttribute("error", "Email already registered!");
            request.getRequestDispatcher("customer-register.jsp").forward(request, response);
            return;
        }

        String encrypt = Encryption.encrypt(password);

        Customer customer = new Customer();
        customer.setName(name);
        customer.setEmail(email);
        customer.setPassword(encrypt);
        customer.setPhoneNumber(phone);
        customer.setCustomerType(CustomerType.CUSTOMER);

        customerService.register(customer);
        response.sendRedirect("customer-login.jsp");
    }

    private boolean isValidEmail(String email) {
        return EMAIL_PATTERN.matcher(email).matches();
    }
}
