<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.project.Entities.User" %>
<%@ page import="com.project.Entities.Address" %>
<%@ page import="com.project.dao.AddressDao" %>
<%@ page import="com.project.Entities.CustomerOrder" %>
<%@ page import="com.project.dao.Orderdao" %>
<%@ page import="java.util.List" %>
<%
    User currentUser = (User) session.getAttribute("Currentuser");
    if (currentUser == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
    
    // Get the most recent order for the user
    Orderdao orderDao = new Orderdao();
    List<CustomerOrder> myOrders = orderDao.getOrdersByCustomer(currentUser);
    CustomerOrder latestOrder = null;
    if (myOrders != null && !myOrders.isEmpty()) {
        latestOrder = myOrders.get(myOrders.size() - 1); // Assuming list is chronological
    }
    
    // Default fallback status
    String status = latestOrder != null ? latestOrder.getStatus() : "PREPARING";
    
    AddressDao aDao = new AddressDao();
    List<Address> addresses = aDao.getAddressesByUser(currentUser);
    boolean showDelayNotice = false;
    
    // Hard-coded list of heavy traffic pincodes
    String[] heavyTrafficPincodes = {"400001", "400013", "400050", "411014", "110001"};
    
    if (addresses != null && !addresses.isEmpty()) {
        String userPincode = addresses.get(0).getPincode();
        for(String pin : heavyTrafficPincodes) {
            if(pin.equals(userPincode)) {
                showDelayNotice = true;
                break;
            }
        }
    }
    
    int progressPercent = 33;
    if("PICKED_UP".equalsIgnoreCase(status)) progressPercent = 66;
    if("ON_THE_WAY".equalsIgnoreCase(status) || "DELIVERED".equalsIgnoreCase(status)) progressPercent = 100;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Tracking - Bitesync</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #e74c3c;
            --bg: #f8fafc;
            --text-main: #1e293b;
            --text-muted: #64748b;
            --success: #22c55e;
            --warning: #f59e0b;
        }
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Plus Jakarta Sans', sans-serif; }
        body { background: var(--bg); color: var(--text-main); }
        .container { max-width: 800px; margin: 40px auto; padding: 0 20px; }
        
        .card { background: white; border-radius: 16px; padding: 40px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); text-align: center; }
        .title { font-size: 24px; font-weight: 800; margin-bottom: 10px; }
        .subtitle { color: var(--text-muted); font-size: 15px; margin-bottom: 40px; }
        
        .delay-notice { background: #fef3c7; border-left: 4px solid var(--warning); padding: 15px; border-radius: 8px; margin-bottom: 30px; text-align: left; font-size: 14px; color: #92400e; display: flex; align-items: center; gap: 10px; }
        
        .progress-container { width: 100%; background: #e2e8f0; height: 12px; border-radius: 10px; overflow: hidden; margin-bottom: 20px; }
        .progress-bar { height: 100%; background: var(--success); transition: width 1s ease-in-out; border-radius: 10px; }
        
        .status-labels { display: flex; justify-content: space-between; font-weight: 700; font-size: 13px; color: var(--text-muted); }
        .status-labels span.active { color: var(--success); }
        
        .order-details { margin-top: 50px; text-align: left; border-top: 1px solid #f1f5f9; padding-top: 30px; }
        .order-details h3 { font-size: 18px; margin-bottom: 15px; }
        
        .home-btn { display: inline-block; padding: 12px 24px; background: var(--primary); color: white; border-radius: 12px; text-decoration: none; font-weight: 700; margin-top: 30px; }
    </style>
</head>
<body>
    <jsp:include page="user_header.jsp" />

    <div class="container">
        <div class="card">
            <h1 class="title">Tracking Order</h1>
            <p class="subtitle">
                <% if(latestOrder != null) { %>
                    Order #<%= latestOrder.getOrderId() %> • <%= latestOrder.getRestaurant().getName() %>
                <% } else { %>
                    Order details loading...
                <% } %>
            </p>
            
            <% if(showDelayNotice && !"DELIVERED".equalsIgnoreCase(status)) { %>
            <div class="delay-notice">
                <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"></path></svg>
                <span>We are experiencing heavy traffic in your area. Your delivery might be delayed by 10-15 minutes. Thanks for your patience!</span>
            </div>
            <% } %>
            
            <div class="progress-container">
                <div class="progress-bar" style="width: <%= progressPercent %>%;"></div>
            </div>
            
            <div class="status-labels">
                <span class="<%= progressPercent >= 33 ? "active" : "" %>">PREPARING</span>
                <span class="<%= progressPercent >= 66 ? "active" : "" %>">PICKED UP</span>
                <span class="<%= progressPercent >= 100 ? "active" : "" %>">ON THE WAY</span>
            </div>
            
            <a href="UserHome" class="home-btn">Back to Home</a>
        </div>
    </div>
</body>
</html>
