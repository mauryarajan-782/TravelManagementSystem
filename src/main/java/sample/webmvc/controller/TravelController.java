package sample.webmvc.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import sample.webmvc.dao.BookingDAO;
import sample.webmvc.dao.UserDAO;
import sample.webmvc.model.Booking;
import sample.webmvc.model.User;
import jakarta.servlet.http.HttpSession;

@Controller
public class TravelController {

    @RequestMapping("/")
    public String home() {
        return "home";
    }

    @RequestMapping("/packages")
    public String packages() {
        return "packages";
    }

    @RequestMapping("/manali")
    public String manali() {
        return "manali";
    }
    
    @RequestMapping("/goa")
    public String goa() {
    		return "goa";
    }
    
    @RequestMapping("/jaipur")
    public String jaipur() {
    		return "jaipur";
    }
    
    @RequestMapping("/mumbai")
    public String mumbai() {
    		return "mumbai";
    }
    
    @RequestMapping("/dubai")
    public String dubai() {
    		return "dubai";
    }
    
    @RequestMapping("/agra")
    public String agra() {
    		return "agra";
    }
    
    @RequestMapping("/mathura")
    public String mathura() {
    		return "mathura";
    }
    
    @RequestMapping("/rishikesh")
    public String rishikesh() {
    		return "rishikesh";
    }

    @RequestMapping("/booking")
    public String booking() {
        return "booking";
    }

    @PostMapping("/confirmbooking")
    public String confirmbooking(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("phone") String phone,
            @RequestParam("destination") String destination,
            @RequestParam("travelDate") String travelDate,
            @RequestParam("people") String people,
            Model model) {

        if (name == null || name.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            phone == null || !phone.matches("[0-9]{10}") ||
            destination == null ||
            travelDate == null || travelDate.trim().isEmpty() ||
            people == null || people.trim().isEmpty()) {

            return "booking";
        }

        int numberOfPeople = Integer.parseInt(people);

        if (numberOfPeople < 1 || numberOfPeople > 5) {
            return "booking";
        }

        double pricePerPerson = getPricePerPerson(destination);

        if (pricePerPerson == 0) {
            return "booking";
        }

        double totalPrice = pricePerPerson * numberOfPeople;

        Booking booking = new Booking(
                name,
                email,
                phone,
                destination,
                travelDate,
                numberOfPeople
        );

        booking.setTotalPrice(totalPrice);

        BookingDAO dao = new BookingDAO();

        boolean saved = dao.saveBooking(booking);

        if (saved) {
            model.addAttribute("name", name);
            model.addAttribute("email", email);
            model.addAttribute("phone", phone);
            model.addAttribute("destination", destination);
            model.addAttribute("travelDate", travelDate);
            model.addAttribute("people", numberOfPeople);
            model.addAttribute("pricePerPerson", pricePerPerson);
            model.addAttribute("totalPrice", totalPrice);

            return "bookingSuccess";
        } else {
            return "booking";
        }
    }
    
    @PostMapping("/register")
    public String register(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("phone") String phone,
            @RequestParam("password") String password,
            @RequestParam("confirmPassword") String confirmPassword) {

        if (name == null || name.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            confirmPassword == null || confirmPassword.trim().isEmpty()) {

            return "register";
        }

        // Password match check
        if (!password.equals(confirmPassword)) {
            return "register";
        }

        User user = new User(
                name,
                email,
                phone,
                password
        );

        UserDAO dao = new UserDAO();

        boolean saved = dao.saveUser(user);

        if (saved) {
            return "login";
        }

        return "register";
    }
    
    @RequestMapping("/register")
    public String registerPage() {
        return "register";
    }
    
    @RequestMapping("/login")
    public String loginPage() {
        return "login";
    }
    
    @PostMapping("/login")
    public String login(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            Model model,
            HttpSession session) {

        UserDAO dao = new UserDAO();

        boolean valid = dao.checkLogin(email, password);

        if (valid) {

            String name = dao.getUserName(email);

            session.setAttribute("userName", name);
            session.setAttribute("userEmail", email);

            model.addAttribute("loginSuccess",
                    "Login Successful!");

            return "home";
        }

        model.addAttribute("loginError",
                "Invalid email or password.");

        return "login";
    }
    
    @RequestMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/";
    }
    
    @RequestMapping("/destinations")
    public String destinations() {

        return "destinations";
    }
    
    @RequestMapping("/mybookings")
    public String mybookings(HttpSession session, Model model) {
    	
    	String email = (String) session.getAttribute("userEmail");
    	
    	if (email == null || email.trim().isEmpty()) {
    		return "redirect:/login";
    	}
    	
    	BookingDAO dao = new BookingDAO();
    	
    	List<Booking> booking = dao.getBookingsByEmail(email);
    	
    	model.addAttribute("bookings", booking);
    	
    	return "myBookings";
    }
    
    @PostMapping("/cancelbooking")
    public String cancelBooking(@RequestParam("bookingId") int bookingId, HttpSession session) {

        String email = (String) session.getAttribute("userEmail");

        if (email == null || email.trim().isEmpty()) {
            return "redirect:/login";
        }

        BookingDAO dao = new BookingDAO();
        dao.cancelBooking(bookingId, email);

        return "redirect:/mybookings";
    }
    
    @GetMapping("/editbooking")
    public String editBooking(@RequestParam("id") int bookingid, HttpSession session, Model model) {
    	
    	if(session.getAttribute("userEmail") == null) {
    		return "redirect:/login";
    	}
    	
    	String email = (String) session.getAttribute("userEmail");
    	
    	BookingDAO dao = new BookingDAO();
    	List<Booking> bookings = dao.getBookingsByEmail(email);
    	
    	for(Booking b : bookings) {
    		if(b.getId() == bookingid) {
    			model.addAttribute("booking", b);
    			return"editBooking";
    		}
    	}
    	
    	return "redirect:/mybookings";
    }
    



@PostMapping("/updatebooking")
public String updateBooking(
        @RequestParam("id") int bookingId,
        @RequestParam("name") String name,
        @RequestParam("email") String newEmail,
        @RequestParam("phone") String phone,
        @RequestParam("destination") String destination,
        @RequestParam("travelDate") String travelDate,
        @RequestParam("people") int people,
        HttpSession session) {

    if (session.getAttribute("userEmail") == null) {
        return "redirect:/login";
    }

    if (name == null || name.trim().isEmpty()
            || newEmail == null || newEmail.trim().isEmpty()
            || phone == null || !phone.matches("[0-9]{10}")
            || destination == null
            || travelDate == null || travelDate.trim().isEmpty()
            || people < 1 || people > 5) {

        return "redirect:/mybookings";
    }

    double pricePerPerson = getPricePerPerson(destination);

    if (pricePerPerson == 0) {
        return "redirect:/mybookings";
    }

    double totalPrice = pricePerPerson * people;

    String email = (String) session.getAttribute("userEmail");

    BookingDAO dao = new BookingDAO();

    boolean updated = dao.updateBooking(
            bookingId,
            email,
            name.trim(),
            newEmail.trim(),
            phone,
            destination,
            travelDate,
            people,
            totalPrice
    );

    if (updated) {
        session.setAttribute("userEmail", newEmail.trim());
    }

    return "redirect:/mybookings";
}



private double getPricePerPerson(String destination) {

    switch (destination) {
        case "Manali":
            return 15000;

        case "Goa":
            return 12000;

        case "Dubai":
            return 45000;

        case "Mathura":
            return 5000;

        case "Rishikesh":
            return 8000;

        case "Jaipur":
            return 10000;

        case "Mumbai":
            return 12000;

        case "Agra":
            return 6000;

        default:
            return 0;
    }
}



}