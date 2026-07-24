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

@WebServlet("/OrderHistory")
public class OrderHistoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("Currentuser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("Currentuser");
        Orderdao orderDao = new Orderdao();
        
        List<CustomerOrder> ordersList = orderDao.getOrdersByCustomer(currentUser);
        request.setAttribute("ordersList", ordersList);
        
        request.getRequestDispatcher("orders.jsp").forward(request, response);
    }
}
