<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.project.Entities.User" %>
<%
    User pendingUser = (User) session.getAttribute("Pendinguser");
    String generatedOtp = (String) session.getAttribute("Generatedotp");
    String channel = request.getParameter("channel");

    if (pendingUser == null || generatedOtp == null) {
        response.sendRedirect("Register.jsp?error=session_timeout");
        return;
    }

    String errorMessage = null;
    String successMessage = null;

   
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bitesync | Verify Account</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary:      #e74c3c;
            --bg:           linear-gradient(135deg, #16171a 0%, #0d0e10 100%);
            --card-bg:      rgba(26, 28, 33, 0.75);
            --card-border:  rgba(255,255,255,0.08);
            --text:         #f3f4f6;
            --muted:        #9ca3af;
        }
        * { box-sizing: border-box; margin:0; padding:0; font-family:'Plus Jakarta Sans',sans-serif; }
        body { background: var(--bg); color: var(--text); min-height: 100vh; display: flex; justify-content: center; align-items: center; padding: 20px; }
        .card { width:100%; max-width:440px; background:var(--card-bg); border:1px solid var(--card-border); border-radius:20px; padding:44px 40px; text-align:center; backdrop-filter:blur(16px); }
        h2 { font-size:24px; font-weight:800; margin-bottom:12px; }
        p { color:var(--muted); font-size:14px; line-height:1.6; margin-bottom:24px; }
        .highlight { color:#fff; font-weight:600; }
        .alert { padding:12px; border-radius:10px; font-size:13px; font-weight:500; margin-bottom:20px; text-align:left; }
        .alert-err { background:rgba(231,76,60,0.15); border:1px solid rgba(231,76,60,0.3); color:#f87171; }
        .alert-suc { background:rgba(46,20413,0.15); border:1px solid rgba(46,20413,0.3); color:#2ecc71; }
        input[type="text"] {
            width:100%; padding:14px; background:rgba(17, 19, 23, 0.6); border:1px solid rgba(255,255,255,0.1);
            border-radius:10px; color:#fff; font-size:22px; letter-spacing:6px; text-align:center; outline:none; margin-bottom:20px;
        }
        input[type="text"]:focus { border-color:var(--primary); }
        .btn { width:100%; padding:14px; background:linear-gradient(90deg,#e74c3c 0%,#f39c12 100%); border:none; border-radius:10px; color:#fff; font-size:15px; font-weight:700; cursor:pointer; }
    </style>
</head>
<body>
    <div class="card">
        <h2>Enter Security Code</h2>
        <p>We sent a 6-digit verification code to <span class="highlight"><%= pendingUser.getEmailId() %></span>.</p>

        <% if (errorMessage != null) { %> <div class="alert alert-err"><%= errorMessage %></div> <% } %>
        <% if (successMessage != null) { %> <div class="alert alert-suc"><%= successMessage %></div> <% } %>

        <% if (successMessage == null) { %>
            <form action="VerifyOtpServlet" method="POST">
                <input type="text" name="userenteredotp" maxlength="6" placeholder="000000" required autocomplete="off">
                <button type="submit" class="btn">Verify & Complete</button>
            </form>
        <% } %>
    </div>
</body>
</html>