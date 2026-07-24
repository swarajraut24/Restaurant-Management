package com.project.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * Servlet handling admin price management.
 * Stores price items in-memory for demonstration.
 */
@WebServlet(name = "AdminPriceServlet", urlPatterns = {"/admin_prices"})
public class AdminPriceServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // In-memory store for price items (thread‑safe for this simple use case)
    private static final List<PriceItem> priceList = new ArrayList<>();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Expose the current price list to the JSP
        request.setAttribute("prices", priceList);
        request.getRequestDispatcher("/admin_prices.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve form parameters
        String dish = request.getParameter("dish");
        String priceStr = request.getParameter("price");
        if (dish != null && priceStr != null && !dish.isBlank() && !priceStr.isBlank()) {
            try {
                double price = Double.parseDouble(priceStr);
                synchronized (priceList) {
                    // Update if dish already exists, otherwise add new
                    boolean updated = false;
                    for (PriceItem item : priceList) {
                        if (item.getDish().equalsIgnoreCase(dish)) {
                            item.setPrice(price);
                            updated = true;
                            break;
                        }
                    }
                    if (!updated) {
                        priceList.add(new PriceItem(dish, price));
                    }
                }
            } catch (NumberFormatException e) {
                // Invalid price; ignore or set an error attribute (omitted for brevity)
            }
        }
        // Refresh view
        doGet(request, response);
    }
}
