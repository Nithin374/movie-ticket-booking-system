package com.cinema.dao;

import com.cinema.model.Booking;
import com.cinema.util.MongoDBConnection;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;
import org.bson.types.ObjectId;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.UUID;

public class BookingDAO {
    private MongoCollection<Document> collection;

    public BookingDAO() {
        MongoDatabase database = MongoDBConnection.getDatabase();
        collection = database.getCollection("bookings");
    }

    public String createBooking(Booking booking) {
        try {
            String bookingId = generateBookingId();
            booking.setBookingId(bookingId);
            collection.insertOne(booking.toDocument());
            return bookingId;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    private String generateBookingId() {
        return UUID.randomUUID().toString().substring(0, 8);
    }

    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        try {
            for (Document doc : collection.find()) {
                bookings.add(Booking.fromDocument(doc));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return bookings;
    }

    public List<Booking> getRecentBookings(int limit) {
        List<Booking> bookings = new ArrayList<>();
        try {
            for (Document doc : collection.find().sort(new Document("bookingDate", -1)).limit(limit)) {
                bookings.add(Booking.fromDocument(doc));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return bookings;
    }

    public Booking getBookingById(String bookingId) {
        try {
            Document doc = collection.find(new Document("bookingId", bookingId)).first();
            return doc != null ? Booking.fromDocument(doc) : null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public long getTotalBookings() {
        return collection.countDocuments();
    }

    public double getTotalRevenue() {
        double total = 0;
        try {
            for (Document doc : collection.find()) {
                total += doc.getDouble("totalPrice");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return total;
    }

    public long getTotalSeatsBooked() {
        long total = 0;
        try {
            for (Document doc : collection.find()) {
                total += doc.getInteger("numberOfSeats");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return total;
    }

    public List<String> getBookedSeats(String movieTitle, String showDate, String showTime, String city,
            String theaterName) {
        List<String> bookedSeats = new ArrayList<>();
        try {
            // Parse the showDate string to Date object for comparison
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date date = sdf.parse(showDate);

            System.out.println("=== FETCHING BOOKED SEATS ===");
            System.out.println("Movie Title: " + movieTitle);
            System.out.println("City: " + city);
            System.out.println("Theater: " + theaterName);
            System.out.println("Show Date (string): " + showDate);
            System.out.println("Show Date (parsed): " + date);
            System.out.println("Show Time: " + showTime);

            Document query = new Document("movieTitle", movieTitle)
                    .append("showDate", date)
                    .append("showTime", showTime)
                    .append("status", "CONFIRMED");

            // Add city and theater filters if available
            if (city != null && !city.isEmpty()) {
                query.append("city", city);
            }
            if (theaterName != null && !theaterName.isEmpty()) {
                query.append("theaterName", theaterName);
            }

            System.out.println("Query: " + query.toJson());

            int bookingCount = 0;
            for (Document doc : collection.find(query)) {
                bookingCount++;
                List<String> seats = (List<String>) doc.get("seats");
                if (seats != null) {
                    bookedSeats.addAll(seats);
                    System.out.println("Found booking with seats: " + seats);
                }
            }

            System.out.println("Total bookings found: " + bookingCount);
            System.out.println("Total booked seats: " + bookedSeats.size());
            System.out.println("Booked seats list: " + bookedSeats);
            System.out.println("=========================");
        } catch (Exception e) {
            System.err.println("Error fetching booked seats: " + e.getMessage());
            e.printStackTrace();
        }
        return bookedSeats;
    }
}
