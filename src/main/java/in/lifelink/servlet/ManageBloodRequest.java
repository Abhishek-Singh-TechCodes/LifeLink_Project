package in.lifelink.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import in.lifelink.dao.BloodRequestDao;
import in.lifelink.pojo.BloodRequestPojo;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class ManageBloodRequest extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);

		Boolean isAdmin = (session == null) ? null : (Boolean) session.getAttribute("isAdmin");

		if (isAdmin == null || !isAdmin) {
			resp.sendRedirect(req.getContextPath() + "/jsp/admin/admin_login.jsp");
			return;
		}

		try {

			List<BloodRequestPojo> bloodRequests = BloodRequestDao.getAllBloodRequests();

			req.setAttribute("bloodReqList", bloodRequests);
			req.setAttribute("status", "success");

		} catch (SQLException e) {

			e.printStackTrace();

			req.setAttribute("status", "failed");
		}

		req.getRequestDispatcher("/jsp/admin/manage_requests.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);

		Boolean isAdmin = (session == null) ? null : (Boolean) session.getAttribute("isAdmin");

		if (isAdmin == null || !isAdmin) {
			resp.sendRedirect(req.getContextPath() + "/jsp/admin/admin_login.jsp");
			return;
		}

		try {

			int id = Integer.parseInt(req.getParameter("id"));

			String status = req.getParameter("status");

			boolean result = BloodRequestDao.updateStatusById(id, status);

			if (result) {

				req.setAttribute("status", "success");

			} else {

				req.setAttribute("status", "failed");
			}

		} catch (NumberFormatException e) {

			req.setAttribute("status", "failed");

		} catch (SQLException e) {

			e.printStackTrace();

			req.setAttribute("status", "failed");
		}

		doGet(req, resp);
	}

}