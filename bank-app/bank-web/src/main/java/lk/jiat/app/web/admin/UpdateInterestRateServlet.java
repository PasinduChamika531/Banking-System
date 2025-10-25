package lk.jiat.app.web.admin;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lk.jiat.app.core.enums.AccountType;
import lk.jiat.app.core.remote.InterestRatePolicyService;

import java.io.IOException;

@WebServlet("/admin/update-interest")
public class UpdateInterestRateServlet extends HttpServlet {

    @EJB
    private InterestRatePolicyService interestRateService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String typeStr = request.getParameter("accountType");
        String rateStr = request.getParameter("rate");

        try {
            AccountType type = AccountType.valueOf(typeStr);
            double rate = Double.parseDouble(rateStr);

            interestRateService.updateInterestRate(type, rate);
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/admin/manage-interest");
    }
}
