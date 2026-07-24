package com.project.servlet;

import java.io.IOException;

import com.project.Entities.User;
import com.project.dao.Userdao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/VerifyOtpServlet")
public class VerifyOtpServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private Userdao Userdaoinstance = new Userdao();

    @Override
    protected void doPost(HttpServletRequest Request, HttpServletResponse Response)
            throws ServletException, IOException {

        String Clientotp = Request.getParameter("userenteredotp");

        HttpSession Sessionsession = Request.getSession();

        String Systemotp = (String) Sessionsession.getAttribute("Generatedotp");

        User Pendinguser = (User) Sessionsession.getAttribute("Pendinguser");

        if (Systemotp == null || Pendinguser == null || Clientotp == null || Clientotp.trim().isEmpty()) {
            Response.sendRedirect("Register.jsp?error=session_timeout");
            return;
        }

        if (Systemotp.trim().equals(Clientotp.trim())) {

            boolean Issaved = Userdaoinstance.Registeruser(Pendinguser);

            if (Issaved) {

                Sessionsession.removeAttribute("Generatedotp");
                Sessionsession.removeAttribute("Pendinguser");
                Sessionsession.invalidate();

                Request.getSession(true);

                Response.sendRedirect("Login.jsp?status=mfa_verified");

            } else {
                Response.sendRedirect("Otpverify.jsp?error=database_error");
            }

        } else {
            Response.sendRedirect("Otpverify.jsp?error=wrong_otp");
        }
    }
}