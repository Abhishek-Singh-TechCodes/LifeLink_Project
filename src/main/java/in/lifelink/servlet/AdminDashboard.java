package in.lifelink.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;

import in.lifelink.dao.AdminDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class AdminDashboard extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);
		if (session == null) {

			resp.sendRedirect(req.getContextPath() + "/jsp/admin/admin_login.jsp");
			return;
		}

		Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");
		if (isAdmin == null || !isAdmin) {

			resp.sendRedirect(req.getContextPath() + "/jsp/admin/admin_login.jsp");
			return;
		}

		try {

			int[] counts = AdminDao.getTotalBloodBankCounts();

			Map<String, Integer> stats = new HashMap<>();

			stats.put("total_donors", counts[0]);
			stats.put("blood_request", counts[1]);
			stats.put("stock_units", counts[2]);

			req.setAttribute("stats", stats);

		} catch (SQLException e) {

			req.setAttribute("status", "Unable to load dashboard.");

			e.printStackTrace();
		}

		req.getRequestDispatcher("/jsp/admin/admin_dashboard.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		doGet(req, resp);
	}
}