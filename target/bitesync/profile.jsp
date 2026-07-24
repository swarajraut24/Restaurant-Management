<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
%>
<!DOCTYPE html><html lang="en" class="light"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover"><link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&family=Be+Vietnam+Pro:wght@400;600&family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=block" rel="stylesheet"><script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script><script id="tailwind-config">try{
      tailwind.config = {
        darkMode: "class",
        theme: {
          extend: {
            "colors": {
                "sauce-accent": "#E65100",
                "error": "#ba1a1a",
                "on-secondary-fixed-variant": "#653e00",
                "cream-surface": "#FFFBF5",
                "primary-container": "#d12b2b",
                "on-background": "#271716",
                "surface-container-low": "#fff0ef",
                "on-surface": "#271716",
                "tertiary": "#005c7d",
                "surface-container-high": "#ffe2de",
                "surface-container-lowest": "#ffffff",
                "surface-container": "#ffe9e6",
                "inverse-surface": "#3e2c2a",
                "secondary-fixed-dim": "#ffb95f",
                "error-container": "#ffdad6",
                "secondary-fixed": "#ffddb8",
                "on-secondary-fixed": "#2a1700",
                "primary": "#ad0916",
                "on-primary-fixed": "#410003",
                "inverse-on-surface": "#ffedea",
                "on-primary": "#ffffff",
                "tertiary-fixed-dim": "#7dd0fd",
                "charcoal-text": "#1A1A1A",
                "outline-variant": "#e4beb9",
                "on-surface-variant": "#5b403d",
                "secondary-container": "#fea619",
                "tertiary-container": "#00769f",
                "secondary": "#855300",
                "on-secondary-container": "#684000",
                "primary-fixed-dim": "#ffb4ac",
                "on-tertiary": "#ffffff",
                "on-primary-fixed-variant": "#93000e",
                "background": "#fff8f7",
                "surface": "#fff8f7",
                "surface-variant": "#fadcd8",
                "on-error": "#ffffff",
                "on-tertiary-container": "#e4f3ff",
                "on-secondary": "#ffffff",
                "on-tertiary-fixed": "#001e2c",
                "tertiary-fixed": "#c3e8ff",
                "on-tertiary-fixed-variant": "#004c68",
                "surface-dim": "#f1d3d0",
                "primary-fixed": "#ffdad6",
                "earth-brown": "#5C4033",
                "surface-tint": "#bb181e",
                "on-primary-container": "#ffedeb",
                "surface-bright": "#fff8f7",
                "on-error-container": "#93000a",
                "surface-container-highest": "#fadcd8",
                "inverse-primary": "#ffb4ac",
                "basil-green": "#436D2E",
                "outline": "#906f6c"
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
                "headline-lg-mobile": ["Plus Jakarta Sans"],
                "display-xl": ["Plus Jakarta Sans"],
                "body-md": ["Be Vietnam Pro"],
                "body-lg": ["Be Vietnam Pro"]
            }
          },
        },
      }
    }catch(_e){}</script><meta charset="utf-8"></head><body class="text-on-surface">
<!-- TopAppBar -->
<header class="fixed top-0 w-full z-50 shadow-sm bg-surface dark:bg-on-primary-container h-16 md:h-20">
<div class="flex justify-between items-center px-gutter w-full h-full max-w-screen-2xl mx-auto">
<a href="UserHome" class="font-headline-lg text-headline-lg font-bold text-primary dark:text-primary-fixed cursor-pointer">
                Bite Sync
</a>
<nav class="hidden md:flex items-center gap-8">
<a href="UserHome" class="font-label-sm text-label-sm text-on-surface-variant hover:text-primary transition-colors">Home</a>
<a href="CategoryMenu" class="font-label-sm text-label-sm text-on-surface-variant hover:text-primary transition-colors">Menu</a>
<a class="font-label-sm text-label-sm text-on-surface-variant hover:text-primary transition-colors" href="OrderHistory">Orders</a>
<a class="font-label-sm text-label-sm text-primary border-b-2 border-primary" href="profile.jsp">Profile</a>
</nav>
<div class="flex items-center gap-4">
<a href="checkout.jsp" class="material-symbols-outlined text-on-surface-variant hover:text-primary transition-colors">shopping_cart</a>
</div>
</div>
</header>
<main class="pt-24 pb-32 md:pt-32 px-margin-mobile md:px-margin-desktop max-w-screen-xl mx-auto">
<!-- Profile Header Section -->
<section class="mb-section-gap">
<div class="flex flex-col md:flex-row items-center gap-6 bg-surface-container-low p-8 rounded-xl sauce-shadow">

<div class="text-center md:text-left flex-grow">
<h1 class="font-display-xl text-display-xl text-on-surface mb-1"><%= currentUser.getFirstname() != null ? currentUser.getFirstname() : currentUser.getUsername() %> <%= currentUser.getLastname() != null ? currentUser.getLastname() : "" %></h1>
<p class="font-body-md text-body-md text-on-surface-variant flex items-center justify-center md:justify-start gap-2">
<span class="material-symbols-outlined text-sm">calendar_today</span>
                        Member Since <%= currentUser.getCreatedAt() != null ? new java.text.SimpleDateFormat("MMMM yyyy").format(currentUser.getCreatedAt()) : "Recently" %>
                    </p>
</div>
<div class="flex gap-3">
<a href="OrderHistory" class="bg-primary text-on-primary font-label-sm text-label-sm px-6 py-3 rounded-full hover:opacity-90 transition-opacity sauce-shadow">
                        Order History
                    </a>
</div>
</div>
</section>
<!-- Main Content Grid -->
<div class="grid grid-cols-1 lg:grid-cols-12 gap-8">
<!-- Left Column: Personal Info & Preferences -->
<div class="lg:col-span-7 space-y-8">
<!-- Personal Information -->
<form action="UpdateProfile" method="POST" class="bg-white p-8 rounded-xl border border-surface-container-high sauce-shadow">
<div class="flex justify-between items-center mb-6">
<h2 class="font-title-md text-title-md text-on-surface">Personal Information</h2>
<button type="submit" class="text-white bg-primary px-4 py-2 rounded-lg font-label-sm text-label-sm flex items-center gap-1 hover:bg-primary/90 transition-colors">
<span class="material-symbols-outlined text-sm">save</span> Save Changes
</button>
</div>
<div class="space-y-6">
<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
<div class="space-y-2">
<label class="font-label-sm text-label-sm text-on-surface-variant">First Name</label>
<input name="firstname" class="w-full bg-surface border border-outline-variant rounded-lg px-4 py-3 font-body-md text-body-md text-on-surface focus:border-primary focus:ring-1 focus:ring-primary outline-none" type="text" value="<%= currentUser.getFirstname() != null ? currentUser.getFirstname() : currentUser.getUsername() %>">
</div>
<div class="space-y-2">
<label class="font-label-sm text-label-sm text-on-surface-variant">Last Name</label>
<input name="lastname" class="w-full bg-surface border border-outline-variant rounded-lg px-4 py-3 font-body-md text-body-md text-on-surface focus:border-primary focus:ring-1 focus:ring-primary outline-none" type="text" value="<%= currentUser.getLastname() != null ? currentUser.getLastname() : "" %>">
</div>
<div class="space-y-2">
<label class="font-label-sm text-label-sm text-on-surface-variant">Phone Number</label>
<input name="phone" class="w-full bg-surface border border-outline-variant rounded-lg px-4 py-3 font-body-md text-body-md text-on-surface focus:border-primary focus:ring-1 focus:ring-primary outline-none" type="tel" value="<%= currentUser.getPhone() != null ? currentUser.getPhone() : "" %>">
</div>
<div class="space-y-2">
<label class="font-label-sm text-label-sm text-on-surface-variant">Email Address</label>
<input class="w-full bg-cream-surface border border-outline-variant rounded-lg px-4 py-3 font-body-md text-body-md text-on-surface cursor-not-allowed" readonly="" type="email" value="<%= currentUser.getEmailId() != null ? currentUser.getEmailId() : "" %>">
</div>
</div>
<% 
    String currentAddress = "";
    if (currentUser.getAddresses() != null && !currentUser.getAddresses().isEmpty()) {
        currentAddress = currentUser.getAddresses().get(0).getAddressLine();
    }
%>
<div class="space-y-2">
<label class="font-label-sm text-label-sm text-on-surface-variant">Primary Address</label>
<input name="address" class="w-full bg-surface border border-outline-variant rounded-lg px-4 py-3 font-body-md text-body-md text-on-surface focus:border-primary focus:ring-1 focus:ring-primary outline-none" type="text" value="<%= currentAddress %>">
</div>
</div>
</form>
<!-- Preferences -->
<div class="bg-white p-8 rounded-xl border border-surface-container-high sauce-shadow">
<h2 class="font-title-md text-title-md text-on-surface mb-6">Preferences</h2>
<div class="space-y-6">
<div class="flex items-center justify-between py-2">
<div>
<p class="font-body-lg text-body-lg text-on-surface">Push Notifications</p>
<p class="font-body-md text-body-md text-on-surface-variant">Get updates on your order status</p>
</div>
<div class="relative inline-block w-12 h-6 rounded-full bg-primary-container cursor-pointer">
<div class="absolute right-1 top-1 w-4 h-4 rounded-full bg-white transition-all"></div>
</div>
</div>
<div class="flex items-center justify-between py-2 border-t border-surface-variant">
<div>
<p class="font-body-lg text-body-lg text-on-surface">Marketing Emails</p>
<p class="font-body-md text-body-md text-on-surface-variant">Exclusive offers and seasonal menus</p>
</div>
<div class="relative inline-block w-12 h-6 rounded-full bg-surface-container-highest cursor-pointer">
<div class="absolute left-1 top-1 w-4 h-4 rounded-full bg-white transition-all"></div>
</div>
</div>
<div class="pt-4">
<p class="font-label-sm text-label-sm text-on-surface-variant mb-4 uppercase">Dietary Preferences</p>
<div class="flex flex-wrap gap-2">
<span class="bg-surface-container-high text-on-surface-variant px-4 py-2 rounded-full font-label-sm text-label-sm flex items-center gap-2">
<span class="material-symbols-outlined text-base">eco</span> Vegetarian
                                </span>
<span class="bg-surface-container-high text-on-surface-variant px-4 py-2 rounded-full font-label-sm text-label-sm flex items-center gap-2">
<span class="material-symbols-outlined text-base">block</span> Gluten-Free
                                </span>
<button class="border border-dashed border-outline text-primary px-4 py-2 rounded-full font-label-sm text-label-sm hover:bg-primary-container/10 transition-colors">
                                    + Add Tag
                                </button>
</div>
</div>
</div>
</div>
</div>
<!-- Right Column: Addresses & Payments -->
<div class="lg:col-span-5 space-y-8">
<!-- Saved Addresses -->
<div class="bg-white p-8 rounded-xl border border-surface-container-high sauce-shadow">
<div class="flex justify-between items-center mb-6">
<h2 class="font-title-md text-title-md text-on-surface">Saved Addresses</h2>
<button class="text-primary material-symbols-outlined hover:bg-primary-container/10 p-2 rounded-full transition-colors">add</button>
</div>
<div class="space-y-4">
<div class="flex items-start gap-4 p-4 rounded-lg border border-surface-container bg-surface-container-low card-lift">
<span class="material-symbols-outlined text-primary mt-1">home</span>
<div class="flex-grow">
<p class="font-body-lg text-body-lg text-on-surface font-semibold">Home</p>
<p class="font-body-md text-body-md text-on-surface-variant">123 Maple Avenue, Apt 4B, Springfield, IL 62704</p>
</div>
<button class="material-symbols-outlined text-on-surface-variant hover:text-primary">edit</button>
</div>
<div class="flex items-start gap-4 p-4 rounded-lg border border-surface-container card-lift">
<span class="material-symbols-outlined text-on-surface-variant mt-1">work</span>
<div class="flex-grow">
<p class="font-body-lg text-body-lg text-on-surface font-semibold">Office</p>
<p class="font-body-md text-body-md text-on-surface-variant">Financial Plaza, Floor 12, Chicago, IL 60601</p>
</div>
<button class="material-symbols-outlined text-on-surface-variant hover:text-primary">edit</button>
</div>
</div>
</div>
<!-- -->
<div class="bg-white p-8 rounded-xl border border-surface-container-high sauce-shadow">
<h2 class="font-title-md text-title-md text-on-surface mb-6">Payment Methods</h2>
<div class="space-y-4">
<div class="flex items-center gap-4 p-4 rounded-lg border border-surface-container card-lift">
<div class="w-12 h-8 bg-charcoal-text rounded flex items-center justify-center text-white font-bold italic text-xs">VISA</div>
<div class="flex-grow">
<p class="font-body-md text-body-md text-on-surface">Visa ending in 4242</p>
<p class="font-label-sm text-label-sm text-on-surface-variant">Expires 08/26</p>
</div>
<span class="bg-basil-green/10 text-basil-green px-2 py-0.5 rounded text-[10px] font-bold uppercase tracking-wider">Default</span>
</div>
<div class="flex items-center gap-4 p-4 rounded-lg border border-surface-container card-lift">
<div class="w-12 h-8 bg-black rounded flex items-center justify-center">
<span class="text-white text-[10px] font-bold">Apple Pay</span>
</div>
<div class="flex-grow">
<p class="font-body-md text-body-md text-on-surface">Apple Pay</p>
</div>
<button class="material-symbols-outlined text-on-surface-variant hover:text-error">delete</button>
</div>
<button class="w-full flex items-center justify-center gap-2 border border-dashed border-outline p-4 rounded-lg text-on-surface-variant font-label-sm text-label-sm hover:bg-surface-container-low transition-colors">
<span class="material-symbols-outlined">add_card</span> Add New Payment Method
                        </button>
</div>
</div>
<!-- Logout Button -->
<div class="pt-4">
<form action="LogoutServlet" method="POST" class="m-0">
    <button type="submit" class="w-full flex items-center justify-center gap-3 bg-error-container text-on-error-container py-4 rounded-xl font-title-md text-title-md hover:bg-error hover:text-on-error transition-all sauce-shadow group">
    <span class="material-symbols-outlined group-hover:animate-pulse">logout</span>
                            Logout from Account
    </button>
</form>
<p class="text-center mt-4 font-label-sm text-label-sm text-on-surface-variant">Version 2.4.1 (Build 120)</p>
</div>
</div>
</div>
</main>
<!-- BottomNavBar (Mobile Only) -->
<nav class="fixed bottom-0 left-0 w-full flex justify-around items-center px-4 py-2 pb-safe md:hidden bg-surface-container-low dark:bg-inverse-surface shadow-[0_-4px_12px_rgba(92,64,51,0.08)] z-50 rounded-t-xl">
<a class="flex flex-col items-center justify-center text-on-surface-variant" href="UserHome">
<span class="material-symbols-outlined">home</span>
<span class="font-label-sm text-label-sm">Home</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant" href="CategoryMenu">
<span class="material-symbols-outlined">restaurant_menu</span>
<span class="font-label-sm text-label-sm">Menu</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant" href="OrderHistory">
<span class="material-symbols-outlined">receipt_long</span>
<span class="font-label-sm text-label-sm">Orders</span>
</a>
<a class="flex flex-col items-center justify-center bg-primary-container text-on-primary-container rounded-full px-4 py-1 scale-95" href="profile.jsp">
<span class="material-symbols-outlined" style="font-variation-settings: 'FILL' 1;">person</span>
<span class="font-label-sm text-label-sm">Profile</span>
</a>
</nav>
<!-- Micro-interaction Scripts -->
<script>
        document.querySelectorAll('.card-lift').forEach(card => {
            card.addEventListener('mouseenter', () => {
                card.style.borderColor = 'var(--primary)';
            });
            card.addEventListener('mouseleave', () => {
                card.style.borderColor = 'var(--surface-container)';
            });
        });

        // Simple Toggle interaction for notification switches
        document.querySelectorAll('.relative.inline-block.w-12.h-6').forEach(toggle => {
            toggle.addEventListener('click', function() {
                const dot = this.querySelector('div');
                if (this.classList.contains('bg-primary-container')) {
                    this.classList.remove('bg-primary-container');
                    this.classList.add('bg-surface-container-highest');
                    dot.style.left = '4px';
                    dot.style.right = 'auto';
                } else {
                    this.classList.add('bg-primary-container');
                    this.classList.remove('bg-surface-container-highest');
                    dot.style.right = '4px';
                    dot.style.left = 'auto';
                }
            });
        });
    </script>

</body></html>
