package in.lifelink.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import in.lifelink.dbutil.DBConnection;
import in.lifelink.pojo.BloodStockPojo;

public class BloodStockDao {

    private BloodStockDao() {

    }

    // Get All Blood Stock
    public static List<BloodStockPojo> getAllBloodStock() throws SQLException {

        List<BloodStockPojo> stockList = new ArrayList<>();

        String sql = """
                SELECT blood_type,
                       available_units,
                       donated_units,
                       total_units
                FROM blood_stock
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                BloodStockPojo stock = new BloodStockPojo();

                stock.setBloodType(rs.getString("blood_type"));
                stock.setAvailableUnits(rs.getInt("available_units"));
                stock.setDonatedUnits(rs.getInt("donated_units"));
                stock.setTotalUnits(rs.getInt("total_units"));

                stockList.add(stock);
            }
        }

        return stockList;
    }

    // Used inside donor transaction
    public static boolean updateBloodStock(Connection conn,
                                           int donorId,
                                           int units) throws SQLException {

        String sql = """
                UPDATE blood_stock
                SET available_units = available_units + ?,
                    total_units = total_units + ?
                WHERE blood_type =
                (
                    SELECT blood_type
                    FROM blood_donors
                    WHERE donor_id = ?
                )
                """;

        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, units);
            ps.setInt(2, units);
            ps.setInt(3, donorId);

            return ps.executeUpdate() > 0;
        }
    }

    // Used inside request approval transaction
    public static boolean updateBloodStockByRequestId(Connection conn,
                                                      int requestId)
            throws SQLException {

        String detailSql = """
                SELECT blood_type,
                       requested_units
                FROM blood_requests
                WHERE request_id = ?
                """;

        String bloodType;
        int requestedUnits;

        try (PreparedStatement ps = conn.prepareStatement(detailSql)) {

            ps.setInt(1, requestId);

            try (ResultSet rs = ps.executeQuery()) {

                if (!rs.next()) {
                    return false;
                }

                bloodType = rs.getString("blood_type");
                requestedUnits = rs.getInt("requested_units");
            }
        }

        int availableUnits = getAvailableUnits(conn, bloodType);

        if (availableUnits < requestedUnits) {
            return false;
        }

        String updateSql = """
                UPDATE blood_stock
                SET available_units = available_units - ?,
                    donated_units = donated_units + ?,
                    total_units = available_units + donated_units
                WHERE blood_type = ?
                """;

        try (PreparedStatement ps = conn.prepareStatement(updateSql)) {

            ps.setInt(1, requestedUnits);
            ps.setInt(2, requestedUnits);
            ps.setString(3, bloodType);

            return ps.executeUpdate() > 0;
        }
    }

    private static int getAvailableUnits(Connection conn,
                                         String bloodType)
            throws SQLException {

        String sql = """
                SELECT available_units
                FROM blood_stock
                WHERE blood_type = ?
                """;

        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, bloodType);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getInt("available_units");
                }
            }
        }

        return 0;
    }
}