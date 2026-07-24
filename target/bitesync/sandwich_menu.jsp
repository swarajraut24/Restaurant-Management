<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.project.Entities.MenuItem" %>
<%@ page import="com.project.Entities.User" %>
<%
    // Prevent caching
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    User currentUser = (User) session.getAttribute("Currentuser");
    if (currentUser == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    String category = (String) request.getAttribute("category");
    List<MenuItem> categoryItems = (List<MenuItem>) request.getAttribute("categoryItems");
    
    if (category == null) {
        response.sendRedirect("UserHome");
        return;
    }

    int totalItems = 0;
    List<com.project.Entities.Cartitem> cartList = (List<com.project.Entities.Cartitem>) session.getAttribute("Cart");
    if (cartList != null) {
        for (com.project.Entities.Cartitem ci : cartList) {
            totalItems += ci.getQuantity();
        }
    }
%>
<!DOCTYPE html>
<html class="scroll-smooth" lang="en">
<head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Bite Sync - Fresh Sandwiches</title>
<script src="https://cdn.tailwindcss.comRs. plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2Rs. family=Plus+Jakarta+Sans:wght@400;600;700;800&family=Be+Vietnam+Pro:wght@400;600&family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
<style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
            vertical-align: middle;
        }
        .sauce-shadow {
            box-shadow: 0 10px 30px -5px rgba(92, 64, 51, 0.15);
        }
        .hover-lift {
            transition: transform 0.3s cubic-bezier(0.34, 1.56, 0.64, 1), box-shadow 0.3s ease;
        }
        .hover-lift:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 40px -10px rgba(92, 64, 51, 0.25);
        }
        .glass-effect {
            background: rgba(255, 248, 247, 0.8);
            backdrop-filter: blur(8px);
        }
    </style>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    "colors": {
                        "outline": "#906f6c",
                        "inverse-primary": "#ffb4ac",
                        "basil-green": "#436D2E",
                        "surface-container-highest": "#fadcd8",
                        "on-error-container": "#93000a",
                        "surface-bright": "#fff8f7",
                        "on-primary-container": "#ffedeb",
                        "surface-tint": "#bb181e",
                        "earth-brown": "#5C4033",
                        "surface-dim": "#f1d3d0",
                        "primary-fixed": "#ffdad6",
                        "on-tertiary-fixed-variant": "#004c68",
                        "tertiary-fixed": "#c3e8ff",
                        "on-tertiary-fixed": "#001e2c",
                        "on-secondary": "#ffffff",
                        "on-tertiary-container": "#e4f3ff",
                        "on-error": "#ffffff",
                        "surface-variant": "#fadcd8",
                        "surface": "#fff8f7",
                        "background": "#fff8f7",
                        "on-primary-fixed-variant": "#93000e",
                        "on-tertiary": "#ffffff",
                        "primary-fixed-dim": "#ffb4ac",
                        "on-secondary-container": "#684000",
                        "tertiary-container": "#00769f",
                        "secondary": "#855300",
                        "secondary-container": "#fea619",
                        "on-surface-variant": "#5b403d",
                        "outline-variant": "#e4beb9",
                        "charcoal-text": "#1A1A1A",
                        "tertiary-fixed-dim": "#7dd0fd",
                        "on-primary": "#ffffff",
                        "primary": "#ad0916",
                        "on-primary-fixed": "#410003",
                        "inverse-on-surface": "#ffedea",
                        "secondary-fixed": "#ffddb8",
                        "on-secondary-fixed": "#2a1700",
                        "secondary-fixed-dim": "#ffb95f",
                        "error-container": "#ffdad6",
                        "inverse-surface": "#3e2c2a",
                        "surface-container-lowest": "#ffffff",
                        "surface-container": "#ffe9e6",
                        "surface-container-high": "#ffe2de",
                        "tertiary": "#005c7d",
                        "surface-container-low": "#fff0ef",
                        "on-surface": "#271716",
                        "on-background": "#271716",
                        "primary-container": "#d12b2b",
                        "on-secondary-fixed-variant": "#653e00",
                        "cream-surface": "#FFFBF5",
                        "error": "#ba1a1a",
                        "sauce-accent": "#E65100"
                    },
                    "borderRadius": {
                        "DEFAULT": "0.25rem",
                        "lg": "0.5rem",
                        "xl": "0.75rem",
                        "full": "9999px"
                    },
                    "spacing": {
                        "gutter": "24px",
                        "unit": "4px",
                        "section-gap": "48px",
                        "margin-mobile": "16px",
                        "margin-desktop": "64px"
                    },
                    "fontFamily": {
                        "title-md": ["Plus Jakarta Sans"],
                        "label-sm": ["Be Vietnam Pro"],
                        "headline-lg": ["Plus Jakarta Sans"],
                        "display-xl": ["Plus Jakarta Sans"],
                        "headline-lg-mobile": ["Plus Jakarta Sans"],
                        "body-lg": ["Be Vietnam Pro"],
                        "body-md": ["Be Vietnam Pro"]
                    }
                },
            },
        }
    </script>
</head>
<body class="bg-background text-on-surface font-body-md selection:bg-primary-container selection:text-on-primary-container">
<!-- TopNavBar -->
<nav class="w-full top-0 sticky z-[100] shadow-sm bg-surface dark:bg-surface-dim">
<div class="flex justify-between items-center px-gutter py-4 max-w-7xl mx-auto">
<a href="UserHome" class="font-display-xl text-[24px] text-primary dark:text-primary-fixed tracking-tight cursor-pointer font-bold">Bite Sync</a>
<div class="hidden md:flex items-center space-x-8">
<a class="font-body-md text-body-md text-on-surface-variant hover:text-primary transition-colors" href="UserHome">Home</a>
<a class="font-body-md text-body-md text-primary border-b-2 border-primary pb-1" href="#">Menu</a>
<a class="font-body-md text-body-md text-on-surface-variant hover:text-primary transition-colors" href="OrderHistory">Orders</a>
<a class="font-body-md text-body-md text-on-surface-variant hover:text-primary transition-colors" href="#">Profile</a>
</div>
<div class="flex items-center space-x-4">
<a href="checkout.jsp" class="relative block">
<button class="material-symbols-outlined text-on-surface-variant hover:text-primary transition-transform active:scale-90" data-icon="shopping_cart">shopping_cart</button>
<% if (totalItems > 0) { %>
    <span class="absolute -top-2 -right-2 w-4 h-4 bg-primary text-white text-[10px] flex items-center justify-center rounded-full"><%= totalItems %></span>
<% } %>
</a>
<div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white font-bold overflow-hidden border border-outline-variant">
    <%= (currentUser != null && currentUser.getUsername() != null) ? currentUser.getUsername().substring(0, Math.min(currentUser.getUsername().length(), 2)).toUpperCase() : "U" %>
</div>
</div>
</div>
</nav>
<main class="max-w-7xl mx-auto px-margin-mobile md:px-margin-desktop py-8">
<!-- Hero Section -->
<header class="relative w-full h-[400px] md:h-[500px] rounded-3xl overflow-hidden mb-section-gap group shadow-xl">
<div class="absolute inset-0 bg-cover bg-center transition-transform duration-700 group-hover:scale-105" style="background-image: url('https://lh3.googleusercontent.com/aida-public/AB6AXuBQStgo-9rfxCD2n1yVw5tXUNDBONbHbTjNx5_cMl5N4V1xxahTbb9EvLRvicTv0LJr-vF9u9DT3aMRSBDC4h-SP1aSuhUeFLBcMIDUIevmv5cOLoRdxQkBb2hMmHNkcgDskSbN9XjtH4HaSMPgRcu1Bpfn1wBy82nphSIoJB-GWhkLAVUp2rCPzKlO2OStvxrSSC-ODEAJ6yM39h7SE1tlZJwZpLRCGR9pGZjlBXxBXrQbXkERqTTy46Wq3dAaNEmG-G4')"></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/20 to-transparent"></div>
<div class="absolute bottom-0 left-0 p-8 md:p-12 w-full md:w-2/3">
<div class="flex items-center space-x-3 mb-4">
<span class="bg-basil-green text-white px-3 py-1 rounded-full font-label-sm text-label-sm uppercase tracking-wider">Fresh Daily</span>
<span class="bg-secondary-container text-on-secondary-container px-3 py-1 rounded-full font-label-sm text-label-sm uppercase tracking-wider">Artisan Breads</span>
</div>
<h1 class="font-display-xl text-display-xl text-white mb-4 leading-tight">Handcrafted Sandwiches</h1>
<p class="font-body-lg text-body-lg text-white/90 max-w-xl">From smoked meats to garden-fresh vegetables, our sandwiches are built on foundations of artisanal bread baked in-house every morning.</p>
</div>
</header>
<!-- Category Filters (Bento-lite) -->
<div class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-12">
<button class="flex items-center justify-center space-x-2 py-4 bg-primary text-on-primary rounded-2xl sauce-shadow transition-transform active:scale-95">
<span class="material-symbols-outlined" data-icon="restaurant">restaurant</span>
<span class="font-title-md text-title-md">All Sandwiches</span>
</button>
<button class="flex items-center justify-center space-x-2 py-4 bg-surface-container-low text-on-surface-variant rounded-2xl hover:bg-surface-variant transition-all active:scale-95">
<span class="material-symbols-outlined" data-icon="leaf">eco</span>
<span class="font-title-md text-title-md">Vegetarian</span>
</button>
<button class="flex items-center justify-center space-x-2 py-4 bg-surface-container-low text-on-surface-variant rounded-2xl hover:bg-surface-variant transition-all active:scale-95">
<span class="material-symbols-outlined" data-icon="local_fire_department">local_fire_department</span>
<span class="font-title-md text-title-md">Hot & Toasted</span>
</button>
<button class="flex items-center justify-center space-x-2 py-4 bg-surface-container-low text-on-surface-variant rounded-2xl hover:bg-surface-variant transition-all active:scale-95">
<span class="material-symbols-outlined" data-icon="auto_awesome">auto_awesome</span>
<span class="font-title-md text-title-md">Chef Specials</span>
</button>
</div>
<!-- Sandwich Grid -->
<section class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-gutter">
<%
    if (categoryItems != null && !categoryItems.isEmpty()) {
        for (int i = 0; i < categoryItems.size(); i++) {
            MenuItem item = categoryItems.get(i);
            String imgUrl = (item.getImageName() != null && !item.getImageName().isEmpty()) ? "images/" + item.getImageName() 
                            : "https://lh3.googleusercontent.com/aida-public/AB6AXuDqLEomYsXmjJQdeLv4o74HQIU9Pf2fIbV4YA_UDc7TgYUfMW6BW7PFrK8oiiIqUmeRElM61Hn-fsO4vpdqieK5ZC0ApUgEbMfJJw14uIDnIZU1EbMiEcfH0bcwKpoJX7rFM4szGbu3g6V7Nm6h6awx109P4sNylzPpHpeAcvfHC3hotd-YSBR4HHwPn2vBg2bQC5NLC40YsRLwo5hKv_cUi63a81CGs19myEx6OqzI22Ns2C7X25D1HQ";
            String desc = item.getDescription() != null ? item.getDescription() : "Delicious handcrafted sandwich.";
            String price = String.format("%.2f", item.getPrice());
            
            String labelText = "Bestseller";
            String labelColor = "text-primary";
            
            if (item.isVeg()) {
                labelText = "Vegan Option";
                labelColor = "text-basil-green";
            } else if (i % 2 == 1) {
                labelText = "Comfort";
                labelColor = "text-basil-green";
            }
%>
<div class="bg-white rounded-[32px] overflow-hidden hover-lift border border-outline-variant/30 flex flex-col group">
<div class="relative h-64 overflow-hidden">
<img class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110" src="<%= imgUrl %>" onerror="this.src='https://lh3.googleusercontent.com/aida-public/AB6AXuDqLEomYsXmjJQdeLv4o74HQIU9Pf2fIbV4YA_UDc7TgYUfMW6BW7PFrK8oiiIqUmeRElM61Hn-fsO4vpdqieK5ZC0ApUgEbMfJJw14uIDnIZU1EbMiEcfH0bcwKpoJX7rFM4szGbu3g6V7Nm6h6awx109P4sNylzPpHpeAcvfHC3hotd-YSBR4HHwPn2vBg2bQC5NLC40YsRLwo5hKv_cUi63a81CGs19myEx6OqzI22Ns2C7X25D1HQ'"/>
<div class="absolute top-4 right-4 bg-white/90 backdrop-blur-md px-3 py-1 rounded-full font-label-sm text-label-sm <%= labelColor %> shadow-sm"><%= labelText %></div>
</div>
<div class="p-6 flex flex-col flex-grow">
<div class="flex justify-between items-start mb-2">
<h3 class="font-title-md text-title-md text-on-surface truncate pr-2" title="<%= item.getName() %>"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<span class="font-title-md text-title-md text-sauce-accent font-bold">Rs. <%= price %></span>
</div>
<p class="font-body-md text-body-md text-on-surface-variant mb-6 flex-grow line-clamp-3"><%= desc %></p>
<% if (item.isAvailable()) { %>
<form action="Cartservlet" method="POST" class="m-0 mt-auto">
    <input type="hidden" name="action" value="ADD">
    <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
    <input type="hidden" name="redirect" value="CategoryMenu?category=sandwich">
    <button type="submit" class="w-full py-3 bg-primary text-on-primary rounded-full font-label-sm text-label-sm flex items-center justify-center space-x-2 transition-all hover:bg-primary-container active:scale-95">
        <span class="material-symbols-outlined" data-icon="add_shopping_cart">add_shopping_cart</span>
        <span>Add to Order</span>
    </button>
</form>
<% } else { %>
    <button disabled class="w-full py-3 bg-surface-variant text-on-surface-variant rounded-full font-label-sm text-label-sm flex items-center justify-center space-x-2 mt-auto">
        <span>Unavailable</span>
    </button>
<% } %>
</div>
</div>
<%
        }
    } else {
%>
    <div class="col-span-full py-16 text-center bg-surface-variant rounded-2xl border-2 border-dashed border-outline-variant">
        <span class="material-symbols-outlined text-[64px] text-on-surface-variant mb-4">breakfast_dining</span>
        <h3 class="text-2xl font-bold text-on-surface mb-2">No Sandwiches found</h3>
        <p class="text-on-surface-variant">Check back soon for freshly made artisan sandwiches.</p>
    </div>
<%
    }
%>
</section>
<!-- Newsletter / Promo Section (Asymmetric) -->
<section class="mt-section-gap grid grid-cols-1 md:grid-cols-12 gap-8 bg-surface-container rounded-[40px] p-8 md:p-16 items-center">
<div class="md:col-span-7">
<h2 class="font-display-xl text-display-xl text-primary mb-4">Lunch Hour Happiness</h2>
<p class="font-body-lg text-body-lg text-on-surface-variant mb-8 max-w-lg">Get 20% off all sandwiches every Tuesday from 11 AM to 2 PM. Join our flavor circle for exclusive weekly recipes and deals.</p>
<div class="flex flex-col sm:flex-row gap-4">
<input class="flex-grow px-6 py-4 bg-white border border-outline-variant rounded-full focus:ring-2 focus:ring-primary focus:border-transparent outline-none" placeholder="Your email address" type="email"/>
<button class="px-8 py-4 bg-earth-brown text-white rounded-full font-title-md text-title-md hover:bg-on-surface transition-colors active:scale-95">Join Now</button>
</div>
</div>
<div class="md:col-span-5 relative">
<div class="w-full aspect-square rounded-[32px] overflow-hidden sauce-shadow rotate-3">
<img class="w-full h-full object-cover" data-alt="An artistic, close-up overhead shot of a rustic wooden table featuring a freshly prepared artisan sandwich platter, scattered herbs like rosemary and basil, and a small bowl of spicy dipping sauce." src="https://lh3.googleusercontent.com/aida-public/AB6AXuBrgIcgu8c5F93BxQMGkjxFiMAz7SvnJfAe0z1pILEXC8bgs1CL1yJaPyCHFsYfD6OXZIVOlK0xw7eGaPdhxQIHO27jSlK22e5NLgSbzh1EUvh2pSSfc2Q1uIySW2cEhEmTeR-7urUXOLox7KKUQfoQz0TVhJ23xGl9HLP1DB63wtMhC2VHY-LPMq3IXVm2ZlVUMdrxRQq1-o8XcEuIdntQ5oaFsbGjgEfZ8_jKE3AsSZ8rBvgTm0iE9g"/>
</div>
<div class="absolute -bottom-6 -left-6 bg-secondary-container text-on-secondary-container p-6 rounded-3xl shadow-xl -rotate-6 hidden md:block">
<span class="block font-display-xl text-display-xl">20%</span>
<span class="font-label-sm text-label-sm font-bold uppercase tracking-widest">Off Tuesdays</span>
</div>
</div>
</section>
</main>
<!-- Footer -->
<footer class="w-full mt-section-gap bg-surface-container-highest dark:bg-surface-container-lowest">
<div class="flex flex-col md:flex-row justify-between items-center px-margin-desktop py-12 w-full max-w-7xl mx-auto">
<div class="mb-8 md:mb-0">
<div class="font-title-md text-title-md text-primary mb-2 font-bold">Bite Sync</div>
<p class="text-on-surface-variant font-label-sm text-label-sm">© 2024 Bite Sync. Crafted for flavor.</p>
</div>
<div class="flex flex-wrap justify-center gap-8">
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors font-body-md text-body-md" href="#">About Us</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors font-body-md text-body-md" href="#">Contact</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors font-body-md text-body-md" href="#">Privacy Policy</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors font-body-md text-body-md" href="#">Terms of Service</a>
</div>
</div>
</footer>
<!-- BottomNavBar (Mobile Only) -->
<nav class="md:hidden fixed bottom-0 w-full z-50 flex justify-around items-center px-4 py-2 pb-safe bg-surface-container-highest dark:bg-surface-container-low shadow-[0_-4px_6px_-1px_rgba(92,64,51,0.1)] rounded-t-xl">
<a class="flex flex-col items-center justify-center text-on-surface-variant hover:bg-surface-variant active:scale-95 transition-all duration-200" href="UserHome">
<span class="material-symbols-outlined" data-icon="home">home</span>
<span class="font-label-sm text-label-sm">Home</span>
</a>
<a class="flex flex-col items-center justify-center bg-primary-container text-on-primary-container rounded-full px-4 py-1 active:scale-95 transition-all duration-200" href="#">
<span class="material-symbols-outlined" data-icon="restaurant_menu">restaurant_menu</span>
<span class="font-label-sm text-label-sm">Menu</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant hover:bg-surface-variant active:scale-95 transition-all duration-200" href="OrderHistory">
<span class="material-symbols-outlined" data-icon="receipt_long">receipt_long</span>
<span class="font-label-sm text-label-sm">Orders</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant hover:bg-surface-variant active:scale-95 transition-all duration-200" href="#">
<span class="material-symbols-outlined" data-icon="person">person</span>
<span class="font-label-sm text-label-sm">Profile</span>
</a>
</nav>
<script>
        // Micro-interaction for Add buttons
        document.querySelectorAll('form').forEach(form => {
            form.addEventListener('submit', function(e) {
                const button = this.querySelector('button[type="submit"]');
                if (button) {
                    const ripple = document.createElement('span');
                    ripple.className = 'absolute inset-0 bg-white/40 rounded-full animate-ping';
                    button.style.position = 'relative';
                    button.appendChild(ripple);
                    setTimeout(() => ripple.remove(), 600);
                }
            });
        });
    </script>
</body></html>
