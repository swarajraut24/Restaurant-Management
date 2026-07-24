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
<title>Gourmet Burgers | Bite Sync</title>
<script src="https://cdn.tailwindcss.comRs. plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2Rs. family=Plus+Jakarta+Sans:wght@400;600;700;800&family=Be+Vietnam+Pro:wght@400;500;600&family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
<style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
            vertical-align: middle;
        }
        .sauce-shadow {
            box-shadow: 0 10px 30px -5px rgba(92, 64, 51, 0.12), 0 4px 10px -5px rgba(92, 64, 51, 0.08);
        }
        .burger-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 20px 40px -10px rgba(92, 64, 51, 0.15);
        }
        .bg-mesh {
            background-color: #fff8f7;
            background-image: radial-gradient(at 0% 0%, rgba(255, 218, 214, 0.5) 0px, transparent 50%),
                              radial-gradient(at 100% 100%, rgba(250, 220, 216, 0.5) 0px, transparent 50%);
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
<body class="bg-mesh text-on-surface font-body-md min-h-screen pb-24 md:pb-0">
<!-- TopNavBar -->
<nav class="w-full top-0 sticky z-50 shadow-sm bg-surface dark:bg-surface-dim">
<div class="flex justify-between items-center px-gutter py-4 max-w-7xl mx-auto">
<a href="UserHome" class="font-display-xl text-[24px] text-primary dark:text-primary-fixed tracking-tight cursor-pointer font-bold">
    Bite Sync
</a>
<div class="hidden md:flex gap-8 items-center">
<a class="font-body-md text-body-md text-on-surface-variant dark:text-on-surface-variant hover:text-primary dark:hover:text-primary-fixed transition-colors" href="UserHome">Home</a>
<a class="font-body-md text-body-md text-primary dark:text-primary-fixed border-b-2 border-primary pb-1 transition-colors" href="#">Menu</a>
<a class="font-body-md text-body-md text-on-surface-variant dark:text-on-surface-variant hover:text-primary dark:hover:text-primary-fixed transition-colors" href="OrderHistory">Orders</a>
<a class="font-body-md text-body-md text-on-surface-variant dark:text-on-surface-variant hover:text-primary dark:hover:text-primary-fixed transition-colors" href="#">Profile</a>
</div>
<div class="flex items-center gap-4">
<a href="checkout.jsp" class="relative group cursor-pointer scale-95 active:scale-90 transition-transform">
<span class="material-symbols-outlined text-primary text-2xl">shopping_cart</span>
<% if (totalItems > 0) { %>
<span class="absolute -top-2 -right-2 bg-sauce-accent text-white text-[10px] font-bold w-4 h-4 rounded-full flex items-center justify-center"><%= totalItems %></span>
<% } %>
</a>
<div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white font-bold overflow-hidden border border-outline-variant">
    <%= (currentUser != null && currentUser.getUsername() != null) ? currentUser.getUsername().substring(0, Math.min(currentUser.getUsername().length(), 2)).toUpperCase() : "U" %>
</div>
</div>
</div>
</nav>
<main class="max-w-7xl mx-auto px-4 md:px-gutter py-8 md:py-12">
<!-- Hero Category Section -->
<header class="relative rounded-3xl overflow-hidden h-[400px] mb-section-gap sauce-shadow">
<div class="absolute inset-0">
<img class="w-full h-full object-cover" src="https://lh3.googleusercontent.com/aida-public/AB6AXuCC_3l312HRDfGrsCcWgwBgdiBijVdf5GV6qFt6DKouHWcl_erd8nz_gJV8N2hgjszFlEL6WHGriHw6xvELebDpY13UTkL7xajG2XryyYad_k3C0HIOOSHxSpG2K_e77dnsXVcPTSeoY2XlUaS3wxs-Qn-dAGyiZ6bHZWw3ZtjDp3tkfsF7MGUNTNAunxF-hHm_KK0d78ZSp5-6wWb5tS0n65V_C-lRLyHEfqHRPJDQrzCV52LVajg8EHX2E_-_89A-bhU"/>
<div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/30 to-transparent"></div>
</div>
<div class="absolute bottom-0 left-0 p-8 md:p-12 text-white">
<span class="inline-block bg-sauce-accent text-white px-4 py-1 rounded-lg text-label-sm font-label-sm uppercase mb-4">Chef's Special</span>
<h1 class="font-display-xl text-display-xl mb-2 tracking-tight">The Burger Haven</h1>
<p class="max-w-xl text-body-lg font-body-lg opacity-90">Experience the ultimate craft of gourmet assembly. From flame-grilled patties to artisan brioche, every bite is a journey through premium flavors.</p>
</div>
</header>
<!-- Menu Grid -->
<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
<%
    if (categoryItems != null && !categoryItems.isEmpty()) {
        for (int i = 0; i < categoryItems.size(); i++) {
            MenuItem item = categoryItems.get(i);
            String imgUrl = (item.getImageName() != null && !item.getImageName().isEmpty()) ? "images/" + item.getImageName() 
                            : "https://lh3.googleusercontent.com/aida-public/AB6AXuB4pD_kIkUFha57P2oBZiH2TweJuwaiLGBCPU8ykPFhz1YvWVJ_EtYw-XDnFzG8Ov2mDEUAkVh-iEu9bfEk6qbtq0gh_6PMtm8ulS3C73weY5a57CA5XQrNa9Wvt9CbmPARWdhxmqwkhxk2lZw7ekemavB35ep7Lcw9TqisciN-sDFzEszp46ILhMgGwT_U1DCsWxRgPvH4buBmcopSl55lKVuO_udkiF6rsWhQEOL44HvgppmLSXFnVQ";
            String desc = item.getDescription() != null ? item.getDescription() : "Premium gourmet burger.";
            String price = String.format("%.2f", item.getPrice());
%>
<div class="burger-card bg-surface-container-lowest rounded-2xl p-4 sauce-shadow transition-all duration-300 border border-outline-variant/30 flex flex-col group">
<div class="relative aspect-square rounded-xl overflow-hidden mb-4">
<img class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-500" src="<%= imgUrl %>" onerror="this.src='https://lh3.googleusercontent.com/aida-public/AB6AXuB4pD_kIkUFha57P2oBZiH2TweJuwaiLGBCPU8ykPFhz1YvWVJ_EtYw-XDnFzG8Ov2mDEUAkVh-iEu9bfEk6qbtq0gh_6PMtm8ulS3C73weY5a57CA5XQrNa9Wvt9CbmPARWdhxmqwkhxk2lZw7ekemavB35ep7Lcw9TqisciN-sDFzEszp46ILhMgGwT_U1DCsWxRgPvH4buBmcopSl55lKVuO_udkiF6rsWhQEOL44HvgppmLSXFnVQ'"/>
<% if (!item.isVeg()) { %>
<div class="absolute top-2 left-2 flex gap-1">
<span class="bg-error text-white text-[10px] px-2 py-0.5 rounded-full font-bold flex items-center gap-1">
<span class="material-symbols-outlined text-[12px]">local_fire_department</span> HOT
</span>
</div>
<% } else { %>
<div class="absolute top-2 left-2 flex gap-1">
<span class="bg-basil-green/90 text-white text-[10px] px-2 py-0.5 rounded-full font-bold">VEG</span>
</div>
<% } %>
</div>
<h3 class="font-title-md text-title-md text-on-surface mb-1 truncate pr-1" title="<%= item.getName() %>"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<p class="text-on-surface-variant text-sm mb-4 line-clamp-2 flex-grow"><%= desc %></p>
<div class="mt-auto flex items-center justify-between">
<span class="text-primary font-bold text-xl">Rs. <%= price %></span>
<% if (item.isAvailable()) { %>
<form action="Cartservlet" method="POST" class="m-0">
    <input type="hidden" name="action" value="ADD">
    <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
    <input type="hidden" name="redirect" value="CategoryMenu?category=burger">
    <button type="submit" class="bg-primary hover:bg-primary-container text-white w-10 h-10 rounded-full flex items-center justify-center transition-colors active:scale-90">
        <span class="material-symbols-outlined">add</span>
    </button>
</form>
<% } else { %>
    <button disabled class="bg-surface-variant text-on-surface-variant w-10 h-10 rounded-full flex items-center justify-center">
        <span class="material-symbols-outlined">close</span>
    </button>
<% } %>
</div>
</div>
<%
        }
    } else {
%>
    <div class="col-span-full py-16 text-center bg-surface-variant rounded-2xl border-2 border-dashed border-outline-variant">
        <span class="material-symbols-outlined text-[64px] text-on-surface-variant mb-4">lunch_dining</span>
        <h3 class="text-2xl font-bold text-on-surface mb-2">No Burgers found</h3>
        <p class="text-on-surface-variant">Check back soon for premium handcrafted burgers.</p>
    </div>
<%
    }
%>
</div>
</main>
<!-- BottomNavBar (Mobile Only) -->
<nav class="md:hidden fixed bottom-0 w-full z-50 flex justify-around items-center px-4 py-2 pb-safe bg-surface-container-highest dark:bg-surface-container-low shadow-[0_-4px_6px_-1px_rgba(92,64,51,0.1)] rounded-t-xl">
<a href="UserHome" class="flex flex-col items-center justify-center text-on-surface-variant py-2 w-full h-full">
<span class="material-symbols-outlined">home</span>
<span class="font-label-sm text-label-sm">Home</span>
</a>
<a href="#" class="flex flex-col items-center justify-center bg-primary-container text-on-primary-container rounded-full px-4 py-1">
<span class="material-symbols-outlined">restaurant_menu</span>
<span class="font-label-sm text-label-sm">Menu</span>
</a>
<a href="OrderHistory" class="flex flex-col items-center justify-center text-on-surface-variant py-2 w-full h-full">
<span class="material-symbols-outlined">receipt_long</span>
<span class="font-label-sm text-label-sm">Orders</span>
</a>
<a href="#" class="flex flex-col items-center justify-center text-on-surface-variant py-2 w-full h-full">
<span class="material-symbols-outlined">person</span>
<span class="font-label-sm text-label-sm">Profile</span>
</a>
</nav>
<!-- Footer -->
<footer class="w-full mt-section-gap bg-surface-container-highest dark:bg-surface-container-lowest">
<div class="flex flex-col md:flex-row justify-between items-center px-margin-desktop py-12 w-full max-w-7xl mx-auto">
<div class="mb-8 md:mb-0 text-center md:text-left">
<div class="font-title-md text-title-md text-primary mb-2 font-bold">Bite Sync</div>
<p class="text-on-surface-variant text-sm max-w-xs">Crafting unforgettable culinary moments, one gourmet order at a time.</p>
</div>
<div class="flex flex-wrap justify-center gap-8 mb-8 md:mb-0">
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors" href="#">About Us</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors" href="#">Contact</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors" href="#">Privacy Policy</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors" href="#">Terms of Service</a>
</div>
<div class="text-secondary dark:text-secondary-fixed text-center md:text-right">
<div class="flex gap-4 justify-center md:justify-end mb-4">
<span class="material-symbols-outlined cursor-pointer hover:text-primary transition-colors">face_nod</span>
<span class="material-symbols-outlined cursor-pointer hover:text-primary transition-colors">photo_camera</span>
<span class="material-symbols-outlined cursor-pointer hover:text-primary transition-colors">alternate_email</span>
</div>
<p class="font-body-md text-body-md">© 2024 Bite Sync. Crafted for flavor.</p>
</div>
</div>
</footer>
<script>
        // Micro-interactions for Add buttons
        document.querySelectorAll('form').forEach(form => {
            form.addEventListener('submit', function(e) {
                const btn = this.querySelector('button[type="submit"]');
                if(btn) {
                    const originalIcon = btn.innerHTML;
                    btn.innerHTML = '<span class="material-symbols-outlined">check</span>';
                    btn.classList.replace('bg-primary', 'bg-basil-green');
                    
                    setTimeout(() => {
                        btn.innerHTML = originalIcon;
                        btn.classList.replace('bg-basil-green', 'bg-primary');
                    }, 1500);
                }
            });
        });
    </script>
</body></html>
