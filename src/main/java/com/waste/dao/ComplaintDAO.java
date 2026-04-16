package com.waste.dao;

import com.waste.config.DBConfig;
import com.waste.model.Complaint;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ComplaintDAO {

    // Submit a new complaint
    public boolean submitComplaint(Complaint c) throws SQLException {
        String query = "INSERT INTO complaints (user_id, title, description, location_name, location_link) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, c.getUserId());
            ps.setString(2, c.getTitle());
            ps.setString(3, c.getDescription());
            ps.setString(4, c.getLocationName());
            ps.setString(5, c.getLocationLink());

            return ps.executeUpdate() > 0;
        }
    }

    // Get all complaints for a specific user
    public List<Complaint> getComplaintsByUserId(int userId) throws SQLException {
        List<Complaint> list = new ArrayList<>();
        String query = "SELECT * FROM complaints WHERE user_id = ? ORDER BY submitted_at DESC";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(mapComplaint(rs));
            }
        }
        return list;
    }

    // Get all complaints (admin)
    public List<Complaint> getAllComplaints() throws SQLException {
        List<Complaint> list = new ArrayList<>();
        String query = "SELECT c.*, u.full_name FROM complaints c " +
                       "JOIN users u ON c.user_id = u.user_id " +
                       "ORDER BY c.submitted_at DESC";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Complaint c = mapComplaint(rs);
                c.setUserName(rs.getString("full_name"));
                list.add(c);
            }
        }
        return list;
    }

    // Get single complaint by ID
    public Complaint getComplaintById(int complaintId) throws SQLException {
        String query = "SELECT c.*, u.full_name FROM complaints c " +
                       "JOIN users u ON c.user_id = u.user_id " +
                       "WHERE c.complaint_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, complaintId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Complaint c = mapComplaint(rs);
                c.setUserName(rs.getString("full_name"));
                return c;
            }
        }
        return null;
    }

    // Update complaint status and log the update
    public boolean updateComplaintStatus(int complaintId, String status, int adminId, String note) throws SQLException {
        Connection conn = null;
        try {
            conn = DBConfig.getConnection();
            conn.setAutoCommit(false);

            // Update complaint status
            String updateQuery = "UPDATE complaints SET status = ?, updated_at = CURRENT_TIMESTAMP WHERE complaint_id = ?";
            PreparedStatement ps1 = conn.prepareStatement(updateQuery);
            ps1.setString(1, status);
            ps1.setInt(2, complaintId);
            ps1.executeUpdate();

            // Log the update in complaint_updates
            String logQuery = "INSERT INTO complaint_updates (complaint_id, updated_by, note) VALUES (?, ?, ?)";
            PreparedStatement ps2 = conn.prepareStatement(logQuery);
            ps2.setInt(1, complaintId);
            ps2.setInt(2, adminId);
            ps2.setString(3, note);
            ps2.executeUpdate();

            conn.commit();
            return true;

        } catch (SQLException e) {
            if (conn != null) conn.rollback();
            throw e;
        } finally {
            if (conn != null) conn.setAutoCommit(true);
            if (conn != null) conn.close();
        }
    }

    // Search complaints by user
    public List<Complaint> searchComplaintsByUser(int userId, String keyword) throws SQLException {
        List<Complaint> list = new ArrayList<>();
        String query = "SELECT * FROM complaints WHERE user_id = ? " +
                       "AND (title LIKE ? OR location_name LIKE ? OR status LIKE ?) " +
                       "ORDER BY submitted_at DESC";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            String kw = "%" + keyword + "%";
            ps.setInt(1, userId);
            ps.setString(2, kw);
            ps.setString(3, kw);
            ps.setString(4, kw);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapComplaint(rs));
            }
        }
        return list;
    }

    // Search all complaints (admin)
    public List<Complaint> searchAllComplaints(String keyword) throws SQLException {
        List<Complaint> list = new ArrayList<>();
        String query = "SELECT c.*, u.full_name FROM complaints c " +
                       "JOIN users u ON c.user_id = u.user_id " +
                       "WHERE c.title LIKE ? OR c.location_name LIKE ? " +
                       "OR c.status LIKE ? OR u.full_name LIKE ? " +
                       "ORDER BY c.submitted_at DESC";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            String kw = "%" + keyword + "%";
            ps.setString(1, kw);
            ps.setString(2, kw);
            ps.setString(3, kw);
            ps.setString(4, kw);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Complaint c = mapComplaint(rs);
                c.setUserName(rs.getString("full_name"));
                list.add(c);
            }
        }
        return list;
    }

    // Get most recent complaints
    public List<Complaint> getRecentComplaints(int userId, int limit) throws SQLException {
        List<Complaint> list = new ArrayList<>();
        String query = "SELECT * FROM complaints WHERE user_id = ? " +
                       "ORDER BY submitted_at DESC LIMIT ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, userId);
            ps.setInt(2, limit);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapComplaint(rs));
            }
        }
        return list;
    }

    // Get recent complaints for admin
    public List<Complaint> getRecentAllComplaints(int limit) throws SQLException {
        List<Complaint> list = new ArrayList<>();
        String query = "SELECT c.*, u.full_name FROM complaints c " +
                       "JOIN users u ON c.user_id = u.user_id " +
                       "ORDER BY c.submitted_at DESC LIMIT ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Complaint c = mapComplaint(rs);
                c.setUserName(rs.getString("full_name"));
                list.add(c);
            }
        }
        return list;
    }

    // Count complaints by status for a user
    public int countByStatusForUser(int userId, String status) throws SQLException {
        String query = "SELECT COUNT(*) FROM complaints WHERE user_id = ? AND status = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, userId);
            ps.setString(2, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    // Count all complaints by status (admin)
    public int countByStatus(String status) throws SQLException {
        String query = "SELECT COUNT(*) FROM complaints WHERE status = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    // Count total complaints for a user
    public int countByUserId(int userId) throws SQLException {
        String query = "SELECT COUNT(*) FROM complaints WHERE user_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    // Count total complaints (admin)
    public int countAll() throws SQLException {
        String query = "SELECT COUNT(*) FROM complaints";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    // Helper method to map ResultSet to Complaint object
    private Complaint mapComplaint(ResultSet rs) throws SQLException {
        Complaint c = new Complaint();
        c.setComplaintId(rs.getInt("complaint_id"));
        c.setUserId(rs.getInt("user_id"));
        c.setTitle(rs.getString("title"));
        c.setDescription(rs.getString("description"));
        c.setLocationName(rs.getString("location_name"));
        c.setLocationLink(rs.getString("location_link"));
        c.setStatus(rs.getString("status"));
        c.setSubmittedAt(rs.getTimestamp("submitted_at"));
        c.setUpdatedAt(rs.getTimestamp("updated_at"));
        return c;
    }
}