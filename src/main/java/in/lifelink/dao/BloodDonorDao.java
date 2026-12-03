package in.lifelink.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import in.lifelink.dbutil.DBConnection;
import in.lifelink.pojo.BloodDonorPojo;

public class BloodDonorDao {

	private BloodDonorDao() {

	}

	// Add Donor
	public static boolean addDonor(BloodDonorPojo donor) throws SQLException {

		String sql = "INSERT INTO blood_donors (name, blood_type, city, contact) VALUES (?, ?, ?, ?)";

		try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, donor.getName());
			ps.setString(2, donor.getBloodType());
			ps.setString(3, donor.getCity());
			ps.setString(4, donor.getContact());

			return ps.executeUpdate() > 0;
		}
	}

	// Get All Donors
	public static List<BloodDonorPojo> getAllDonors() throws SQLException {

		List<BloodDonorPojo> donors = new ArrayList<>();

		String sql = """
				SELECT donor_id,
				       name,
				       blood_type,
				       city,
				       contact,
				       blood_unit
				FROM blood_donors
				""";

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {

				BloodDonorPojo donor = new BloodDonorPojo();

				donor.setDonorId(rs.getInt("donor_id"));
				donor.setName(rs.getString("name"));
				donor.setBloodType(rs.getString("blood_type"));
				donor.setCity(rs.getString("city"));
				donor.setContact(rs.getString("contact"));
				donor.setBloodUnit(rs.getInt("blood_unit"));

				donors.add(donor);
			}
		}

		return donors;
	}

	// Delete Donor
	public static boolean deleteDonorById(int donorId) throws SQLException {

		String sql = "DELETE FROM blood_donors WHERE donor_id = ?";

		try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setInt(1, donorId);

			return ps.executeUpdate() > 0;
		}
	}

	// Update Donor Blood Units
	public static boolean updateDonorUnitById(int donorId, int bloodUnit) throws SQLException {

		String updateDonorSql = "UPDATE blood_donors SET blood_unit = ? WHERE donor_id = ?";

		Connection conn = null;

		try {

			conn = DBConnection.getConnection();
			conn.setAutoCommit(false);

			try (PreparedStatement ps = conn.prepareStatement(updateDonorSql)) {

				ps.setInt(1, bloodUnit);
				ps.setInt(2, donorId);

				int rowsUpdated = ps.executeUpdate();

				if (rowsUpdated == 0) {
					conn.rollback();
					return false;
				}

				boolean stockUpdated = BloodStockDao.updateBloodStock(conn, donorId, bloodUnit);

				if (!stockUpdated) {
					conn.rollback();
					return false;
				}

				conn.commit();
				return true;
			}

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