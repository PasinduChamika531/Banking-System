package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.inject.Inject;
import jakarta.security.enterprise.AuthenticationStatus;
import jakarta.security.enterprise.SecurityContext;
import jakarta.security.enterprise.authentication.mechanism.http.AuthenticationParameters;
import jakarta.security.enterprise.credential.UsernamePasswordCredential;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import lk.jiat.app.core.entity.Customer;
import lk.jiat.app.core.exception.CustomerLoginFailedException;
import lk.jiat.app.core.exception.LoginFailedException;
import lk.jiat.app.core.remote.CustomerService;
import lk.jiat.app.core.util.Encryption;

@WebServlet("/login")
public class CustomerLoginServlet extends HttpServlet {

    @Inject
    private SecurityContext securityContext;

    @EJB
    private CustomerService customerService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        String encrypt = Encryption.encrypt(password);

        AuthenticationParameters parameters = AuthenticationParameters.withParams()
                .credential(new UsernamePasswordCredential(email, encrypt));
        AuthenticationStatus status = securityContext.authenticate(request, response, parameters);



        if(status == AuthenticationStatus.SUCCESS) {
            Customer customer = customerService.findByEmail(email);
            HttpSession session = request.getSession();
            session.setAttribute("customer", customer);
            response.sendRedirect("customer/dashboard");
        }else{

            System.out.println("Customer Login Failed");
            throw new CustomerLoginFailedException("Invalid Email or Password");
        }

    }
}
