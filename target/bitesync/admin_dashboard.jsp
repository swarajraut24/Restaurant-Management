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
    if (currentUser == null || !"ADMIN".equals(currentUser.getRole())) {
        response.sendRedirect("Login.jsp");
        return;
    }
    
    Long totalOrders = (Long) request.getAttribute("totalOrders");
    Long totalRestaurants = (Long) request.getAttribute("totalRestaurants");
    Long totalUsers = (Long) request.getAttribute("totalUsers");
    Long totalMenuItems = (Long) request.getAttribute("totalMenuItems");
    
    List<CustomerOrder> recentOrders = (List<CustomerOrder>) request.getAttribute("recentOrders");
    SimpleDateFormat sdf = new SimpleDateFormat("dd MMM, hh:mm a");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bitesync - Admin Dashboard</title>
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
        .header { margin-bottom: 40px; display: flex; justify-content: space-between; align-items: center; }
        .welcome-title { font-size: 28px; font-weight: 800; }
        .welcome-title span { color: var(--primary); }
        
        /* Stats Grid */
        .stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 24px; margin-bottom: 40px; }
        .stat-card { background: var(--card-bg); border: 1px solid var(--card-border); border-radius: 20px; padding: 24px; backdrop-filter: blur(20px); transition: transform 0.3s; }
        .stat-card:hover { transform: translateY(-4px); border-color: rgba(231, 76, 60, 0.2); }
        .stat-title { font-size: 13px; font-weight: 700; text-transform: uppercase; letter-spacing: 1px; color: var(--text-muted); margin-bottom: 12px; display: flex; align-items: center; gap: 8px;}
        .stat-value { font-size: 36px; font-weight: 800; color: var(--text-main); }
        
        /* Management Links */
        .management-section { margin-bottom: 40px; }
        .section-title { font-size: 18px; font-weight: 700; margin-bottom: 20px; }
        .management-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 20px; }
        .mgmt-card { background: rgba(255,255,255,0.02); border: 1px dashed rgba(255,255,255,0.1); border-radius: 16px; padding: 24px; text-decoration: none; color: var(--text-main); transition: all 0.3s; display: flex; align-items: center; gap: 16px; }
        .mgmt-card:hover { background: rgba(231,76,60,0.05); border-color: rgba(231,76,60,0.3); }
        .mgmt-icon { background: rgba(231,76,60,0.1); color: var(--primary); padding: 12px; border-radius: 12px; display: flex; }
        .mgmt-info h4 { font-size: 16px; font-weight: 700; margin-bottom: 4px; }
        .mgmt-info p { font-size: 13px; color: var(--text-muted); }
        
        /* Recent Orders Table */
        .table-container { background: var(--card-bg); border: 1px solid var(--card-border); border-radius: 20px; padding: 24px; backdrop-filter: blur(20px); overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; text-align: left; }
        th { color: var(--text-muted); font-size: 13px; font-weight: 600; text-transform: uppercase; letter-spacing: 1px; padding: 16px; border-bottom: 1px solid var(--card-border); }
        td { padding: 16px; font-size: 14px; border-bottom: 1px solid rgba(255,255,255,0.03); color: var(--text-main); font-weight: 500; }
        tbody tr:hover { background: rgba(255, 255, 255, 0.02); }
        
        .badge { padding: 6px 12px; border-radius: 20px; font-size: 11px; font-weight: 700; }
        .status-placed { background: rgba(243, 156, 18, 0.1); color: #f39c12; }
        .status-preparing { background: rgba(52, 152, 219, 0.1); color: #3498db; }
        .status-delivering { background: rgba(155, 89, 182, 0.1); color: #9b59b6; }
        .status-delivered { background: rgba(46, 204, 113, 0.1); color: #2ecc71; }
        .status-cancelled { background: rgba(231, 76, 60, 0.1); color: #e74c3c; }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="logo-section"><h1 class="logo-title">Bitesync</h1></div>
        <ul class="nav-list">
            <li class="nav-item"><a href="dashboard.jsp"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4 6a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2H6a2 2 0 01-2-2V6zM14 6a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2h-2a2 2 0 01-2-2V6zM4 16a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2H6a2 2 0 01-2-2v-4zM14 16a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2h-2a2 2 0 01-2-2v-4z"/></svg>Dashboard</a></li>
            <li class="nav-item"><a href="OrderHistory"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z"/></svg>Orders</a></li>
            <li class="nav-item"><a href="DeliveryServlet"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"/></svg>Delivery</a></li>
            <li class="nav-item"><a href="TableBooking"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M3 7h18M3 12h18M3 17h18"/></svg>Table Booking</a></li>
            <li class="nav-item active"><a href="AdminDashboard"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4v16m8-8H4"/></svg>Admin Dashboard</a></li>
        </ul>
        <form action="Logoutservlet" method="POST" style="margin-top:auto;"><button type="submit" class="logout-btn">Sign Out</button></form>
    </div>
    
    <div class="main-content">
        <div class="header">
            <h2 class="welcome-title">Platform <span>Overview</span></h2>
            <div style="background: rgba(255,255,255,0.05); padding: 8px 16px; border-radius: 20px; font-size: 13px; font-weight: 600;">
                Admin Privileges Active
            </div>
        </div>
        
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-title"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24" style="width:16px"><path stroke-linecap="round" stroke-linejoin="round" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z"/></svg> Total Orders</div>
                <div class="stat-value"><%= totalOrders != null ? totalOrders : 0 %></div>
            </div>
            <div class="stat-card">
                <div class="stat-title"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24" style="width:16px"><path stroke-linecap="round" stroke-linejoin="round" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"/></svg> Active Restaurants</div>
                <div class="stat-value"><%= totalRestaurants != null ? totalRestaurants : 0 %></div>
            </div>
            <div class="stat-card">
                <div class="stat-title"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24" style="width:16px"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"/></svg> Registered Users</div>
                <div class="stat-value"><%= totalUsers != null ? totalUsers : 0 %></div>
            </div>
            <div class="stat-card">
                <div class="stat-title"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24" style="width:16px"><path stroke-linecap="round" stroke-linejoin="round" d="M4 6h16M4 10h16M4 14h16M4 18h16"/></svg> Menu Items</div>
                <div class="stat-value"><%= totalMenuItems != null ? totalMenuItems : 0 %></div>
            </div>
        </div>
        
        <div class="management-section">
            <h3 class="section-title">Quick Management</h3>
            <div class="management-grid">
                <a href="admin_prices.jsp" class="mgmt-card">
                    <div class="mgmt-icon">
                        <svg fill="none" stroke="currentColor" viewBox="0 0 24 24" style="width: 24px;"><path stroke-linecap="round" stroke-linejoin="round" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                    </div>
                    <div class="mgmt-info">
                        <h4>Update Prices</h4>
                        <p>Change base delivery/service fees</p>
                    </div>
                </a>
                <a href="#" class="mgmt-card">
                    <div class="mgmt-icon">
                        <svg fill="none" stroke="currentColor" viewBox="0 0 24 24" style="width: 24px;"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/></svg>
                    </div>
                    <div class="mgmt-info">
                        <h4>Reports</h4>
                        <p>Download monthly financial reports</p>
                    </div>
                </a>
            </div>
        </div>
        
        <h3 class="section-title" style="margin-bottom: 20px;">Recent Platform Orders</h3>
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Customer</th>
                        <th>Restaurant</th>
                        <th>Type</th>
                        <th>Amount</th>
                        <th>Status</th>
                        <th>Time</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (recentOrders != null && !recentOrders.isEmpty()) { 
                        for (CustomerOrder order : recentOrders) { %>
                    <tr>
                        <td>#<%= order.getOrderId() %></td>
                        <td><%= order.getCustomer().getUsername() %></td>
                        <td><%= order.getRestaurant().getName() %></td>
                        <td><%= order.getOrderType() %></td>
                        <td style="font-weight: 700; color: #f39c12;">Rs. <%= String.format("%.2f", order.getTotalAmount()) %></td>
                        <td>
                            <span class="badge status-<%= order.getStatus() != null ? order.getStatus().toLowerCase() : "placed" %>">
                                <%= order.getStatus() %>
                            </span>
                        </td>
                        <td style="color: var(--text-muted);"><%= sdf.format(order.getOrderDate()) %></td>
                    </tr>
                    <% } } else { %>
                    <tr>
                        <td colspan="7" style="text-align: center; padding: 40px; color: var(--text-muted);">
                            No orders found on the platform yet.
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
