<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.project.Entities.User" %>
<%
    User currentUser = (User) session.getAttribute("Currentuser");
    if (currentUser == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Address - Bitesync</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #e74c3c;
            --bg-color: #f8fafc;
            --card-bg: #ffffff;
            --text-main: #1e293b;
            --text-muted: #64748b;
        }
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Plus Jakarta Sans', sans-serif; }
        body { background: var(--bg-color); color: var(--text-main); min-height: 100vh; display: flex; align-items: center; justify-content: center; }
        .card { background: var(--card-bg); width: 100%; max-width: 500px; padding: 40px; border-radius: 20px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); }
        .title { font-size: 24px; font-weight: 700; margin-bottom: 8px; text-align: center; }
        .subtitle { color: var(--text-muted); text-align: center; margin-bottom: 30px; font-size: 14px; }
        .form-group { margin-bottom: 20px; }
        .form-label { display: block; font-size: 13px; font-weight: 600; color: var(--text-main); margin-bottom: 8px; }
        .form-control { width: 100%; padding: 12px 16px; border: 1px solid #e2e8f0; border-radius: 12px; font-size: 15px; outline: none; transition: border 0.3s; }
        .form-control:focus { border-color: var(--primary); }
        .submit-btn { width: 100%; padding: 16px; background: var(--primary); color: white; border: none; border-radius: 12px; font-size: 16px; font-weight: 700; cursor: pointer; transition: background 0.3s; margin-top: 10px; }
        .submit-btn:hover { background: #c0392b; }
    </style>
</head>
<body>
    <div class="card">
        <h2 class="title">Delivery Address</h2>
        <p class="subtitle">Please enter your address to continue</p>
        
        <form action="AddressServlet" method="POST">
            <input type="hidden" name="redirect" value="<%= request.getParameter("redirect") != null ? request.getParameter("redirect") : "UserHome" %>">
            
            <div class="form-group">
                <label class="form-label">Flat / House Number</label>
                <input type="text" name="flatNo" class="form-control" required placeholder="e.g. Flat 402">
            </div>
            
            <div class="form-group">
                <label class="form-label">Building Name</label>
                <input type="text" name="buildingName" class="form-control" required placeholder="e.g. Sunshine Apartments">
            </div>
            
            <div class="form-group">
                <label class="form-label">Address Line (Street/Area)</label>
                <input type="text" name="addressLine" class="form-control" required placeholder="e.g. Main Street, Sector 12">
            </div>
            
            <div class="form-group">
                <label class="form-label">Pincode</label>
                <input type="text" name="pincode" class="form-control" required placeholder="e.g. 400001" pattern="\d{6}" title="6 digit pincode">
            </div>
            
            <button type="submit" class="submit-btn">Save Address</button>
        </form>
    </div>
</body>
</html>
