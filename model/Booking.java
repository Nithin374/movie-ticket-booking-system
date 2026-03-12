package com.cinema.model;

import org.bson.Document;
import org.bson.types.ObjectId;
import java.util.Date;
import java.util.List;

public class Booking {
    private ObjectId id;
    private String bookingId;
    private String movieTitle;
    private String customerName;
    private String customerEmail;
    private Date showDate;
    private String showTime;
    private List<String> seats;
    private int numberOfSeats;
    private double totalPrice;
    private String status; // "CONFIRMED", "CANCELLED"
    private String paymentMethod;
    private Date bookingDate;
    private String location;
    private String city;
    private String theaterName;

    public Booking() {
        this.bookingDate = new Date();
        this.status = "CONFIRMED";
    }

    public Document toDocument() {
        Document doc = new Document();
        if (id != null) {
            doc.append("_id", id);
        }
        doc.append("bookingId", bookingId)
                .append("movieTitle", movieTitle)
                .append("customerName", customerName)
                .append("customerEmail", customerEmail)
                .append("showDate", showDate)
                .append("showTime", showTime)
                .append("seats", seats)
                .append("numberOfSeats", numberOfSeats)
                .append("totalPrice", totalPrice)
                .append("status", status)
                .append("paymentMethod", paymentMethod)
                .append("bookingDate", bookingDate)
                .append("location", location)
                .append("city", city)
                .append("theaterName", theaterName);
        return doc;
    }

    public static Booking fromDocument(Document doc) {
        Booking booking = new Booking();
        booking.setId(doc.getObjectId("_id"));
        booking.setBookingId(doc.getString("bookingId"));
        booking.setMovieTitle(doc.getString("movieTitle"));
        booking.setCustomerName(doc.getString("customerName"));
        booking.setCustomerEmail(doc.getString("customerEmail"));
        booking.setShowDate(doc.getDate("showDate"));
        booking.setShowTime(doc.getString("showTime"));
        booking.setSeats((List<String>) doc.get("seats"));
        booking.setNumberOfSeats(doc.getInteger("numberOfSeats"));
        booking.setTotalPrice(doc.getDouble("totalPrice"));
        booking.setStatus(doc.getString("status"));
        booking.setPaymentMethod(doc.getString("paymentMethod"));
        booking.setBookingDate(doc.getDate("bookingDate"));
        booking.setLocation(doc.getString("location"));
        booking.setCity(doc.getString("city"));
        booking.setTheaterName(doc.getString("theaterName"));
        return booking;
    }

    // Getters and Setters
    public ObjectId getId() {
        return id;
    }

    public void setId(ObjectId id) {
        this.id = id;
    }

    public String getBookingId() {
        return bookingId;
    }

    public void setBookingId(String bookingId) {
        this.bookingId = bookingId;
    }

    public String getMovieTitle() {
        return movieTitle;
    }

    public void setMovieTitle(String movieTitle) {
        this.movieTitle = movieTitle;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getCustomerEmail() {
        return customerEmail;
    }

    public void setCustomerEmail(String customerEmail) {
        this.customerEmail = customerEmail;
    }

    public Date getShowDate() {
        return showDate;
    }

    public void setShowDate(Date showDate) {
        this.showDate = showDate;
    }

    public String getShowTime() {
        return showTime;
    }

    public void setShowTime(String showTime) {
        this.showTime = showTime;
    }

    public List<String> getSeats() {
        return seats;
    }

    public void setSeats(List<String> seats) {
        this.seats = seats;
    }

    public int getNumberOfSeats() {
        return numberOfSeats;
    }

    public void setNumberOfSeats(int numberOfSeats) {
        this.numberOfSeats = numberOfSeats;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public Date getBookingDate() {
        return bookingDate;
    }

    public void setBookingDate(Date bookingDate) {
        this.bookingDate = bookingDate;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getTheaterName() {
        return theaterName;
    }

    public void setTheaterName(String theaterName) {
        this.theaterName = theaterName;
    }
}
