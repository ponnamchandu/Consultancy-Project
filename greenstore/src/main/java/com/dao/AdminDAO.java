package com.dao;

import java.sql.*;

public class AdminDAO {
    private static final String URL =
        "jdbc:mysql://localhost:3306/greenstores";
    private static final String USER = "root";
    private static final String PASSWORD = "root";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("✅ MySQL JDBC Driver Loaded Successfully!");
        } catch (ClassNotFoundException e) {
            System.out.println("❌ MySQL JDBC Driver not found!");
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    // ✅ Update Vendor Status (approve or reject)
    public String updateVendorStatus(String username, String newStatus) {
        String status = "error";
        try (Connection con = getConnection()) {
            PreparedStatement ps = con.prepareStatement(
                "UPDATE vendors SET status = ? WHERE username = ?");
            ps.setString(1, newStatus);
            ps.setString(2, username);

            int rows = ps.executeUpdate();
            status = (rows > 0) ? "success" : "notfound";
        } catch (Exception e) {
            System.out.println("Error updating vendor status: " + e);
            e.printStackTrace();
        }
        return status;
    }

    // ✅ Fetch all vendors with "pending" status (for Admin JSP view)
    public ResultSet getPendingVendors(Connection con) throws SQLException {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM vendors WHERE status = 'pending'");
        return ps.executeQuery();
    }
}
