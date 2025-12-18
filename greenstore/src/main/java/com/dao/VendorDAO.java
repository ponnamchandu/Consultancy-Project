package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.model.VendorsLogin;

public class VendorDAO {

	public String registerVendor(VendorsLogin vl) {
		String status = "";
		try (Connection con = DBConnection.getConnection()) {
			PreparedStatement check = con.prepareStatement("SELECT * FROM vendors WHERE Username=? OR password=?");
			check.setString(1, vl.getUsername());
			check.setString(2, vl.getPassword());
			ResultSet rs = check.executeQuery();

			if (rs.next()) {
				status = "duplicate";
			} else {
				PreparedStatement ps = con.prepareStatement(
						"INSERT INTO vendors (Username, email, password, PANcard, company, phone, status) VALUES (?, ?, ?, ?, ?,?, 'pending')");
				ps.setString(1, vl.getUsername());
				ps.setString(2, vl.getEmail());
				ps.setString(3, vl.getPassword());
				ps.setString(4, vl.getPANcard());
				ps.setString(5, vl.getCompanyName());
				ps.setString(6, vl.getPhone());
				int rows = ps.executeUpdate();
				status = rows > 0 ? "success" : "failed";
			}
		} catch (Exception e) {
			e.printStackTrace();
			status = "error";
		}

		return status;
	}

	public boolean isVendorApproved(String Username, String password) {
		boolean approved = false;
		try (Connection con = DBConnection.getConnection()) {
			PreparedStatement ps = con
					.prepareStatement("SELECT * FROM vendors WHERE Username=? AND password=? AND status='approved'");
			ps.setString(1, Username);
			ps.setString(2, password);
			ResultSet rs = ps.executeQuery();
			approved = rs.next();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return approved;
	}

	public ResultSet getPendingVendors(Connection con) throws Exception {
		PreparedStatement ps = con.prepareStatement("SELECT Username, email, password, PANcard, companyName, phone FROM vendors WHERE status='pending'");
		return ps.executeQuery();
	}

	public boolean updateStatus(int id, String status) {
		boolean updated = false;
		try (Connection con = DBConnection.getConnection()) {
			PreparedStatement ps = con.prepareStatement("UPDATE vendors SET status=? WHERE id=?");
			ps.setString(1, status);
			ps.setInt(2, id);
			int rows = ps.executeUpdate();
			updated = rows > 0;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return updated;
	}

}
