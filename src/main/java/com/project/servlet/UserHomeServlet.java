package com.project.servlet;

import java.io.IOException;
import java.util.List;

import com.project.Entities.Restaurant;
import com.project.Entities.User;
import com.project.dao.Restaurantdao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UserHome")
public class UserHomeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private Restaurantdao restaurantDao = new Restaurantdao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("Currentuser") == null) {

            response.sendRedirect("Login.jsp");

            return;
        }

        User currentUser = (User) session.getAttribute("Currentuser");

        if ("ADMIN".equalsIgnoreCase(currentUser.getRole())) {

            response.sendRedirect("admin_dashboard.jsp");

            return;
        }

        if ("DELIVERY_BOY".equalsIgnoreCase(currentUser.getRole())) {

            response.sendRedirect("delivery_dashboard.jsp");

            return;
        }

        String search = request.getParameter("search");

        if (search != null) {
            search = search.trim();
        }

        List<Restaurant> restaurants;

        if (search != null && !search.isEmpty()) {

            restaurants = restaurantDao.searchRestaurant(search);

        } else {

            restaurants = restaurantDao.getAllActiveRestaurants();
        }

        request.setAttribute("restaurants", restaurants);

        request.setAttribute("searchQuery", search);

        request.getRequestDispatcher("user_home.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}