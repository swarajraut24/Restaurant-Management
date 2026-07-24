package com.project.servlet;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.HashMap;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.project.Entities.Restaurant;
import com.project.Entities.RestaurantTable;
import com.project.dao.Restaurantdao;
import com.project.dao.Tabledao;

@WebServlet("/TableBooking")
public class TableBookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("Currentuser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Restaurantdao restaurantDao = new Restaurantdao();
        Tabledao tableDao = new Tabledao();
        
        List<Restaurant> activeRestaurants = restaurantDao.getAllActiveRestaurants();
        Map<Integer, List<RestaurantTable>> restaurantTablesMap = new HashMap<>();
        
        if (activeRestaurants != null) {
            for (Restaurant r : activeRestaurants) {
                List<RestaurantTable> freeTables = tableDao.getFreeTablesByRestaurant(r.getRestaurantId());
                restaurantTablesMap.put(r.getRestaurantId(), freeTables);
            }
        }
        
        request.setAttribute("restaurantsList", activeRestaurants);
        request.setAttribute("restaurantTablesMap", restaurantTablesMap);
        
        request.getRequestDispatcher("table_booking.jsp").forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("Currentuser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            int tableId = Integer.parseInt(request.getParameter("tableId"));
            // For now, we will simply book the table by marking it occupied
            Tabledao tableDao = new Tabledao();
            java.util.Calendar cal = java.util.Calendar.getInstance();
            cal.add(java.util.Calendar.HOUR, 2);
            boolean success = tableDao.bookTable(tableId, cal.getTime());
            
            if (success) {
                session.setAttribute("message", "Table booked successfully!");
            } else {
                session.setAttribute("message", "Failed to book table. It might be already occupied.");
            }
        } catch (Exception e) {
            session.setAttribute("message", "Invalid table selection.");
        }
        
        response.sendRedirect("TableBooking");
    }
}
