package lk.jiat.app.web.admin;

import jakarta.ejb.EJB;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import lk.jiat.app.core.enums.AccountStatus;
import lk.jiat.app.core.remote.AccountService;

import java.io.IOException;

@WebServlet("/admin/change-account-status")
public class ChangeAccountStatusServlet extends HttpServlet {

    @EJB
    private AccountService accountService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Long accountId = Long.parseLong(request.getParameter("accountId"));
        AccountStatus status = AccountStatus.valueOf(request.getParameter("status"));

        accountService.updateAccountStatus(accountId, status);

        response.sendRedirect(request.getContextPath() + "/admin/view-accounts");
    }
}
