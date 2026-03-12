package com.cinema.servlet;

import com.cinema.dao.BookingDAO;
import com.cinema.dao.MovieDAO;
import com.cinema.model.Booking;
import com.cinema.model.Movie;
import com.google.gson.Gson;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Date;
import java.util.List;

@WebServlet("/booking")
public class BookingServlet extends HttpServlet {
    private BookingDAO bookingDAO;
    private MovieDAO movieDAO;
    private Gson gson;

    @Override
    public void init() {
        bookingDAO = new BookingDAO();
        movieDAO = new MovieDAO();
        gson = new Gson();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("getBookedSeats".equals(action)) {
            String movieId = request.getParameter("movieId");
            String movieTitle = request.getParameter("movieTitle");
            String showDate = request.getParameter("showDate");
            String showTime = request.getParameter("showTime");

            // Get movie details to get city and theater
            Movie movie = (movieId != null && !movieId.isEmpty())
                    ? movieDAO.getMovieById(movieId)
                    : null;

            String city = (movie != null) ? movie.getCity() : null;
            String theaterName = (movie != null) ? movie.getTheaterName() : null;

            List<String> bookedSeats = bookingDAO.getBookedSeats(movieTitle, showDate, showTime, city, theaterName);

            response.setContentType("application/json");
            response.getWriter().write(gson.toJson(bookedSeats));
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String movieId = request.getParameter("movieId");
        String movieTitle = request.getParameter("movieTitle");
        String showDateStr = request.getParameter("showDate");
        String showTime = request.getParameter("showTime");
        String seatsStr = request.getParameter("seats");
        int numberOfSeats = Integer.parseInt(request.getParameter("numberOfSeats"));
        double totalPrice = Double.parseDouble(request.getParameter("totalPrice"));
        String paymentMethod = request.getParameter("paymentMethod");

        // Get the specific movie by ID to ensure correct theater/location
        Movie movie = (movieId != null && !movieId.isEmpty())
                ? movieDAO.getMovieById(movieId)
                : movieDAO.getMovieByTitle(movieTitle);

        if (movie == null) {
            response.sendRedirect("home.jsp");
            return;
        }

        Booking booking = new Booking();
        booking.setMovieTitle(movieTitle);
        booking.setCustomerName((String) session.getAttribute("username"));
        booking.setCustomerEmail((String) session.getAttribute("username") + "@cinema.com");

        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date showDate = sdf.parse(showDateStr);
            booking.setShowDate(showDate);
        } catch (ParseException e) {
            e.printStackTrace();
        }

        booking.setShowTime(showTime);
        booking.setSeats(Arrays.asList(seatsStr.split(",")));
        booking.setNumberOfSeats(numberOfSeats);
        booking.setTotalPrice(totalPrice);
        booking.setPaymentMethod(paymentMethod);

        // Set location from movie - theater name and address
        String theaterName = (movie.getTheaterName() != null && !movie.getTheaterName().isEmpty())
                ? movie.getTheaterName()
                : "Cinema Complex";
        String location = (movie.getLocation() != null && !movie.getLocation().isEmpty())
                ? theaterName + ", " + movie.getLocation()
                : theaterName;
        booking.setLocation(location);
        booking.setCity(movie.getCity());
        booking.setTheaterName(movie.getTheaterName());

        String bookingId = bookingDAO.createBooking(booking);

        if (bookingId != null) {
            session.setAttribute("lastBooking", booking);
            response.sendRedirect("ticket.jsp?bookingId=" + bookingId);
        } else {
            response.sendRedirect("home.jsp");
        }
    }
}
