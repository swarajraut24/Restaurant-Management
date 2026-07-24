package com.project.servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.project.Entities.CustomerOrder;
import com.project.Entities.User;
import com.project.dao.Orderdao;
import com.project.dao.Restaurantdao;
import com.project.dao.Userdao;
import com.project.dao.MenuItemDAO;

@WebServlet("/AdminDashboard")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("Currentuser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("Currentuser");
        
        // Ensure user is ADMIN
        if (!"ADMIN".equals(currentUser.getRole())) {
            response.sendRedirect("dashboard.jsp");
            return;
        }
        
        Orderdao orderDao = new Orderdao();
        Restaurantdao restaurantDao = new Restaurantdao();
        Userdao userDao = new Userdao();
        MenuItemDAO menuItemDao = new MenuItemDAO();
        
        Long totalOrders = orderDao.getOrderCount();
        Long totalRestaurants = restaurantDao.getRestaurantCount();
        Long totalUsers = userDao.getUserCount();
        Long totalMenuItems = menuItemDao.getMenuItemCount();
        
        List<CustomerOrder> recentOrders = orderDao.getAllOrders();
        
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("totalRestaurants", totalRestaurants);
        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalMenuItems", totalMenuItems);
        request.setAttribute("recentOrders", recentOrders != null && recentOrders.size() > 10 ? recentOrders.subList(0, 10) : recentOrders);
        
        request.getRequestDispatcher("admin_dashboard.jsp").forward(request, response);
    }
}
