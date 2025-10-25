package lk.jiat.app.web.admin;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lk.jiat.app.core.entity.InterestRatePolicy;
import lk.jiat.app.core.remote.InterestRatePolicyService;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/manage-interest")
public class ManageInterestRateServlet extends HttpServlet {

    @EJB
    private InterestRatePolicyService interestRateService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<InterestRatePolicy> policies = interestRateService.getAllPolicies();
        request.setAttribute("interestPolicies", policies);
        request.getRequestDispatcher("/admin/manage-interest.jsp").forward(request, response);
    }
}
