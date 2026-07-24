package com.project.servlet;

import java.io.IOException;
import java.util.Random;
import org.mindrot.jbcrypt.BCrypt;
import com.project.Entities.User;
import com.project.util.Otpprovider;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Registerservlet")
public class Registerservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Random RANDOM = new Random();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String plainPassword = request.getParameter("password");
        String email = request.getParameter("email");
        String firstname = request.getParameter("firstname");
        String lastname = request.getParameter("lastname");
        String phoneno = request.getParameter("phoneno");
        String role = request.getParameter("role"); 
        String otpChannel = request.getParameter("otpchannel"); 

        if (username == null || plainPassword == null || username.trim().isEmpty() || email == null) {
            response.sendRedirect("Register.jsp?error=invalid_inputs");
            return;
        }

        try {
            User pendingUser = new User();
            pendingUser.setUsername(username);
            pendingUser.setEmailId(email);
            pendingUser.setRole(role);
            pendingUser.setFirstname(firstname);
            pendingUser.setLastname(lastname);
            pendingUser.setPhone(phoneno);
            pendingUser.setActive(true);
            
            String securedPassword = BCrypt.hashpw(plainPassword, BCrypt.gensalt());
            pendingUser.setPasswordHash(securedPassword);

            int generatedOtp = 100000 + RANDOM.nextInt(900000);
            String otpString = String.valueOf(generatedOtp);

            HttpSession session = request.getSession();
            session.setAttribute("Pendinguser", pendingUser);
            session.setAttribute("Generatedotp", otpString);
             
            if ("PHONE".equalsIgnoreCase(otpChannel)) {
                Otpprovider.Sendsmsotp(phoneno, otpString);
            } else {
                Otpprovider.Sendemailotp(email, otpString);
            }

            // FIXED: Capitalized redirection string target matching your file name
            response.sendRedirect("Otpverify.jsp?channel=" + otpChannel);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Register.jsp?error=processing_fault");
        }
    }
}