package in.lifelink.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import in.lifelink.dao.BloodStockDao;
import in.lifelink.pojo.BloodStockPojo;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class ManageBloodStock extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        Boolean isAdmin = (session == null)
                ? null
                : (Boolean) session.getAttribute("isAdmin");

        if (isAdmin == null || !isAdmin) {

            resp.sendRedirect(
                    req.getContextPath() + "/jsp/admin/admin_login.jsp");

            return;
        }

        try {

            List<BloodStockPojo> bloodStockList =
                    BloodStockDao.getAllBloodStock();

            req.setAttribute("bloodStockList", bloodStockList);

        } catch (SQLException e) {

            e.printStackTrace();

            req.setAttribute("status", "failed");
        }

        req.getRequestDispatcher("/jsp/admin/blood_stock.jsp")
                .forward(req, resp);
    }
    @Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		doGet(req, resp);
	}

}