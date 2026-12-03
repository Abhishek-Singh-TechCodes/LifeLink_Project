package in.lifelink.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import in.lifelink.dbutil.DBConnection;

public class AdminDao {

    private AdminDao() {

    }

    public static int[] getTotalBloodBankCounts() throws SQLException {

        int totalDonors = 0;
        int totalRequests = 0;
        int totalUnits = 0;

        try (Connection conn = DBConnection.getConnection()) {

            // Total Donors
            String donorQuery = "SELECT COUNT(*) FROM blood_donors";

            try (PreparedStatement ps = conn.prepareStatement(donorQuery);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    totalDonors = rs.getInt(1);
                }
            }

            // Pending Requests
            String requestQuery = "SELECT COUNT(*) FROM blood_requests WHERE status = ?";

            try (PreparedStatement ps = conn.prepareStatement(requestQuery)) {

                ps.setString(1, "Pending");

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        totalRequests = rs.getInt(1);
                    }
                }
            }

            // Available Blood Units
            String stockQuery = "SELECT SUM(available_units) FROM blood_stock";

            try (PreparedStatement ps = conn.prepareStatement(stockQuery);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    totalUnits = rs.getInt(1);
                }
            }
        }

        return new int[] { totalDonors, totalRequests, totalUnits };
    }
}