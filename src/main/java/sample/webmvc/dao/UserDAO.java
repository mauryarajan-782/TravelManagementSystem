package sample.webmvc.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import sample.webmvc.model.User;

public class UserDAO {

    private String url = "jdbc:mysql://localhost:3306/travel_management";
    private String username = "root";
    private String password = "Maurya"
    		+ "";

    // Register user
    public boolean saveUser(User user) {

        String sql = "INSERT INTO users (name, email, phone, password) "
                   + "VALUES (?, ?, ?, ?)";

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    url, username, password);

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPhone());
            ps.setString(4, user.getPassword());

            int result = ps.executeUpdate();

            ps.close();
            con.close();

            return result > 0;

        } catch (Exception e) {

            e.printStackTrace();
            return false;
        }
    }


    // Verify login
    public boolean checkLogin(String email, String password) {

        String sql = "SELECT * FROM users WHERE email = ? AND password = ?";

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    url, username, this.password);

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            boolean valid = rs.next();

            rs.close();
            ps.close();
            con.close();

            return valid;

        } catch (Exception e) {

            e.printStackTrace();
            return false;
        }
    }
    
    public String getUserName(String email) {

        String sql = "SELECT name FROM users WHERE email = ?";

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    url, username, password);

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                String name = rs.getString("name");

                rs.close();
                ps.close();
                con.close();

                return name;
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();
        }

        return null;
    }
}