package com.project.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
 

@WebServlet("/Logoutservlet")
public class Logoutservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

     
    @Override
    protected void doGet(HttpServletRequest Request, HttpServletResponse Response) 
            throws ServletException, IOException {
        doPost(Request, Response);
    }

   
    @Override
    protected void doPost(HttpServletRequest Request, HttpServletResponse Response) 
            throws ServletException, IOException {
        
        HttpSession Currentsession = Request.getSession(false);
        
        if (Currentsession != null) {
            System.out.println("[Session lifecycle] Button triggered logout execution. Invalidating user context.");
            Currentsession.invalidate();
        }
        
        Response.sendRedirect("Login.jsp?status=logged_out");
    }
}