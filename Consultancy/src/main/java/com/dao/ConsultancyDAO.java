package com.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.model.Consultancy;
import com.util.DBConnection;

public class ConsultancyDAO {
	String status = "fail";

	public String consultancyRegister(Consultancy cr) {

		try (Connection con = DBConnection.getConnection()) {
			PreparedStatement ps = con.prepareStatement(
					"Insert into consultancy(fullname,email,mobileno,city,state,password,)values(?,?,?,?,?,?)");
			ps.setString(1, cr.getFullname());
			ps.setString(2, cr.getEmail());
			ps.setString(3, cr.getMobileno());
			ps.setString(4, cr.getPassword());
			ps.setString(5, cr.getCity());
			ps.setString(6, cr.getState());
			int n = ps.executeUpdate();
			if (n > 0) {
				status = "success";
				System.out.println(n + "row affected");
			} else {
				System.out.println("sowething went wrong");
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;

	}

	public String updateUser(Consultancy cr) {
		String isUpdated = "fail";

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement(
						"UPDATE users SET fullname=?, email=?, password=? ,mobileno=?,city=?,state=? WHERE id=?")) {

			ps.setString(1, cr.getFullname());
			ps.setString(2, cr.getEmail());
			ps.setString(3, cr.getPassword());
			ps.setString(4, cr.getMobileno());
			ps.setString(5, cr.getCity());
			ps.setString(6, cr.getState());

			int rows = ps.executeUpdate();
			if (rows > 0) {
				isUpdated = "success";
			}

		} catch (SQLException e) {
			System.out.println("❌ Error while updating user: " + e.getMessage());
			e.printStackTrace();
		}

		return isUpdated;
	}

	public String deleteuser (int id) {

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement ps = conn.prepareStatement("DELETE FROM consultancy WHERE id = ?")) {

			ps.setInt(1, id);
			int rowsAffected = ps.executeUpdate();
			

		} catch (SQLException e) {
			e.printStackTrace();
			return status;
		}
		return status;
	}

	public boolean  validate(String email, String password) {
		String sql = "SELECT * FROM users WHERE email = ? AND password = ?";

		try (Connection conn = DBConnection.getConnection();
			PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, email);
			ps.setString(2, password); // In production, compare hashed passwords

			ResultSet rs = ps.executeQuery();
			return rs.next();

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

}
