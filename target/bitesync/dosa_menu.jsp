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
<html class="light" lang="en">
<head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Bite Sync | Dosa Delights</title>
<script src="https://cdn.tailwindcss.comRs. plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2Rs. family=Plus+Jakarta+Sans:wght@400;600;700;800&family=Be+Vietnam+Pro:wght@400;500;600;700&display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2Rs. family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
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
<style>
        body { background-color: #fff8f7; -webkit-font-smoothing: antialiased; }
        .sauce-shadow { box-shadow: 0 10px 30px -5px rgba(92, 64, 51, 0.15); }
        .card-hover:hover { transform: translateY(-4px); transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1); }
        .material-symbols-outlined { font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24; }
        .text-shadow-hero { text-shadow: 0 4px 12px rgba(0,0,0,0.5); }
    </style>
</head>
<body class="font-body-md text-on-surface">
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
<button class="material-symbols-outlined p-2 rounded-full hover:bg-surface-variant transition-colors relative">
                    shopping_cart
</button>
<% if (totalItems > 0) { %>
    <span class="absolute top-0 right-0 bg-primary text-white text-[10px] rounded-full w-4 h-4 flex items-center justify-center"><%= totalItems %></span>
<% } %>
</a>
<div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white font-bold overflow-hidden border-2 border-outline-variant">
    <%= (currentUser != null && currentUser.getUsername() != null) ? currentUser.getUsername().substring(0, Math.min(currentUser.getUsername().length(), 2)).toUpperCase() : "U" %>
</div>
</div>
</div>
</nav>
<main class="max-w-7xl mx-auto px-4 md:px-margin-desktop py-8 mb-24 md:mb-0">
<!-- Hero Section -->
<header class="relative rounded-3xl overflow-hidden mb-section-gap h-[400px] md:h-[500px]">
<div class="absolute inset-0 w-full h-full bg-cover bg-center" style="background-image: url('https://lh3.googleusercontent.com/aida-public/AB6AXuDJ1fDUYxvAwrS8Pn65_PPTTswwmODW4auBfulUpLOMEVtMrgsnKfMxEYk5PSaUBtnklqtuSHgQ78tiGkRywXZKbrlb9q_SbVpjJJgGP3TkqPW7ptFRXgNkv34r8xXbldcIP-NTI86Tc_D2rplyIaZHVdtziCFjZI4SbbfgxVy5jsd4sma7TwAiyftVDjJGJprDIeoLPF6N1ODLroBBdHCUxgg2o3TP48f9o1-g1XbVHW2B5QV_L4XTMfiC5jhlfWjsa-c')"></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/20 to-transparent"></div>
<div class="absolute bottom-0 left-0 p-8 md:p-12 text-white">
<nav class="flex items-center space-x-2 mb-4 font-label-sm text-label-sm uppercase tracking-wider text-surface-container-highest">
<span>Menu</span>
<span class="material-symbols-outlined text-sm">chevron_right</span>
<span>South Indian</span>
<span class="material-symbols-outlined text-sm">chevron_right</span>
<span class="text-white">Dosa Delights</span>
</nav>
<h1 class="font-display-xl text-display-xl md:text-[64px] mb-4 text-shadow-hero">The Art of Dosa</h1>
<p class="max-w-2xl font-body-lg text-body-lg opacity-90">Experience the crunch of golden, fermented rice crepes, served with steaming sambar and artisan chutneys. Our recipes span centuries of South Indian heritage.</p>
</div>
</header>
<!-- Category Content -->
<section class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-gutter">
<%
    if (categoryItems != null && !categoryItems.isEmpty()) {
        for (int i = 0; i < categoryItems.size(); i++) {
            MenuItem item = categoryItems.get(i);
            String imgUrl = (item.getImageName() != null && !item.getImageName().isEmpty()) ? "images/" + item.getImageName() 
                            : "https://lh3.googleusercontent.com/aida-public/AB6AXuCzlrpH5h91F5gRKPQ3DsJNGrjwEZ4Q0kAnpA8859-CCGOZbea2Vh5eA4EYqFnKWAAC1Omq8jIyQfuodCRoPjnrH7OqaUTeLZkiI_IaIs97IiqUTPtiak6ksulOMVdbcYkOKYfQQQGSJ09TcXIZR69NLGN79_ocZD4se4dKVHb6ATD-fZkWnf96ItK8WWQ81Ex-ITV35La1To6cIyx0e0hCkYTjWMrItTWaGN-GR8Nrxqyon-4ijuIwTQ";
            String desc = item.getDescription() != null ? item.getDescription() : "Authentic South Indian Dosa.";
            String price = String.format("%.2f", item.getPrice());
%>
<div class="bg-surface rounded-2xl overflow-hidden border border-outline-variant sauce-shadow card-hover flex flex-col">
<div class="h-48 relative overflow-hidden group">
<img class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110" src="<%= imgUrl %>" onerror="this.src='https://lh3.googleusercontent.com/aida-public/AB6AXuCzlrpH5h91F5gRKPQ3DsJNGrjwEZ4Q0kAnpA8859-CCGOZbea2Vh5eA4EYqFnKWAAC1Omq8jIyQfuodCRoPjnrH7OqaUTeLZkiI_IaIs97IiqUTPtiak6ksulOMVdbcYkOKYfQQQGSJ09TcXIZR69NLGN79_ocZD4se4dKVHb6ATD-fZkWnf96ItK8WWQ81Ex-ITV35La1To6cIyx0e0hCkYTjWMrItTWaGN-GR8Nrxqyon-4ijuIwTQ'"/>
<% if(item.isVeg()) { %>
<div class="absolute top-3 left-3 bg-basil-green text-white px-2 py-1 rounded text-[10px] font-bold flex items-center gap-1">
<span class="w-2 h-2 rounded-full bg-white"></span> VEG
</div>
<% } %>
<% if (i % 3 == 0) { %>
<div class="absolute top-3 right-3 bg-secondary-container text-on-secondary-container px-2 py-1 rounded text-[10px] font-bold">BEST SELLER</div>
<% } %>
</div>
<div class="p-5 flex-grow flex flex-col">
<div class="flex justify-between items-start mb-2">
<h3 class="font-title-md text-title-md text-charcoal-text truncate pr-2"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<span class="font-title-md text-title-md text-primary font-bold">Rs. <%= price %></span>
</div>
<p class="text-on-surface-variant font-body-md text-body-md mb-6 flex-grow line-clamp-3"><%= desc %></p>
<% if (item.isAvailable()) { %>
<form action="Cartservlet" method="POST" class="m-0 mt-auto">
    <input type="hidden" name="action" value="ADD">
    <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
    <input type="hidden" name="redirect" value="CategoryMenu?category=dosa">
    <button type="submit" class="w-full bg-primary text-white py-3 rounded-full font-label-sm text-label-sm hover:bg-primary-container transition-all active:scale-95 flex items-center justify-center gap-2">
        <span class="material-symbols-outlined text-lg">add</span>
        ADD TO CART
    </button>
</form>
<% } else { %>
    <button disabled class="w-full bg-surface-variant text-on-surface-variant py-3 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2 mt-auto">
        UNAVAILABLE
    </button>
<% } %>
</div>
</div>
<%
        }
    } else {
%>
    <div class="col-span-full py-16 text-center bg-surface-variant rounded-2xl border-2 border-dashed border-outline-variant">
        <span class="material-symbols-outlined text-[64px] text-on-surface-variant mb-4">restaurant_menu</span>
        <h3 class="text-2xl font-bold text-on-surface mb-2">No Dosas found</h3>
        <p class="text-on-surface-variant">Check back soon for authentic South Indian dosas.</p>
    </div>
<%
    }
%>
</section>
<!-- Recommendations / Bento Section -->
<section class="mt-section-gap mb-12">
<h2 class="font-headline-lg text-headline-lg mb-8 text-on-surface">Complete Your Meal</h2>
<div class="grid grid-cols-1 md:grid-cols-3 gap-6">
<div class="md:col-span-2 bg-tertiary-container rounded-3xl p-8 flex flex-col md:flex-row items-center gap-8 text-on-tertiary-container">
<div class="flex-1">
<h3 class="font-headline-lg text-headline-lg mb-2">The Filter Coffee Ritual</h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<p class="font-body-md text-body-md opacity-90 mb-6">Nothing pairs better with a hot dosa than our authentic, frothed South Indian Filter Coffee.</p>
<button class="bg-white text-tertiary-container px-6 py-3 rounded-full font-bold hover:bg-tertiary-fixed transition-colors">Add for Rs. 150.00</button>
</div>
<div class="w-48 h-48 rounded-2xl overflow-hidden shadow-xl rotate-3">
<img class="w-full h-full object-cover" data-alt="A close-up of a traditional South Indian filter coffee served in a brass 'dabarah' and tumbler set." src="https://lh3.googleusercontent.com/aida-public/AB6AXuByIPdy0A0jXS5qZOTHMQVO63RbqkM5McJ2l7vGT8ncis9SafIPYqzC3V5WSd46i7Cj5TmuWMOf5kkzIxPEmdAKkIujcqk0WHErwwutz0IC7p2f8Jcq7k9wiD1NxOmdG32ftj8AC71CbwMNAQrExA395xjCvhQkS5pCxkaYINFNiAeLxiHfo_s9jw95_G1D3k6juCpHXI2U7OWUsjXdy_8Ath-KXJ7-Th105jBZxyaTY67VSqe00YzbGA"/>
</div>
</div>
<div class="bg-surface-container-highest rounded-3xl p-8 flex flex-col justify-center items-center text-center">
<div class="w-20 h-20 bg-secondary rounded-full flex items-center justify-center text-white mb-4">
<span class="material-symbols-outlined text-4xl">local_offer</span>
</div>
<h3 class="font-title-md text-title-md text-on-surface mb-2">Dosa Bundle</h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<p class="font-body-md text-body-md text-on-surface-variant mb-6">Any 2 Dosas + 2 Coffees</p>
<span class="text-2xl font-bold text-primary mb-4">Rs. 800.00</span>
<button class="text-primary font-bold border-2 border-primary px-6 py-2 rounded-full hover:bg-primary hover:text-white transition-all">Select Deal</button>
</div>
</div>
</section>
</main>
<!-- Footer -->
<footer class="w-full mt-section-gap bg-surface-container-highest dark:bg-surface-container-lowest border-t border-outline/10">
<div class="flex flex-col md:flex-row justify-between items-center px-margin-desktop py-12 w-full max-w-7xl mx-auto">
<div class="mb-8 md:mb-0">
<div class="font-title-md text-title-md text-primary font-bold mb-2">Bite Sync</div>
<p class="text-on-surface-variant max-w-xs text-sm">Crafted for flavor. Delivered with love. Your ultimate culinary destination.</p>
</div>
<div class="flex flex-wrap justify-center gap-8">
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors" href="#">About Us</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors" href="#">Contact</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors" href="#">Privacy Policy</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors" href="#">Terms of Service</a>
</div>
<div class="mt-8 md:mt-0 text-on-surface-variant text-sm">
                © 2024 Bite Sync. Crafted for flavor.
            </div>
</div>
</footer>
<!-- BottomNavBar (Mobile Only) -->
<nav class="md:hidden fixed bottom-0 w-full z-50 rounded-t-xl shadow-[0_-4px_6px_-1px_rgba(92,64,51,0.1)] bg-surface-container-highest dark:bg-surface-container-low flex justify-around items-center px-4 py-2 pb-safe">
<a class="flex flex-col items-center justify-center text-on-surface-variant active:scale-95 transition-all duration-200" href="UserHome">
<span class="material-symbols-outlined">home</span>
<span class="font-label-sm text-label-sm">Home</span>
</a>
<a class="flex flex-col items-center justify-center bg-primary-container text-on-primary-container rounded-full px-4 py-1 active:scale-95 transition-all duration-200" href="#">
<span class="material-symbols-outlined">restaurant_menu</span>
<span class="font-label-sm text-label-sm">Menu</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant active:scale-95 transition-all duration-200" href="OrderHistory">
<span class="material-symbols-outlined">receipt_long</span>
<span class="font-label-sm text-label-sm">Orders</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant active:scale-95 transition-all duration-200" href="#">
<span class="material-symbols-outlined">person</span>
<span class="font-label-sm text-label-sm">Profile</span>
</a>
</nav>
<script>
        // Micro-interaction for Add buttons
        document.querySelectorAll('form').forEach(form => {
            form.addEventListener('submit', function(e) {
                const btn = this.querySelector('button[type="submit"]');
                if(btn) {
                    const originalContent = btn.innerHTML;
                    btn.innerHTML = '<span class="material-symbols-outlined text-lg">check</span> ADDED';
                    btn.classList.replace('bg-primary', 'bg-basil-green');
                    setTimeout(() => {
                        btn.innerHTML = originalContent;
                        btn.classList.replace('bg-basil-green', 'bg-primary');
                    }, 2000);
                }
            });
        });
    </script>
</body>
</html>
