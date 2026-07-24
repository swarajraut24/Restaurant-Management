<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.project.Entities.User" %>
<%@ page import="com.project.Entities.CustomerOrder" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
    User currentUser = (User) session.getAttribute("Currentuser");
    if (currentUser == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
    List<CustomerOrder> deliveryOrders = (List<CustomerOrder>) request.getAttribute("deliveryOrders");
    SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, hh:mm a");
    String message = (String) session.getAttribute("message");
    if(message != null) {
        session.removeAttribute("message");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bitesync - Delivery Tracking</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #e74c3c;
            --bg-gradient: linear-gradient(135deg, #16171a 0%, #0d0e10 100%);
            --card-bg: rgba(26, 28, 33, 0.7);
            --card-border: rgba(255, 255, 255, 0.08);
            --text-main: #f3f4f6;
            --text-muted: #9ca3af;
            --sidebar-bg: rgba(20, 22, 26, 0.95);
        }
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Plus Jakarta Sans', sans-serif; }
        body { background: var(--bg-gradient); color: var(--text-main); min-height: 100vh; display: flex; overflow: hidden; }
        
        .sidebar { width: 260px; background: var(--sidebar-bg); border-right: 1px solid var(--card-border); display: flex; flex-direction: column; padding: 30px 20px; z-index: 10; }
        .logo-title { color: var(--primary); font-size: 26px; font-weight: 800; letter-spacing: -1px; background: linear-gradient(135deg, #e74c3c 0%, #f39c12 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; margin-bottom: 40px; padding-left: 10px; }
        .nav-list { list-style: none; display: flex; flex-direction: column; gap: 10px; flex-grow: 1; }
        .nav-item a { display: flex; align-items: center; gap: 12px; color: var(--text-muted); text-decoration: none; padding: 12px 16px; border-radius: 12px; font-weight: 500; transition: all 0.3s ease; }
        .nav-item.active a, .nav-item a:hover { color: var(--text-main); background: rgba(255, 255, 255, 0.05); }
        .nav-item.active a { border-left: 3px solid var(--primary); background: rgba(231, 76, 60, 0.08); color: var(--primary); }
        .nav-item svg { width: 20px; height: 20px; stroke-width: 2; }
        .logout-btn { width: 100%; display: flex; align-items: center; justify-content: center; gap: 10px; background: rgba(239, 68, 68, 0.1); border: 1px solid rgba(239, 68, 68, 0.2); color: #ef4444; padding: 14px; border-radius: 12px; font-weight: 700; cursor: pointer; transition: all 0.3s; margin-top: auto; }
        
        .main-content { flex-grow: 1; padding: 40px; overflow-y: auto; }
        .header { margin-bottom: 40px; }
        .welcome-title { font-size: 28px; font-weight: 800; }
        .welcome-title span { color: var(--primary); }
        
        .message-alert { padding: 16px; background: rgba(46, 204, 113, 0.1); color: #2ecc71; border: 1px solid rgba(46, 204, 113, 0.2); border-radius: 12px; margin-bottom: 24px; font-weight: 600; }
        
        .grid-layout { display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 24px; }
        .delivery-card { background: var(--card-bg); border: 1px solid var(--card-border); border-radius: 20px; padding: 24px; backdrop-filter: blur(20px); display: flex; flex-direction: column; gap: 16px; }
        
        .card-header { display: flex; justify-content: space-between; align-items: flex-start; }
        .restaurant-name { font-size: 18px; font-weight: 700; color: #fff; margin-bottom: 4px; }
        .order-meta { font-size: 13px; color: var(--text-muted); }
        .price { font-size: 18px; font-weight: 800; color: #f39c12; }
        
        /* Status Tracker visually */
        .status-tracker { display: flex; justify-content: space-between; align-items: center; margin: 20px 0; position: relative; }
        .status-tracker::before { content: ''; position: absolute; top: 12px; left: 10%; right: 10%; height: 2px; background: var(--card-border); z-index: 0; }
        
        .step { display: flex; flex-direction: column; align-items: center; gap: 8px; z-index: 1; width: 25%; }
        .dot { width: 24px; height: 24px; border-radius: 50%; background: #1a1c21; border: 2px solid var(--card-border); display: flex; align-items: center; justify-content: center; }
        .step-label { font-size: 11px; font-weight: 600; color: var(--text-muted); text-transform: uppercase; text-align: center; }
        
        .step.active .dot { background: var(--primary); border-color: var(--primary); box-shadow: 0 0 10px rgba(231,76,60,0.5); }
        .step.active .step-label { color: #fff; }
        .step.completed .dot { background: #2ecc71; border-color: #2ecc71; }
        
        .cancel-btn { background: rgba(231, 76, 60, 0.1); color: #e74c3c; border: 1px solid rgba(231, 76, 60, 0.3); padding: 10px; border-radius: 10px; font-weight: 600; cursor: pointer; transition: all 0.3s; width: 100%; text-align: center; margin-top: auto; }
        .cancel-btn:hover { background: #e74c3c; color: white; }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="logo-section"><h1 class="logo-title">Bitesync</h1></div>
        <ul class="nav-list">
            <li class="nav-item"><a href="dashboard.jsp"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4 6a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2H6a2 2 0 01-2-2V6zM14 6a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2h-2a2 2 0 01-2-2V6zM4 16a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2H6a2 2 0 01-2-2v-4zM14 16a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2h-2a2 2 0 01-2-2v-4z"/></svg>Dashboard</a></li>
            <li class="nav-item"><a href="OrderHistory"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z"/></svg>Orders</a></li>
            <li class="nav-item active"><a href="DeliveryServlet"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"/></svg>Delivery</a></li>
            <li class="nav-item"><a href="TableBooking"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M3 7h18M3 12h18M3 17h18"/></svg>Table Booking</a></li>
            <% if (currentUser != null && "ADMIN".equalsIgnoreCase(currentUser.getRole())) { %>
            <li class="nav-item"><a href="AdminDashboard"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4v16m8-8H4"/></svg>Admin Dashboard</a></li>
            <% } %>
        </ul>
        <form action="Logoutservlet" method="POST" style="margin-top:auto;"><button type="submit" class="logout-btn">Sign Out</button></form>
    </div>
    
    <div class="main-content">
        <div class="header">
            <h2 class="welcome-title">Track <span>Delivery</span></h2>
        </div>
        
        <% if (message != null) { %>
            <div class="message-alert"><%= message %></div>
        <% } %>

        <div class="grid-layout">
            <% 
            if (deliveryOrders != null && !deliveryOrders.isEmpty()) {
                for (CustomerOrder order : deliveryOrders) { 
                    String status = order.getStatus() != null ? order.getStatus() : "PLACED";
            %>
            <div class="delivery-card">
                <div class="card-header">
                    <div>
                        <h3 class="restaurant-name"><%= order.getRestaurant().getName() %></h3>
                        <p class="order-meta">Order #<%= order.getOrderId() %> • <%= sdf.format(order.getOrderDate()) %></p>
                    </div>
                    <div class="price">Rs. <%= String.format("%.2f", order.getTotalAmount()) %></div>
                </div>
                
                <% if (!"CANCELLED".equalsIgnoreCase(status)) { %>
                <div class="status-tracker">
                    <div class="step <%= "PLACED".equalsIgnoreCase(status) || "PREPARING".equalsIgnoreCase(status) || "DELIVERING".equalsIgnoreCase(status) || "DELIVERED".equalsIgnoreCase(status) ? "completed" : "" %> <%= "PLACED".equalsIgnoreCase(status) ? "active" : "" %>">
                        <div class="dot"></div>
                        <span class="step-label">Placed</span>
                    </div>
                    <div class="step <%= "PREPARING".equalsIgnoreCase(status) || "DELIVERING".equalsIgnoreCase(status) || "DELIVERED".equalsIgnoreCase(status) ? "completed" : "" %> <%= "PREPARING".equalsIgnoreCase(status) ? "active" : "" %>">
                        <div class="dot"></div>
                        <span class="step-label">Preparing</span>
                    </div>
                    <div class="step <%= "DELIVERING".equalsIgnoreCase(status) || "DELIVERED".equalsIgnoreCase(status) ? "completed" : "" %> <%= "DELIVERING".equalsIgnoreCase(status) ? "active" : "" %>">
                        <div class="dot"></div>
                        <span class="step-label">On Way</span>
                    </div>
                    <div class="step <%= "DELIVERED".equalsIgnoreCase(status) ? "completed active" : "" %>">
                        <div class="dot"></div>
                        <span class="step-label">Delivered</span>
                    </div>
                </div>
                <% } else { %>
                    <div style="color: #e74c3c; font-weight: 700; margin: 20px 0; text-align: center; padding: 10px; background: rgba(231,76,60,0.1); border-radius: 8px;">Order Cancelled</div>
                <% } %>
                
                <% if ("PLACED".equalsIgnoreCase(status)) { %>
                <form action="DeliveryServlet" method="POST" style="margin-top: auto;">
                    <input type="hidden" name="action" value="cancel">
                    <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                    <button type="submit" class="cancel-btn">Cancel Order</button>
                </form>
                <% } else if ("CANCELLED".equalsIgnoreCase(status)) { %>
                    <!-- No action -->
                <% } else if ("DELIVERED".equalsIgnoreCase(status)) { %>
                    <button class="cancel-btn" style="background: rgba(46,20413,0.1); color: #2ecc71; border-color: rgba(46,20413,0.3); pointer-events: none;">Delivered Successfully</button>
                <% } else { %>
                    <button class="cancel-btn" style="background: rgba(255,255,255,0.05); color: var(--text-muted); border-color: var(--card-border); pointer-events: none;">Cancellation disabled</button>
                <% } %>
            </div>
            <%  }
               } else { %>
            <div style="grid-column: 1 / -1; text-align: center; padding: 60px; color: var(--text-muted); background: var(--card-bg); border-radius: 20px; border: 1px solid var(--card-border);">
                <h3>No Delivery Orders Found</h3>
                <p style="margin-top: 10px;">You haven't ordered anything for delivery yet.</p>
            </div>
            <% } %>
        </div>
    </div>
</body>
</html>
