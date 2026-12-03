package in.lifelink.servlet;

import java.io.IOException;
import java.sql.SQLException;

import in.lifelink.dao.BloodRequestDao;
import in.lifelink.pojo.BloodRequestPojo;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class HospitalRequestServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String hospitalName = req.getParameter("hospital_name");
		String bloodType = req.getParameter("blood_type");
		String urgency = req.getParameter("urgency");

		try {
			int requestedUnits = Integer.parseInt(req.getParameter("requested_units"));

			BloodRequestPojo request = new BloodRequestPojo();

			request.setHospitalName(hospitalName);
			request.setBloodType(bloodType);
			request.setUrgency(urgency);
			request.setRequestedUnits(requestedUnits);

			boolean result = BloodRequestDao.addBloodRequest(request);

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
		req.getRequestDispatcher("/jsp/hospital_request.jsp").forward(req, resp);
	}
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		doPost(req, resp);
	}
}