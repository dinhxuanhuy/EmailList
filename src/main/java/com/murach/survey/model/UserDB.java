package com.murach.survey.model;
import Database.DatabaseConnection;

import java.io.*;
import java.sql.*;

public class UserDB {
    public static void insert(User user) {
        try (Connection conn = DatabaseConnection.getConnection()) {
            // Check if email exists
            String checkSql = "SELECT COUNT(*) FROM users WHERE email = ?";
            PreparedStatement checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setString(1, user.getEmail());
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next() && rs.getInt(1) > 0) {
                System.out.println("Email already exists: " + user.getEmail());
                return; // or throw exception
            }

            // Insert user
            String sql = "INSERT INTO users (email, firstname, lastname) VALUES (?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, user.getEmail());
            stmt.setString(2, user.getFirstName());
            stmt.setString(3, user.getLastName());
            stmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }


}
