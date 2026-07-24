package com.project.servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.project.Entities.Address;
import com.project.Entities.User;
import com.project.dao.AddressDao;

@WebServlet("/AddressServlet")
public class AddressServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private AddressDao addressDao = new AddressDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("Currentuser");
        
        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        String flatNo = request.getParameter("flatNo");
        String buildingName = request.getParameter("buildingName");
        String addressLine = request.getParameter("addressLine");
        String pincode = request.getParameter("pincode");
        String redirect = request.getParameter("redirect");

        Address address = new Address();
        address.setFlatNo(flatNo);
        address.setBuildingName(buildingName);
        address.setAddressLine(addressLine);
        address.setPincode(pincode);
        address.setUser(user);

        addressDao.saveAddress(address);

        if (redirect != null && !redirect.trim().isEmpty()) {
            response.sendRedirect(redirect);
        } else {
            response.sendRedirect("UserHome");
        }
    }
}
