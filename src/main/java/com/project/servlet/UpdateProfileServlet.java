package com.project.servlet;

import java.io.IOException;
import java.util.ArrayList;

import com.project.Entities.Address;
import com.project.Entities.User;
import com.project.dao.Userdao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UpdateProfile")
public class UpdateProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private Userdao userDao = new Userdao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("Currentuser") == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("Currentuser");

        String firstname = request.getParameter("firstname");
        String lastname = request.getParameter("lastname");
        String phone = request.getParameter("phone");
        String addressLine = request.getParameter("address");

        currentUser.setFirstname(firstname);
        currentUser.setLastname(lastname);
        currentUser.setPhone(phone);

        // Update Address
        if (addressLine != null && !addressLine.trim().isEmpty()) {
            if (currentUser.getAddresses() != null && !currentUser.getAddresses().isEmpty()) {
                Address address = currentUser.getAddresses().get(0);
                address.setAddressLine(addressLine);
            } else {
                Address newAddress = new Address();
                newAddress.setAddressLine(addressLine);
                newAddress.setUser(currentUser);
                newAddress.setCity("Unknown");
                newAddress.setState("Unknown");
                newAddress.setPincode("000000");
                newAddress.setDefault(true);
                
                if (currentUser.getAddresses() == null) {
                    currentUser.setAddresses(new ArrayList<>());
                }
                currentUser.getAddresses().add(newAddress);
            }
        }

        // Save to Database
        try {
            userDao.updateUser(currentUser);
            // Update session attribute so it reflects in JSP
            session.setAttribute("Currentuser", currentUser);
            response.sendRedirect("profile.jsp?success=Profile Updated");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("profile.jsp?error=Failed to update profile");
        }
    }
}
