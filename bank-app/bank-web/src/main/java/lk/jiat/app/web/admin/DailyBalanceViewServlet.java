package lk.jiat.app.web.admin;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lk.jiat.app.core.entity.DailyBalance;
import lk.jiat.app.core.remote.InterestService;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/admin/view-daily-balances")
public class DailyBalanceViewServlet extends HttpServlet {

    @EJB
    private InterestService interestService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String from = req.getParameter("fromDate");
        String to = req.getParameter("toDate");

        List<DailyBalance> balances;
        if (from != null && to != null && !from.isBlank() && !to.isBlank()) {
            LocalDate fromDate = LocalDate.parse(from);
            LocalDate toDate = LocalDate.parse(to);
            balances = interestService.getBalancesBetween(fromDate, toDate);
        } else {
            balances = interestService.getAllDailyBalances();
        }

        req.setAttribute("dailyBalances", balances);
        req.getRequestDispatcher("/admin/view-daily-balances.jsp").forward(req, resp);
    }
}
