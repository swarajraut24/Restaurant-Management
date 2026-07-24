<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Bitesync – Welcome</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #e74c3c;
            --bg-gradient: linear-gradient(135deg, #16171a 0%, #0d0e10 100%);
            --text-main: #f3f4f6;
            --text-muted: #9ca3af;
        }
        * { box-sizing: border-box; margin:0; padding:0; font-family: 'Plus Jakarta Sans', sans-serif; }
        body { background: var(--bg-gradient); color: var(--text-main); min-height: 100vh; display: flex; align-items: center; justify-content: center; flex-direction: column; }
        h1 { font-size: 3rem; margin-bottom: .5rem; background: linear-gradient(90deg, #e74c3c, #f39c12); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        p { color: var(--text-muted); margin-bottom: 2rem; }
        .btn { background: var(--primary); color: #fff; padding: .8rem 1.8rem; border: none; border-radius: 8px; font-size: 1rem; font-weight: 600; cursor: pointer; text-decoration: none; transition: transform .2s, box-shadow .2s; }
        .btn:hover { transform: translateY(-2px); box-shadow: 0 4px 12px rgba(231,76,60,.3); }
    </style>
</head>
<body>
    <h1>Welcome to Bitesync</h1>
    <p>Your one‑stop portal for restaurant browsing and menu ordering.</p>
    <%
        com.project.Entities.User currentUser = (com.project.Entities.User) session.getAttribute("Currentuser");
        if (currentUser != null) {
            String homeLink = "ADMIN".equalsIgnoreCase(currentUser.getRole()) ? "admin_dashboard.jsp" : "UserHome";
    %>
        <p style="margin-bottom: 1rem;">Welcome back, <strong><%= currentUser.getFirstname() %></strong>!</p>
        <div style="display: flex; gap: 1rem; margin-top: 1rem;">
            <a href="<%= homeLink %>" class="btn">Continue to App</a>
            <form action="LogoutServlet" method="POST" style="margin: 0;">
                <button type="submit" class="btn" style="background: transparent; border: 2px solid var(--primary); padding: .7rem 1.7rem;">Logout</button>
            </form>
        </div>
    <%
        } else {
    %>
        <a href="Register.jsp" class="btn">Get Started (Register)</a>
        <p style="margin-top: 1rem; font-size: 0.9rem;">Already registered? <a href="Login.jsp" style="color: var(--primary); text-decoration: none; font-weight: bold;">Login here</a></p>
    <%
        }
    %>
    <c:if test="${not empty param.auto}"><meta http-equiv="refresh" content="2;url=Register.jsp"></c:if>
</body>
</html>
