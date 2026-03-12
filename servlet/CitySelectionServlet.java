package com.cinema.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/select-city")
public class CitySelectionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        if (session.getAttribute("username") == null) {
            System.out.println("No username in session, redirecting to login");
            response.sendRedirect("login.jsp");
            return;
        }

        String city = request.getParameter("city");
        System.out.println("City parameter received: " + city);

        if (city != null && !city.trim().isEmpty()) {
            session.setAttribute("userCity", city);
            System.out.println("User '" + session.getAttribute("username") + "' selected city: " + city);
            System.out.println("Redirecting to home.jsp");
            response.sendRedirect("home.jsp");
        } else {
            System.out.println("City parameter is null or empty, redirecting to city-selection");
            response.sendRedirect("city-selection.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("city-selection.jsp");
    }
}
