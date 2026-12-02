package sample.webmvc.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import sample.webmvc.model.Booking;

public class BookingDAO {

    private String url = "jdbc:mysql://localhost:3306/travel_management";
    private String username = "root";
    private String password = "Maurya";

    // Database connection
    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(url, username, password);
    }

    // Save booking with total price
    public boolean saveBooking(Booking booking) {

        String sql = "INSERT INTO bookings "
                + "(name, email, phone, destination, travel_date, people, total_price) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, booking.getName());
            ps.setString(2, booking.getEmail());
            ps.setString(3, booking.getPhone());
            ps.setString(4, booking.getDestination());
            ps.setString(5, booking.getTravelDate());
            ps.setInt(6, booking.getPeople());
            ps.setDouble(7, booking.getTotalPrice());

            int result = ps.executeUpdate();

            return result > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get bookings by email
    public List<Booking> getBookingsByEmail(String email) {

        List<Booking> bookings = new ArrayList<>();

        String sql = "SELECT * FROM bookings WHERE email = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Booking booking = new Booking();

                    booking.setId(rs.getInt("id"));
                    booking.setName(rs.getString("name"));
                    booking.setEmail(rs.getString("email"));
                    booking.setPhone(rs.getString("phone"));
                    booking.setDestination(rs.getString("destination"));
                    booking.setTravelDate(rs.getString("travel_date"));
                    booking.setPeople(rs.getInt("people"));
                    booking.setTotalPrice(rs.getDouble("total_price"));

                    bookings.add(booking);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return bookings;
    }

    // Cancel booking
    public boolean cancelBooking(int bookingId, String email) {

        String sql = "DELETE FROM bookings WHERE id = ? AND email = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, bookingId);
            ps.setString(2, email);

            int result = ps.executeUpdate();

            return result > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Update booking with recalculated total price
    public boolean updateBooking(int bookingId, String email,
            String name, String newEmail, String phone,
            String destination, String travelDate, int people,
            double totalPrice) {

        String sql = "UPDATE bookings SET name = ?, email = ?, phone = ?, "
                + "destination = ?, travel_date = ?, people = ?, total_price = ? "
                + "WHERE id = ? AND email = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, newEmail);
            ps.setString(3, phone);
            ps.setString(4, destination);
            ps.setString(5, travelDate);
            ps.setInt(6, people);
            ps.setDouble(7, totalPrice);
            ps.setInt(8, bookingId);
            ps.setString(9, email);

            int result = ps.executeUpdate();

            return result > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}