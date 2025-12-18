package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.model.User;
import com.util.DBConnection;

public class UserDAO {

    // ------------------------------
    // 1️⃣ Register User
    // ------------------------------
    public boolean registerUser(User user) {
        boolean isRegistered = false;

        // Removed confirm_password (not needed in DB)
        String sql = "INSERT INTO users (first_name, last_name, email, username, password, phone) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user.getFirstName());
            ps.setString(2, user.getLastName());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getUsername());
            ps.setString(5, user.getPassword());
            ps.setString(6, user.getPhone());

            int rows = ps.executeUpdate();
            if (rows > 0) {
                isRegistered = true;
            }

        } catch (SQLException e) {
            System.out.println("❌ Error while registering user: " + e.getMessage());
            e.printStackTrace();
        }

        return isRegistered;
    }

    // ------------------------------
    // 2️⃣ Update Profile
    // ------------------------------
    public boolean updateUser(User user) {
        boolean isUpdated = false;
        String sql = "UPDATE users SET first_name=?, last_name=?, email=?, phone=? WHERE id=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user.getFirstName());
            ps.setString(2, user.getLastName());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getPhone());
            ps.setInt(5, user.getId());

            int rows = ps.executeUpdate();
            if (rows > 0) {
                isUpdated = true;
            }

        } catch (SQLException e) {
            System.out.println("❌ Error while updating user: " + e.getMessage());
            e.printStackTrace();
        }

        return isUpdated;
    }

    // ------------------------------
    // 3️⃣ Check if Email Exists (useful for validation)
    // ------------------------------
    public boolean emailExists(String email, int currentUserId) {
        boolean exists = false;
        String sql = "SELECT id FROM users WHERE email = ? AND id != ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setInt(2, currentUserId);

            try (ResultSet rs = ps.executeQuery()) {
                exists = rs.next(); // true if another user has this email
            }

        } catch (SQLException e) {
            System.out.println("❌ Error while checking email: " + e.getMessage());
            e.printStackTrace();
        }

        return exists;
    }

    // ------------------------------
    // 4️⃣ Get User by Username + Password (for login)
    // ------------------------------
    public User getUserByCredentials(String username, String password) {
        User user = null;
        String sql = "SELECT * FROM users WHERE username=? AND password=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    user = new User();
                    user.setId(rs.getInt("id"));
                    user.setFirstName(rs.getString("first_name"));
                    user.setLastName(rs.getString("last_name"));
                    user.setEmail(rs.getString("email"));
                    user.setUsername(rs.getString("username"));
                    user.setPhone(rs.getString("phone"));
                }
            }

        } catch (SQLException e) {
            System.out.println("❌ Error while fetching user credentials: " + e.getMessage());
            e.printStackTrace();
        }

        return user;
    }

   
//
    // ✅ Verify current password
    public boolean checkCurrentPassword(int userId, String currentPassword) {
        boolean isValid = false;
        String sql = "SELECT * FROM users WHERE id=? AND password=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, currentPassword);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                isValid = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isValid;
    }

    // ✅ Update password
    public boolean updatePassword(int userId, String newPassword) {
        boolean isUpdated = false;
        String sql = "UPDATE users SET password=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newPassword);
            ps.setInt(2, userId);
            int rows = ps.executeUpdate();
            if (rows > 0) {
                isUpdated = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isUpdated;
    }


}