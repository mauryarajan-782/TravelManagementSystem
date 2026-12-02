
package sample.webmvc.model;

public class Booking {

    private int id;
    private String name;
    private String email;
    private String phone;
    private String destination;
    private String travelDate;
    private int people;
    private double totalPrice;

    public Booking() {
    }

    public Booking(String name, String email, String phone,
                   String destination, String travelDate, int people) {

        this.name = name;
        this.email = email;
        this.phone = phone;
        this.destination = destination;
        this.travelDate = travelDate;
        this.people = people;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getDestination() {
        return destination;
    }

    public void setDestination(String destination) {
        this.destination = destination;
    }

    public String getTravelDate() {
        return travelDate;
    }

    public void setTravelDate(String travelDate) {
        this.travelDate = travelDate;
    }

    public int getPeople() {
        return people;
    }

    public void setPeople(int people) {
        this.people = people;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }
}