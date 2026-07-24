package com.project.servlet;

import java.io.IOException;
import java.util.List;

import com.project.Entities.MenuItem;
import com.project.Entities.User;
import com.project.dao.MenuItemDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CategoryMenu")
public class CategoryMenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private MenuItemDAO menuItemDao = new MenuItemDAO();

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
            response.sendRedirect("delivery.jsp");
            return;
        }

        String category = request.getParameter("category");
        if (category == null || category.trim().isEmpty()) {
            response.sendRedirect("UserHome");
            return;
        }

        List<MenuItem> categoryItems = menuItemDao.getMenuItemsByCategory(category);

        request.setAttribute("category", category);
        request.setAttribute("categoryItems", categoryItems);

        if ("coffee".equalsIgnoreCase(category)) {
            request.getRequestDispatcher("coffee_menu.jsp").forward(request, response);
        } else if ("biryani".equalsIgnoreCase(category)) {
            request.getRequestDispatcher("biryani_menu.jsp").forward(request, response);
        } else if ("pasta".equalsIgnoreCase(category)) {
            request.getRequestDispatcher("pasta_menu.jsp").forward(request, response);
        } else if ("sandwich".equalsIgnoreCase(category)) {
            request.getRequestDispatcher("sandwich_menu.jsp").forward(request, response);
        } else if ("dosa".equalsIgnoreCase(category)) {
            request.getRequestDispatcher("dosa_menu.jsp").forward(request, response);
        } else if ("burger".equalsIgnoreCase(category) || "burgers".equalsIgnoreCase(category)) {
            request.getRequestDispatcher("burger_menu.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("category_menu.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
