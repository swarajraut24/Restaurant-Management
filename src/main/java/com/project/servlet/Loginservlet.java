 package com.project.servlet;

import java.io.IOException;
import java.util.Date;

import org.mindrot.jbcrypt.BCrypt;

import com.project.Entities.User;
import com.project.dao.Userdao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Loginservlet")
public class Loginservlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private Userdao Userdaoinstance = new Userdao();

    @Override
    protected void doPost(HttpServletRequest Request, HttpServletResponse Response)
            throws ServletException, IOException {

        String Loginidentifier = Request.getParameter("login");
        String Plainpassword = Request.getParameter("password");

        if (Loginidentifier != null) {
            Loginidentifier = Loginidentifier.trim();
        }

        if (Plainpassword != null) {
            Plainpassword = Plainpassword.trim();
        }

        if (Loginidentifier == null || Loginidentifier.isEmpty()
                || Plainpassword == null || Plainpassword.isEmpty()) {

            Response.sendRedirect("Login.jsp?error=empty_fields");
            return;
        }

        try {

            User Existinguser = Userdaoinstance.LogincheckByUsernameOrEmail(Loginidentifier);

            if (Existinguser != null &&
                    BCrypt.checkpw(Plainpassword, Existinguser.getPasswordHash())) {

                Existinguser.setLastLogin(new Date());

                Userdaoinstance.updateUser(Existinguser);

                HttpSession Sessionsession = Request.getSession();

                Sessionsession.setAttribute("Currentuser", Existinguser);

                Sessionsession.setMaxInactiveInterval(30 * 60);

                if ("ADMIN".equalsIgnoreCase(Existinguser.getRole())) {

                    Response.sendRedirect("admin_dashboard.jsp");

                } else if ("DELIVERY_BOY".equalsIgnoreCase(Existinguser.getRole())) {

                    Response.sendRedirect("delivery_dashboard.jsp");

                } else {

                    Response.sendRedirect("UserHome");
                }

            } else {

                Response.sendRedirect("Login.jsp?error=invalid_credentials");
            }

        } catch (Exception E) {

            E.printStackTrace();

            Response.sendRedirect("Login.jsp?error=authentication_fault");
        }
    }
}