package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Application;

public class ApplicationDAO {

    public boolean apply(Application app) {
        boolean f = false;
        try {
            Connection conn = DBConnect.getConnection();
            String sql = "INSERT INTO applications(user_id, internship_id, resume_path, status) VALUES(?,?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, app.getUserId());
            ps.setInt(2, app.getInternshipId());
            ps.setString(3, app.getResumePath());
            ps.setString(4, "Pending");  // default status
            int r = ps.executeUpdate();
            if(r>0) f = true;
        } catch(Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    public List<Application> getApplicationsByUser(int userId) {
        List<Application> list = new ArrayList<>();
        try {
            Connection conn = DBConnect.getConnection();
            String sql = "SELECT * FROM applications WHERE user_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                Application app = new Application();
                app.setId(rs.getInt("id"));
                app.setUserId(rs.getInt("user_id"));
                app.setInternshipId(rs.getInt("internship_id"));
                app.setResumePath(rs.getString("resume_path"));
                app.setStatus(rs.getString("status"));
                app.setAppliedOn(rs.getTimestamp("applied_on"));
                list.add(app);
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public boolean updateStatus(int appId, String status) {
        boolean f = false;
        try {
            Connection conn = DBConnect.getConnection();
            String sql = "UPDATE applications SET status=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, appId);
            int r = ps.executeUpdate();
            if(r > 0) f = true;
        } catch(Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    // <-- Add this method below -->
    public List<Application> getAllApplications() {
        List<Application> list = new ArrayList<>();
        try {
            Connection conn = DBConnect.getConnection();
            String sql = "SELECT * FROM applications ORDER BY applied_on DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                Application app = new Application();
                app.setId(rs.getInt("id"));
                app.setUserId(rs.getInt("user_id"));
                app.setInternshipId(rs.getInt("internship_id"));
                app.setResumePath(rs.getString("resume_path"));
                app.setStatus(rs.getString("status"));
                app.setAppliedOn(rs.getTimestamp("applied_on"));
                list.add(app);
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return list;
    }

}
