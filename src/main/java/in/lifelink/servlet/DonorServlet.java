package in.lifelink.servlet;

import java.io.IOException;
import java.sql.SQLException;

import in.lifelink.dao.BloodDonorDao;
import in.lifelink.pojo.BloodDonorPojo;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DonorServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String name = req.getParameter("name");
		String bloodType = req.getParameter("blood_type");
		String city = req.getParameter("city");
		String contact = req.getParameter("contact");

		BloodDonorPojo donor = new BloodDonorPojo();

		donor.setName(name);
		donor.setBloodType(bloodType);
		donor.setCity(city);
		donor.setContact(contact);

		try {

			boolean result = BloodDonorDao.addDonor(donor);

			if (result) {
				req.setAttribute("status", "success");
			} else {
				req.setAttribute("status", "failed");
			}
		} catch (SQLException e) {
			e.printStackTrace();
			req.setAttribute("status", "failed");
		}
		req.getRequestDispatcher("/jsp/donor_register.jsp").forward(req, resp);
	}
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		doPost(req, resp);
	}

}