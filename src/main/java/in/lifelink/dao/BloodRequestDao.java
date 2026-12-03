package in.lifelink.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import in.lifelink.dbutil.DBConnection;
import in.lifelink.pojo.BloodRequestPojo;

public class BloodRequestDao {

    private BloodRequestDao() {

    }

    // Add Blood Request
    public static boolean addBloodRequest(BloodRequestPojo request) throws SQLException {

        String sql = """
                INSERT INTO blood_requests
                (hospital_name, blood_type, urgency, requested_units)
                VALUES (?, ?, ?, ?)
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, request.getHospitalName());
            ps.setString(2, request.getBloodType());
            ps.setString(3, request.getUrgency());
            ps.setInt(4, request.getRequestedUnits());

            return ps.executeUpdate() > 0;
        }
    }

    // Get All Blood Requests
    public static List<BloodRequestPojo> getAllBloodRequests() throws SQLException {

        List<BloodRequestPojo> requests = new ArrayList<>();

        String sql = """
                SELECT request_id,
                       hospital_name,
                       blood_type,
                       urgency,
                       request_date,
                       requested_units,
                       status
                FROM blood_requests
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                BloodRequestPojo request = new BloodRequestPojo();

                request.setRequestId(rs.getInt("request_id"));
                request.setHospitalName(rs.getString("hospital_name"));
                request.setBloodType(rs.getString("blood_type"));
                request.setUrgency(rs.getString("urgency"));
                request.setRequestDate(rs.getDate("request_date"));
                request.setRequestedUnits(rs.getInt("requested_units"));
                request.setStatus(rs.getString("status"));

                requests.add(request);
            }
        }

        return requests;
    }

    // Update Request Status
    public static boolean updateStatusById(int requestId, String status) throws SQLException {

        Connection conn = null;

        try {

            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            if ("approved".equalsIgnoreCase(status)) {

                boolean stockUpdated =
                        BloodStockDao.updateBloodStockByRequestId(conn, requestId);

                if (!stockUpdated) {
                    conn.rollback();
                    return false;
                }
            }

            String sql = "UPDATE blood_requests SET status = ? WHERE request_id = ?";

            try (PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, status);
                ps.setInt(2, requestId);

                int rowsUpdated = ps.executeUpdate();

                if (rowsUpdated == 0) {
                    conn.rollback();
                    return false;
                }
            }

            conn.commit();
            return true;

        } catch (SQLException e) {

            if (conn != null) {
                conn.rollback();
            }

            throw e;

        } finally {

            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
    }
}