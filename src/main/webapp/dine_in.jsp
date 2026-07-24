<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.stream.Collectors" %>
<%@ page import="com.project.Entities.Restaurant" %>
<%@ page import="com.project.dao.Restaurantdao" %>
<%@ page import="com.project.Entities.User" %>
<%@ page import="com.project.Entities.Address" %>
<%@ page import="com.project.dao.AddressDao" %>
<%
    User currentUser = (User) session.getAttribute("Currentuser");
    if (currentUser == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
    
    // Forces address check before booking
    AddressDao aDao = new AddressDao();
    List<Address> addresses = aDao.getAddressesByUser(currentUser);
    if (addresses == null || addresses.isEmpty()) {
        response.sendRedirect("address_form.jsp?redirect=dine_in.jsp");
        return;
    }

    Restaurantdao restaurantDao = new Restaurantdao();
    List<Restaurant> allRestaurants = restaurantDao.getAllActiveRestaurants();
    
    // Filter specifically for dine-in restaurants
    List<Restaurant> dineInRestaurants = allRestaurants.stream()
            .filter(Restaurant::isOffersDineIn)
            .collect(Collectors.toList());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dine-In Options - Bitesync</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #e74c3c;
            --bg: #f8fafc;
            --text-main: #1e293b;
            --text-muted: #64748b;
        }
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Plus Jakarta Sans', sans-serif; }
        body { background: var(--bg); color: var(--text-main); }
        .container { max-width: 1200px; margin: 0 auto; padding: 40px 20px; }
        
        .section-title { font-size: 28px; font-weight: 800; margin-bottom: 30px; text-align: center; }
        
        .restaurant-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(320px, 1fr)); gap: 30px; }
        .restaurant-card { background: #fff; border-radius: 16px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); transition: 0.3s; text-decoration: none; color: inherit; display: block; border: 1px solid #f1f5f9; }
        .restaurant-card:hover { transform: translateY(-5px); box-shadow: 0 12px 25px rgba(0,0,0,0.1); border-color: #e2e8f0; }
        
        /* Displays the restaurant image as the primary cover */
        .rest-img-wrapper { height: 220px; width: 100%; background: #e2e8f0; position: relative; }
        .rest-img { width: 100%; height: 100%; object-fit: cover; }
        
        .rest-rating { position: absolute; bottom: 15px; left: 15px; background: #22c55e; color: white; padding: 4px 10px; border-radius: 8px; font-size: 13px; font-weight: 700; display: flex; align-items: center; gap: 4px; box-shadow: 0 2px 5px rgba(0,0,0,0.2); }
        .dine-badge { position: absolute; top: 15px; right: 15px; background: rgba(255,255,255,0.9); color: var(--primary); padding: 5px 12px; border-radius: 20px; font-size: 12px; font-weight: 800; backdrop-filter: blur(4px); }
        
        .rest-info { padding: 20px; }
        .rest-name { font-size: 20px; font-weight: 800; margin-bottom: 8px; }
        .rest-meta { display: flex; justify-content: space-between; color: var(--text-muted); font-size: 14px; font-weight: 500; }
        .rest-dist { display: flex; align-items: center; gap: 5px; color: #3b82f6; font-weight: 700; }
        
        .book-btn { width: 100%; text-align: center; background: #f1f5f9; color: var(--primary); padding: 12px; border-radius: 8px; font-weight: 700; margin-top: 15px; transition: 0.3s; }
        .restaurant-card:hover .book-btn { background: var(--primary); color: white; }
    </style>
</head>
<body>
    <jsp:include page="user_header.jsp" />

    <div class="container">
        <h1 class="section-title">Exclusive Dine-In Experiences</h1>
        
        <div class="restaurant-grid">
            <% if (dineInRestaurants != null && !dineInRestaurants.isEmpty()) {
                for (Restaurant r : dineInRestaurants) {
                    double mockDist = 1.0 + (r.getRestaurantId() * 0.7 % 8.0);
            %>
            <a href="table_booking.jsp?id=<%= r.getRestaurantId() %>" class="restaurant-card">
                <div class="rest-img-wrapper">
                    <img src="<%= r.getImageName() != null ? "images/restaurants/" + r.getImageName() : "https://via.placeholder.com/400x220?text=Dine+In" %>" class="rest-img" onerror="this.src='https://via.placeholder.com/400x220?text=Dine+In'">
                    <div class="rest-rating">Rs. <%= String.format("%.1f", r.getRating() > 0 ? r.getRating() : 4.5) %></div>
                    <div class="dine-badge">Reserve Table</div>
                </div>
                <div class="rest-info">
                    <div class="rest-name"><%= r.getName() %></div>
                    <div class="rest-meta">
                        <span><%= r.getAddress() %></span>
                        <!-- Displays distance -->
                        <span class="rest-dist"><svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.242-4.243a8 8 0 1111.314 0z"></path><path stroke-linecap="round" stroke-linejoin="round" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path></svg>Rs. <%= String.format("%.1f", mockDist) %> km</span>
                    </div>
                    <div class="book-btn">Book a Table</div>
                </div>
            </a>
            <%  } 
               } else { %>
            <div style="grid-column: 1/-1; text-align:center; padding: 50px; color:#64748b;">
                <h3>No dine-in options available right now.</h3>
            </div>
            <% } %>
        </div>
    </div>
</body>
</html>
