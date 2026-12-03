package in.lifelink.dbutil;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

	private static String url;
	private static String username;
	private static String password;

	private DBConnection() {

	}

	public static void initialize(String dbUrl, String dbUsername, String dbPassword) {

		url = dbUrl;
		username = dbUsername;
		password = dbPassword;

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new RuntimeException("Unable to load MySQL JDBC Driver.", e);
		}
	}

	public static Connection getConnection() throws SQLException {

		return DriverManager.getConnection(url, username, password);

	}

}