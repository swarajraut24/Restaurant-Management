package com.project.servlet;

import java.io.IOException;
import java.util.List;

import com.project.Entities.MenuItem;
import com.project.Entities.Restaurant;
import com.project.Entities.User;
import com.project.dao.MenuItemDAO;
import com.project.dao.Restaurantdao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/RestaurantMenu")
public class RestaurantMenuServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private Restaurantdao Restaurantdaoinstance = new Restaurantdao();

    private MenuItemDAO MenuItemdaoinstance = new MenuItemDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("Currentuser") == null) {

            response.sendRedirect("Login.jsp");

            return;
        }

        User Currentuser = (User) session.getAttribute("Currentuser");

        if ("ADMIN".equalsIgnoreCase(Currentuser.getRole())) {

            response.sendRedirect("admin_dashboard.jsp");

            return;
        }

        if ("DELIVERY_BOY".equalsIgnoreCase(Currentuser.getRole())) {

            response.sendRedirect("delivery_dashboard.jsp");

            return;
        }

        String Restaurantidparameter = request.getParameter("id");

        if (Restaurantidparameter == null || Restaurantidparameter.trim().isEmpty()) {

            response.sendRedirect("UserHome");

            return;
        }

        try {

            int Restaurantid = Integer.parseInt(Restaurantidparameter);

            Restaurant restaurant = Restaurantdaoinstance.getRestaurantById(Restaurantid);

            if (restaurant == null) {

                response.sendRedirect("UserHome");

                return;
            }

            List<MenuItem> Menuitems = MenuItemdaoinstance.getMenubyrestaurant(Restaurantid);
            System.out.println("DEBUG: For Restaurant " + Restaurantid + " found items: " + (Menuitems != null ? Menuitems.size() : "null"));
            request.setAttribute("restaurant", restaurant);

            request.setAttribute("Menuitems", Menuitems);

            request.getRequestDispatcher("restaurant_menu.jsp").forward(request, response);

        } catch (NumberFormatException E) {

            response.sendRedirect("UserHome");

        } catch (Exception E) {

            E.printStackTrace();

            response.sendRedirect("UserHome");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}