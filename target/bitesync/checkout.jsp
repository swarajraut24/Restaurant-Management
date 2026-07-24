<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.project.Entities.Cartitem" %>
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

    List<Cartitem> cartList = (List<Cartitem>) session.getAttribute("Cart");
    double subtotal = 0.0;
    int totalItems = 0;
    if (cartList != null) {
        for (Cartitem cartItem : cartList) {
            MenuItem item = cartItem.getMenuitem();
            subtotal += item.getPrice() * cartItem.getQuantity();
            totalItems += cartItem.getQuantity();
        }
    }
    double deliveryFee = 0.0; // Free delivery logic can be customized
    double tax = subtotal * 0.08; // Example 8% tax
    double total = subtotal + deliveryFee + tax;
%>
<!DOCTYPE html>
<html class="light" lang="en">
<head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Checkout | Bite Sync</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&amp;family=Be+Vietnam+Pro:wght@400;500;600&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
            display: inline-block;
            line-height: 1;
            vertical-align: middle;
        }
        .sauce-shadow {
            box-shadow: 0 10px 30px -5px rgba(92, 64, 51, 0.12);
        }
        .card-hover:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 40px -8px rgba(92, 64, 51, 0.18);
        }
        body {
            background-color: #fff8f7; /* background token */
            color: #271716; /* on-background token */
            -webkit-font-smoothing: antialiased;
        }
    </style>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    "colors": {
                        "surface-variant": "#fadcd8",
                        "background": "#fff8f7",
                        "on-surface": "#271716",
                        "surface-dim": "#f1d3d0",
                        "basil-green": "#436D2E",
                        "surface-container-low": "#fff0ef",
                        "on-background": "#271716",
                        "on-tertiary-fixed-variant": "#004c68",
                        "on-secondary-fixed-variant": "#653e00",
                        "surface-container-lowest": "#ffffff",
                        "on-primary-fixed-variant": "#93000e",
                        "surface-bright": "#fff8f7",
                        "surface-container": "#ffe9e6",
                        "secondary-container": "#fea619",
                        "error-container": "#ffdad6",
                        "earth-brown": "#5C4033",
                        "secondary-fixed": "#ffddb8",
                        "on-tertiary": "#ffffff",
                        "inverse-primary": "#ffb4ac",
                        "on-primary-container": "#ffedeb",
                        "error": "#ba1a1a",
                        "charcoal-text": "#1A1A1A",
                        "on-surface-variant": "#5b403d",
                        "on-tertiary-fixed": "#001e2c",
                        "primary-container": "#d12b2b",
                        "cream-surface": "#FFFBF5",
                        "on-secondary": "#ffffff",
                        "tertiary-container": "#00769f",
                        "primary-fixed": "#ffdad6",
                        "outline-variant": "#e4beb9",
                        "on-primary": "#ffffff",
                        "on-tertiary-container": "#e4f3ff",
                        "surface-tint": "#bb181e",
                        "on-primary-fixed": "#410003",
                        "primary": "#ad0916",
                        "outline": "#906f6c",
                        "on-error": "#ffffff",
                        "primary-fixed-dim": "#ffb4ac",
                        "surface-container-highest": "#fadcd8",
                        "sauce-accent": "#E65100",
                        "secondary-fixed-dim": "#ffb95f",
                        "surface": "#fff8f7",
                        "inverse-on-surface": "#ffedea",
                        "tertiary-fixed-dim": "#7dd0fd",
                        "tertiary-fixed": "#c3e8ff",
                        "surface-container-high": "#ffe2de",
                        "inverse-surface": "#3e2c2a",
                        "on-secondary-fixed": "#2a1700",
                        "tertiary": "#005c7d",
                        "secondary": "#855300",
                        "on-error-container": "#93000a",
                        "on-secondary-container": "#684000"
                    },
                    "borderRadius": {
                        "DEFAULT": "0.25rem",
                        "lg": "0.5rem",
                        "xl": "0.75rem",
                        "full": "9999px"
                    },
                    "spacing": {
                        "margin-mobile": "16px",
                        "margin-desktop": "64px",
                        "gutter": "24px",
                        "unit": "4px",
                        "section-gap": "48px"
                    },
                    "fontFamily": {
                        "label-sm": ["Be Vietnam Pro"],
                        "headline-lg": ["Plus Jakarta Sans"],
                        "body-md": ["Be Vietnam Pro"],
                        "display-xl": ["Plus Jakarta Sans"],
                        "body-lg": ["Be Vietnam Pro"],
                        "title-md": ["Plus Jakarta Sans"],
                        "headline-lg-mobile": ["Plus Jakarta Sans"]
                    },
                    "fontSize": {
                        "label-sm": ["13px", {"lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "600"}],
                        "headline-lg": ["32px", {"lineHeight": "40px", "fontWeight": "700"}],
                        "body-md": ["16px", {"lineHeight": "24px", "fontWeight": "400"}],
                        "display-xl": ["48px", {"lineHeight": "56px", "letterSpacing": "-0.02em", "fontWeight": "800"}],
                        "body-lg": ["18px", {"lineHeight": "28px", "fontWeight": "400"}],
                        "title-md": ["20px", {"lineHeight": "28px", "fontWeight": "600"}],
                        "headline-lg-mobile": ["28px", {"lineHeight": "34px", "fontWeight": "700"}]
                    }
                },
            },
        }
    </script>
</head>
<body class="font-body-md text-body-md bg-background overflow-x-hidden">
<!-- TopAppBar -->
<header class="fixed top-0 w-full z-50 shadow-sm bg-surface h-16 md:h-20">
<div class="flex justify-between items-center px-gutter w-full h-full max-w-screen-2xl mx-auto">
<div class="flex items-center gap-8">
<h1 class="font-headline-lg text-headline-lg font-bold text-primary">Bite Sync</h1>
<nav class="hidden md:flex gap-6">
<a class="font-label-sm text-label-sm text-on-surface-variant hover:text-primary transition-colors" href="UserHome">Home</a>
<a class="font-label-sm text-label-sm text-on-surface-variant hover:text-primary transition-colors" href="#">Menu</a>
<a class="font-label-sm text-label-sm text-on-surface-variant hover:text-primary transition-colors" href="OrderHistory">Orders</a>
</nav>
</div>
<div class="flex items-center gap-4">
<button class="p-2 text-on-surface-variant hover:text-primary transition-colors relative">
<span class="material-symbols-outlined">shopping_cart</span>
<% if (totalItems > 0) { %>
    <span class="absolute top-1 right-1 w-4 h-4 bg-primary text-white text-[10px] flex items-center justify-center rounded-full"><%= totalItems %></span>
<% } %>
</button>
<div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white font-bold overflow-hidden border-2 border-primary-container">
    <%= (currentUser != null && currentUser.getUsername() != null) ? currentUser.getUsername().substring(0, Math.min(currentUser.getUsername().length(), 2)).toUpperCase() : "U" %>
</div>
</div>
</div>
</header>
<main class="pt-24 md:pt-32 pb-20 px-margin-mobile md:px-margin-desktop max-w-screen-2xl mx-auto">
<!-- Back Link -->
<a class="inline-flex items-center gap-2 mb-8 text-primary font-label-sm text-label-sm hover:translate-x-[-4px] transition-transform" href="UserHome">
<span class="material-symbols-outlined">arrow_back</span>
            Back to Menu
        </a>
<div class="grid grid-cols-1 lg:grid-cols-12 gap-gutter items-start">

<!-- Left Column: Checkout Details -->
<div class="lg:col-span-8 space-y-section-gap">
<% if (cartList == null || cartList.isEmpty()) { %>
    <div class="bg-surface-container rounded-xl p-12 text-center border-2 border-dashed border-outline-variant">
        <span class="material-symbols-outlined text-[64px] text-outline mb-4">shopping_cart</span>
        <h2 class="font-headline-lg text-headline-lg text-on-surface mb-2">Your cart is empty</h2>
        <p class="text-on-surface-variant mb-6">Looks like you haven't added any artisanal items yet.</p>
        <a href="UserHome" class="inline-block bg-primary text-white px-6 py-3 rounded-full font-bold shadow hover:bg-primary-container transition-colors">Browse Menu</a>
    </div>
<% } else { %>
<!-- Delivery Address Section -->
<section>
<div class="flex justify-between items-end mb-6">
<h2 class="font-headline-lg text-headline-lg text-on-surface">Delivery Address</h2>
<button class="text-primary font-label-sm text-label-sm border-b border-primary">Add New</button>
</div>
<div class="grid grid-cols-1 md:grid-cols-2 gap-4">
<!-- Active Address Card -->
<div class="p-6 rounded-xl bg-surface-container border-2 border-primary sauce-shadow relative cursor-pointer">
<span class="material-symbols-outlined absolute top-4 right-4 text-primary" style="font-variation-settings: 'FILL' 1;">check_circle</span>
<div class="flex items-center gap-3 mb-3">
<span class="material-symbols-outlined text-primary">person</span>
<span class="font-title-md text-title-md text-on-surface"><%= (currentUser != null && currentUser.getUsername() != null) ? currentUser.getUsername() : "Customer" %></span>
</div>
<% 
    String displayAddress = "Please update your address in profile.";
    if (currentUser.getAddresses() != null && !currentUser.getAddresses().isEmpty()) {
        com.project.Entities.Address firstAddress = currentUser.getAddresses().get(0);
        displayAddress = firstAddress.getAddressLine() + ", " + firstAddress.getCity(); // Assuming standard address fields, fallback to full string if complex
    }
%>
<p class="text-on-surface-variant"><%= displayAddress %></p>
<p class="mt-2 text-on-surface-variant font-semibold"><%= currentUser.getPhone() != null ? currentUser.getPhone() : "Add phone number" %></p>
</div>
</div>
</section>

<!-- Delivery Time Section -->
<section>
<h2 class="font-headline-lg text-headline-lg text-on-surface mb-6">Delivery Time</h2>
<div class="flex flex-wrap gap-4">
<button class="px-6 py-4 rounded-xl bg-surface-container border-2 border-primary flex flex-col items-start gap-1">
<span class="font-label-sm text-label-sm text-primary uppercase">As soon as possible</span>
<span class="text-on-surface font-semibold">25 - 35 mins</span>
</button>
<button class="px-6 py-4 rounded-xl bg-surface border border-outline-variant flex flex-col items-start gap-1 hover:border-primary transition-colors">
<span class="font-label-sm text-label-sm text-on-surface-variant uppercase">Schedule for later</span>
<span class="text-on-surface font-semibold">Select Time</span>
</button>
</div>
</section>

<!-- Payment Method Section -->
<section>
<h2 class="font-headline-lg text-headline-lg text-on-surface mb-6">Payment Method</h2>
<div class="space-y-4">
<!-- Cash on Delivery Pattern -->
<div class="p-5 rounded-xl border border-primary bg-surface-container sauce-shadow flex items-center justify-between group cursor-pointer payment-option">
<div class="flex items-center gap-4">
<div class="w-12 h-8 bg-basil-green rounded flex items-center justify-center text-white">
<span class="material-symbols-outlined text-sm">payments</span>
</div>
<div>
<p class="text-on-surface font-semibold">Cash on Delivery</p>
<p class="text-on-surface-variant text-sm">Pay when food arrives</p>
</div>
</div>
<div class="w-6 h-6 rounded-full border-2 border-primary flex items-center justify-center">
<div class="w-3 h-3 rounded-full bg-primary"></div>
</div>
</div>

<!-- Card Pattern -->
<div class="p-5 rounded-xl border border-outline-variant bg-surface flex items-center justify-between group hover:border-primary transition-colors cursor-pointer payment-option">
<div class="flex items-center gap-4">
<div class="w-12 h-8 bg-inverse-surface rounded flex items-center justify-center text-white text-[10px] font-bold">CARD</div>
<div>
<p class="text-on-surface font-semibold">Credit / Debit Card</p>
<p class="text-on-surface-variant text-sm">Pay securely online</p>
</div>
</div>
<div class="w-6 h-6 rounded-full border-2 border-outline-variant"></div>
</div>
</div>
</section>
<% } %>
</div>

<!-- Right Column: Order Summary (Sticky Sidebar) -->
<aside class="lg:col-span-4 sticky top-28">
<div class="bg-surface-container-low rounded-2xl p-6 sauce-shadow border border-surface-variant">
<h3 class="font-headline-lg text-title-md text-on-surface mb-6">Order Summary</h3>
<!-- Item List -->
<div class="space-y-6 mb-8 max-h-[40vh] overflow-y-auto pr-2">
<% 
    if (cartList != null && !cartList.isEmpty()) { 
        for (Cartitem cartItem : cartList) {
            MenuItem item = cartItem.getMenuitem();
            String imgUrl = (item.getImageName() != null && !item.getImageName().isEmpty()) 
                            ? "images/" + item.getImageName() 
                            : "images/default_food.jpg";
%>
<div class="flex gap-4 items-center">
<div class="w-16 h-16 rounded-lg overflow-hidden flex-shrink-0">
<img class="w-full h-full object-cover" src="<%= imgUrl %>" onerror="this.src='images/default_food.jpg'"/>
</div>
<div class="flex-grow">
<div class="flex justify-between">
<p class="font-semibold text-on-surface"><%= item.getName() %></p>
<p class="text-on-surface">Rs. <%= String.format("%.2f", item.getPrice() * cartItem.getQuantity()) %></p>
</div>
<div class="flex justify-between items-center mt-1">
    <p class="text-on-surface-variant text-sm"><%= cartItem.getQuantity() %>Rs. <%= String.format("%.2f", item.getPrice()) %></p>
    <div class="flex gap-2">
        <a href="Cartservlet?action=UPDATE&itemid=<%= item.getItemId() %>&quantity=<%= cartItem.getQuantity() - 1 %>" class="w-6 h-6 rounded bg-surface border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-variant transition-colors"><span class="material-symbols-outlined text-[16px]">remove</span></a>
        <a href="Cartservlet?action=ADD&itemid=<%= item.getItemId() %>" class="w-6 h-6 rounded bg-surface border border-outline-variant flex items-center justify-center text-on-surface hover:bg-surface-variant transition-colors"><span class="material-symbols-outlined text-[16px]">add</span></a>
    </div>
</div>
</div>
</div>
<% 
        }
    } else {
%>
    <p class="text-on-surface-variant text-sm italic">No items to summarize.</p>
<% } %>
</div>
<!-- Receipt Detail -->
<div class="space-y-3 pt-6 border-t border-outline-variant">
<div class="flex justify-between text-on-surface-variant">
<span>Subtotal</span>
<span>Rs. <%= String.format("%.2f", subtotal) %></span>
</div>
<div class="flex justify-between text-on-surface-variant">
<span>Delivery Fee</span>
<span class="text-basil-green font-semibold">Free</span>
</div>
<div class="flex justify-between text-on-surface-variant">
<span>Taxes &amp; Service</span>
<span>Rs. <%= String.format("%.2f", tax) %></span>
</div>
<div class="flex justify-between pt-4 text-on-surface font-bold text-lg">
<span>Total</span>
<span>Rs. <%= String.format("%.2f", total) %></span>
</div>
</div>
<!-- Call to Action -->
<form action="Orderservlet" method="POST">
    <input type="hidden" name="ordertype" value="DELIVERY" />
    <input type="hidden" name="paymentmode" id="paymentmode" value="COD" />
    <button type="submit" <%= (cartList == null || cartList.isEmpty()) ? "disabled" : "" %> class="w-full mt-8 bg-primary text-on-primary py-4 rounded-full font-bold text-lg shadow-lg hover:bg-primary-container transition-all active:scale-95 disabled:bg-outline-variant disabled:text-on-surface-variant disabled:active:scale-100 disabled:hover:shadow-none place-order-btn">
        Place Order
    </button>
</form>
<p class="text-center text-on-surface-variant text-[12px] mt-4 px-4">
    By placing your order, you agree to our <a class="underline" href="#">Terms of Service</a> and <a class="underline" href="#">Privacy Policy</a>.
</p>
</div>
<!-- Loyalty Point Promo -->
<% if (subtotal > 0) { %>
<div class="mt-4 p-4 rounded-xl bg-secondary-container bg-opacity-10 border border-secondary-container flex items-center gap-3">
<span class="material-symbols-outlined text-secondary" style="font-variation-settings: 'FILL' 1;">stars</span>
<p class="text-on-secondary-container text-sm font-medium">You'll earn <span class="font-bold"><%= (int)(total * 10) %> points</span> with this order!</p>
</div>
<% } %>
</aside>
</div>
</main>
<!-- BottomNavBar (Mobile Only) -->
<nav class="md:hidden fixed bottom-0 left-0 w-full flex justify-around items-center px-4 py-2 pb-safe bg-surface-container-low z-50 rounded-t-xl shadow-lg border-t border-outline-variant">
<a class="flex flex-col items-center justify-center text-on-surface-variant" href="UserHome">
<span class="material-symbols-outlined">home</span>
<span class="font-label-sm text-label-sm">Home</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant" href="#">
<span class="material-symbols-outlined">restaurant_menu</span>
<span class="font-label-sm text-label-sm">Menu</span>
</a>
<a class="flex flex-col items-center justify-center bg-primary-container text-on-primary-container rounded-full px-4 py-1 scale-95" href="#">
<span class="material-symbols-outlined">shopping_cart</span>
<span class="font-label-sm text-label-sm">Checkout</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant" href="OrderHistory">
<span class="material-symbols-outlined">person</span>
<span class="font-label-sm text-label-sm">Profile</span>
</a>
</nav>
<script>
        // Simple interaction logic for selection states
        document.querySelectorAll('.payment-option').forEach(card => {
            card.addEventListener('click', function() {
                const parent = this.parentElement;
                parent.querySelectorAll('.border-primary').forEach(el => {
                    el.classList.remove('border-primary', 'bg-surface-container', 'sauce-shadow');
                    el.classList.add('border-outline-variant', 'bg-surface');
                    const dot = el.querySelector('.w-3.h-3.bg-primary');
                    if(dot) dot.remove();
                    el.querySelector('.rounded-full.border-2').classList.remove('border-primary');
                    el.querySelector('.rounded-full.border-2').classList.add('border-outline-variant');
                });
                this.classList.add('border-primary', 'bg-surface-container', 'sauce-shadow');
                this.classList.remove('border-outline-variant', 'bg-surface');
                this.querySelector('.rounded-full.border-2').classList.remove('border-outline-variant');
                this.querySelector('.rounded-full.border-2').classList.add('border-primary');
                this.querySelector('.rounded-full.border-2').innerHTML = '<div class="w-3 h-3 rounded-full bg-primary"></div>';
                
                // Update hidden input based on selection
                if(this.innerText.includes('Cash on Delivery')) {
                    document.getElementById('paymentmode').value = 'COD';
                } else {
                    document.getElementById('paymentmode').value = 'ONLINE';
                }
            });
        });

        // Add to cart click feedback
        const placeOrderBtn = document.querySelector('.place-order-btn');
        if (placeOrderBtn && !placeOrderBtn.disabled) {
            placeOrderBtn.parentElement.addEventListener('submit', (e) => {
                // Don't prevent default, let the form submit to the servlet
                placeOrderBtn.innerText = "Processing...";
                placeOrderBtn.classList.add('opacity-80');
                // The page will redirect immediately anyway
            });
        }
    </script>
</body></html>
