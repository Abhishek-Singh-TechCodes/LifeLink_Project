package in.lifelink.servlet;

import java.io.IOException;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class AdminLoginServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		ServletConfig config = getServletConfig();

		String adminEmail = config.getInitParameter("admin_email");
		String adminPassword = config.getInitParameter("admin_password");
		String email = req.getParameter("email");
		String password = req.getParameter("password");

		if (adminEmail.equalsIgnoreCase(email) && adminPassword.equals(password)) {
			HttpSession session = req.getSession();
			session.setAttribute("isAdmin", Boolean.TRUE);
			session.setMaxInactiveInterval(30 * 60);
			resp.sendRedirect(req.getContextPath() + "/AdminDashboard");
		} else {
			req.setAttribute("status", "failed");
			req.getRequestDispatcher("/jsp/admin/admin_login.jsp").forward(req, resp);
		}
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		doGet(req, resp);
	}
}