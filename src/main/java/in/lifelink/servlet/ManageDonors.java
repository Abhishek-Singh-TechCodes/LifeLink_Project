package in.lifelink.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import in.lifelink.dao.BloodDonorDao;
import in.lifelink.pojo.BloodDonorPojo;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class ManageDonors extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        Boolean isAdmin = (session == null)
                ? null
                : (Boolean) session.getAttribute("isAdmin");

        if (isAdmin == null || !isAdmin) {
            resp.sendRedirect(req.getContextPath() + "/jsp/admin/admin_login.jsp");
            return;
        }

        try {

            List<BloodDonorPojo> donors =
                    BloodDonorDao.getAllDonors();

            req.setAttribute("donorList", donors);
            req.setAttribute("status","success");

        } catch (SQLException e) {

            e.printStackTrace();

            req.setAttribute("status", "failed");
        }

        req.getRequestDispatcher("/jsp/admin/manage_donors.jsp")
                .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        Boolean isAdmin = (session == null)
                ? null
                : (Boolean) session.getAttribute("isAdmin");

        if (isAdmin == null || !isAdmin) {
            resp.sendRedirect(req.getContextPath() + "/jsp/admin/admin_login.jsp");
            return;
        }

        try {

            String action = req.getParameter("action");

            boolean result = false;

            if ("delete".equalsIgnoreCase(action)) {

                int id = Integer.parseInt(req.getParameter("id"));

                result = BloodDonorDao.deleteDonorById(id);

            } else if ("update".equalsIgnoreCase(action)) {

                int id = Integer.parseInt(req.getParameter("id"));

                int unit = Integer.parseInt(req.getParameter("unit"));

                result = BloodDonorDao.updateDonorUnitById(id, unit);

            } else {

                req.setAttribute("status", "failed");

                doGet(req, resp);

                return;
            }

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