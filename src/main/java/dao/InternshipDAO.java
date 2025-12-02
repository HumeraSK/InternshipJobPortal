package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Internship;

public class InternshipDAO {

    public List<Internship> getAllInternships() {
        List<Internship> list = new ArrayList<>();
        try (Connection conn = DBConnect.getConnection()) {
            String sql = "SELECT * FROM internships ORDER BY id DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Internship i = new Internship();
                i.setId(rs.getInt("id"));
                i.setTitle(rs.getString("title"));
                i.setCompany(rs.getString("company"));
                i.setLocation(rs.getString("location"));
                i.setStipend(rs.getString("stipend"));
                i.setDuration(rs.getString("duration"));
                i.setDescription(rs.getString("description"));
                list.add(i);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Internship getInternshipById(int id) {
        Internship i = null;
        try (Connection conn = DBConnect.getConnection()) {
            String sql = "SELECT * FROM internships WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                i = new Internship();
                i.setId(rs.getInt("id"));
                i.setTitle(rs.getString("title"));
                i.setCompany(rs.getString("company"));
                i.setLocation(rs.getString("location"));
                i.setStipend(rs.getString("stipend"));
                i.setDuration(rs.getString("duration"));
                i.setDescription(rs.getString("description"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return i;
    }

    public boolean updateInternship(Internship i) {
        boolean f = false;
        try (Connection conn = DBConnect.getConnection()) {
            String sql = "UPDATE internships SET title=?, company=?, location=?, stipend=?, duration=?, description=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, i.getTitle());
            ps.setString(2, i.getCompany());
            ps.setString(3, i.getLocation());
            ps.setString(4, i.getStipend());
            ps.setString(5, i.getDuration());
            ps.setString(6, i.getDescription());
            ps.setInt(7, i.getId());
            int r = ps.executeUpdate();
            if (r > 0) f = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    public boolean deleteInternship(int id) {
        boolean f = false;
        try (Connection conn = DBConnect.getConnection()) {
            String sql = "DELETE FROM internships WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            int r = ps.executeUpdate();
            if (r > 0) f = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }
    
    public boolean addInternship(Internship i) {
        boolean f = false;
        try (Connection conn = DBConnect.getConnection()) {
            String sql = "INSERT INTO internships(title, company, location, stipend, duration, description, created_by) VALUES(?,?,?,?,?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, i.getTitle());
            ps.setString(2, i.getCompany());
            ps.setString(3, i.getLocation());
            ps.setString(4, i.getStipend());
            ps.setString(5, i.getDuration());
            ps.setString(6, i.getDescription());
            ps.setInt(7, i.getCreatedBy()); // the admin who added it
            int r = ps.executeUpdate();
            if(r > 0) f = true;
        } catch(Exception e) {
            e.printStackTrace();
        }
        return f;
    }

}

