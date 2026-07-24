<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.project.Entities.User" %>
<%@ page import="com.project.Entities.Restaurant" %>
<%@ page import="com.project.Entities.RestaurantTable" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
    User currentUser = (User) session.getAttribute("Currentuser");
    if (currentUser == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
    List<Restaurant> activeRestaurants = (List<Restaurant>) request.getAttribute("restaurantsList");
    Map<Integer, List<RestaurantTable>> restaurantTablesMap = (Map<Integer, List<RestaurantTable>>) request.getAttribute("restaurantTablesMap");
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
    <title>Bitesync - Table Booking</title>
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
        .message-alert.error { background: rgba(231, 76, 60, 0.1); color: #e74c3c; border-color: rgba(231, 76, 60, 0.2); }
        
        .restaurant-section { margin-bottom: 40px; }
        .restaurant-title { font-size: 20px; font-weight: 700; margin-bottom: 16px; display: flex; align-items: center; gap: 10px; }
        
        .tables-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); gap: 16px; }
        .table-card { background: var(--card-bg); border: 1px solid var(--card-border); border-radius: 16px; padding: 20px; text-align: center; transition: all 0.3s; position: relative; }
        .table-card:hover { transform: translateY(-4px); border-color: rgba(255,255,255,0.2); }
        
        .table-icon { background: rgba(255,255,255,0.05); width: 60px; height: 60px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px; color: var(--primary); }
        .table-number { font-size: 18px; font-weight: 800; margin-bottom: 4px; }
        .table-capacity { font-size: 12px; color: var(--text-muted); margin-bottom: 16px; }
        
        .book-btn { background: var(--primary); color: white; border: none; padding: 8px 16px; border-radius: 8px; font-weight: 600; cursor: pointer; width: 100%; transition: background 0.3s; }
        .book-btn:hover { background: #c0392b; }
        
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="logo-section"><h1 class="logo-title">Bitesync</h1></div>
        <ul class="nav-list">
            <li class="nav-item"><a href="dashboard.jsp"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4 6a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2H6a2 2 0 01-2-2V6zM14 6a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2h-2a2 2 0 01-2-2V6zM4 16a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2H6a2 2 0 01-2-2v-4zM14 16a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2h-2a2 2 0 01-2-2v-4z"/></svg>Dashboard</a></li>
            <li class="nav-item"><a href="OrderHistory"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z"/></svg>Orders</a></li>
            <li class="nav-item"><a href="DeliveryServlet"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"/></svg>Delivery</a></li>
            <li class="nav-item active"><a href="TableBooking"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M3 7h18M3 12h18M3 17h18"/></svg>Table Booking</a></li>
            <% if (currentUser != null && "ADMIN".equalsIgnoreCase(currentUser.getRole())) { %>
            <li class="nav-item"><a href="AdminDashboard"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4v16m8-8H4"/></svg>Admin Dashboard</a></li>
            <% } %>
        </ul>
        <form action="Logoutservlet" method="POST" style="margin-top:auto;"><button type="submit" class="logout-btn">Sign Out</button></form>
    </div>
    
    <div class="main-content">
        <div class="header">
            <h2 class="welcome-title">Book a <span>Table</span></h2>
        </div>
        
        <% if (message != null) { %>
            <div class="message-alert <%= message.contains("Failed") || message.contains("Invalid") ? "error" : "" %>">
                <%= message %>
            </div>
        <% } %>

        <% 
        if (activeRestaurants != null && !activeRestaurants.isEmpty()) {
            for (Restaurant restaurant : activeRestaurants) {
                List<RestaurantTable> freeTables = restaurantTablesMap.get(restaurant.getRestaurantId());
        %>
        <div class="restaurant-section">
            <h3 class="restaurant-title">
                <svg fill="none" stroke="currentColor" viewBox="0 0 24 24" style="width:24px; height:24px; color:var(--primary);"><path stroke-linecap="round" stroke-linejoin="round" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"/></svg>
                <%= restaurant.getName() %>
            </h3>
            
            <% if (freeTables != null && !freeTables.isEmpty()) { %>
            <div class="tables-grid">
                <% for (RestaurantTable table : freeTables) { %>
                <div class="table-card">
                    <div class="table-icon">
                        <svg fill="currentColor" viewBox="0 0 24 24" style="width: 32px; height: 32px;"><path d="M4 12V20H6V16H18V20H20V12H22V10C22 8.89543 21.1046 8 20 8H4C2.89543 8 2 8.89543 2 10V12H4ZM6 10H18V14H6V10Z"/></svg>
                    </div>
                    <div class="table-number">Table <%= table.getTableNumber() %></div>
                    <div class="table-capacity"><%= table.getCapacity() %> People</div>
                    <form action="TableBooking" method="POST">
                        <input type="hidden" name="tableId" value="<%= table.getTableId() %>">
                        <button type="submit" class="book-btn">Book Now</button>
                    </form>
                </div>
                <% } %>
            </div>
            <% } else { %>
                <div style="color: var(--text-muted); font-size: 14px; padding: 16px; background: rgba(255,255,255,0.02); border-radius: 12px; border: 1px dashed rgba(255,255,255,0.1);">
                    No tables available at this restaurant right now.
                </div>
            <% } %>
        </div>
        <% 
            }
        } else { 
        %>
            <div style="text-align: center; padding: 60px; color: var(--text-muted); background: var(--card-bg); border-radius: 20px; border: 1px solid var(--card-border);">
                <h3>No Restaurants Found</h3>
                <p style="margin-top: 10px;">We couldn't find any active restaurants accepting bookings.</p>
            </div>
        <% } %>
    </div>
</body>
</html>
