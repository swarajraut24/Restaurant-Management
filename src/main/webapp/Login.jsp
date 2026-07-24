<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Redirect if already logged in
    if (session.getAttribute("Currentuser") != null) {
        response.sendRedirect("UserHome");
        return;
    }

    String message = (String) session.getAttribute("message");
    String messageType = (String) session.getAttribute("messageType");
    
    // Support URL error parameters from Loginservlet
    String errorParam = request.getParameter("error");
    if ("invalid_credentials".equals(errorParam)) {
        message = "Invalid email or password.";
        messageType = "error";
    } else if ("empty_fields".equals(errorParam)) {
        message = "Please fill in all fields.";
        messageType = "error";
    } else if ("authentication_fault".equals(errorParam)) {
        message = "Authentication error. Please try again.";
        messageType = "error";
    }

    if (message != null && session.getAttribute("message") != null) {
        session.removeAttribute("message");
        session.removeAttribute("messageType");
    }
%>
<!DOCTYPE html>
<html class="light" lang="en">
<head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Login | Bite Sync Partner Portal</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&amp;family=Be+Vietnam+Pro:wght@400;600&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
        .sauce-shadow {
            box-shadow: 0 10px 25px -5px rgba(92, 64, 51, 0.1), 0 8px 10px -6px rgba(92, 64, 51, 0.1);
        }
        .input-focus-ring:focus {
            outline: none;
            border-color: #ad0916;
            box-shadow: 0 0 0 3px rgba(173, 9, 22, 0.1);
        }
        .image-zoom-hover:hover img {
            transform: scale(1.05);
        }
    </style>
<script id="tailwind-config">
        tailwind.config = {
          darkMode: "class",
          theme: {
            extend: {
              "colors": {
                      "on-primary-fixed": "#410003",
                      "earth-brown": "#5C4033",
                      "on-primary": "#ffffff",
                      "surface-bright": "#fff8f7",
                      "surface-container": "#ffe9e6",
                      "on-surface": "#271716",
                      "surface-container-high": "#ffe2de",
                      "basil-green": "#436D2E",
                      "secondary-container": "#fea619",
                      "surface-dim": "#f1d3d0",
                      "primary-fixed-dim": "#ffb4ac",
                      "inverse-surface": "#3e2c2a",
                      "outline-variant": "#e4beb9",
                      "on-secondary-fixed": "#2a1700",
                      "background": "#fff8f7",
                      "tertiary-fixed-dim": "#7dd0fd",
                      "on-tertiary-fixed-variant": "#004c68",
                      "tertiary-fixed": "#c3e8ff",
                      "charcoal-text": "#1A1A1A",
                      "primary": "#ad0916",
                      "secondary-fixed-dim": "#ffb95f",
                      "surface": "#fff8f7",
                      "tertiary": "#005c7d",
                      "on-primary-container": "#ffedeb",
                      "on-secondary-fixed-variant": "#653e00",
                      "tertiary-container": "#00769f",
                      "on-error-container": "#93000a",
                      "primary-container": "#d12b2b",
                      "error-container": "#ffdad6",
                      "on-tertiary-fixed": "#001e2c",
                      "error": "#ba1a1a",
                      "inverse-on-surface": "#ffedea",
                      "secondary-fixed": "#ffddb8",
                      "on-primary-fixed-variant": "#93000e",
                      "inverse-primary": "#ffb4ac",
                      "surface-variant": "#fadcd8",
                      "on-tertiary": "#ffffff",
                      "cream-surface": "#FFFBF5",
                      "surface-tint": "#bb181e",
                      "on-secondary": "#ffffff",
                      "surface-container-highest": "#fadcd8",
                      "secondary": "#855300",
                      "on-secondary-container": "#684000",
                      "primary-fixed": "#ffdad6",
                      "on-tertiary-container": "#e4f3ff",
                      "sauce-accent": "#E65100",
                      "surface-container-lowest": "#ffffff",
                      "on-background": "#271716",
                      "outline": "#906f6c",
                      "on-error": "#ffffff",
                      "surface-container-low": "#fff0ef",
                      "on-surface-variant": "#5b403d"
              },
              "borderRadius": {
                      "DEFAULT": "0.25rem",
                      "lg": "0.5rem",
                      "xl": "0.75rem",
                      "full": "9999px"
              },
              "spacing": {
                      "margin-mobile": "16px",
                      "gutter": "24px",
                      "section-gap": "48px",
                      "unit": "4px",
                      "margin-desktop": "64px"
              },
              "fontFamily": {
                      "label-sm": ["Be Vietnam Pro"],
                      "body-md": ["Be Vietnam Pro"],
                      "title-md": ["Plus Jakarta Sans"],
                      "headline-lg": ["Plus Jakarta Sans"],
                      "display-xl": ["Plus Jakarta Sans"],
                      "headline-lg-mobile": ["Plus Jakarta Sans"],
                      "body-lg": ["Be Vietnam Pro"]
              },
              "fontSize": {
                      "label-sm": ["13px", {"lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "600"}],
                      "body-md": ["16px", {"lineHeight": "24px", "fontWeight": "400"}],
                      "title-md": ["20px", {"lineHeight": "28px", "fontWeight": "600"}],
                      "headline-lg": ["32px", {"lineHeight": "40px", "fontWeight": "700"}],
                      "display-xl": ["48px", {"lineHeight": "56px", "letterSpacing": "-0.02em", "fontWeight": "800"}],
                      "headline-lg-mobile": ["28px", {"lineHeight": "34px", "fontWeight": "700"}],
                      "body-lg": ["18px", {"lineHeight": "28px", "fontWeight": "400"}]
              }
            },
          },
        }
    </script>
</head>
<body class="bg-cream-surface text-on-surface font-body-md overflow-x-hidden">
<main class="min-h-screen flex flex-col md:flex-row">
<!-- Left Section: Visual Brand Experience -->
<div class="hidden md:flex md:w-1/2 relative bg-earth-brown overflow-hidden">
<!-- Background Image -->
<div class="absolute inset-0 z-0">
<img alt="Artisanal wood-fired pizza with bubbling mozzarella and fresh basil" class="w-full h-full object-cover transition-transform duration-[20s] ease-linear hover:scale-110" src="https://lh3.googleusercontent.com/aida-public/AB6AXuC3LEigY6YDakwmJwdiig4fBMvq7KWP28i8v2AsBNhZh58BLvLh_lSaE4DMcKLaqi_P9BXetf_03RI8YMG743qGSdc8QX1afo3_Xk7OB0qsDgPuOCmitfMAMqaVbhJOQ3C2TubplI4fKGLrz7MejE1zEg8_CmzWfRBoLYrYxKwYltqtT0SHC7lo74mFYzrzymPRsYKfAYHU76q_8qNKojkYzcLbCLpDRZRVdv2To9VIDhIL_z3Kr4DrwIB4ceNAFL74bxw"/>
<div class="absolute inset-0 bg-gradient-to-r from-on-surface/40 to-transparent"></div>
</div>
<!-- Content Overlay -->
<div class="relative z-10 p-margin-desktop flex flex-col justify-between h-full w-full">
<div>
<h1 class="font-display-xl text-display-xl text-white drop-shadow-lg max-w-md">
                        Bite Sync
                    </h1>
<p class="font-title-md text-title-md text-white/90 mt-4 max-w-sm">
                        Empowering culinary masters to reach more tables, effortlessly.
                    </p>
</div>
<div class="space-y-6">
<div class="bg-white/10 backdrop-blur-md p-6 rounded-xl border border-white/20 max-w-sm sauce-shadow">
<span class="material-symbols-outlined text-secondary-fixed text-4xl mb-3">star_rate</span>
<p class="text-white font-body-lg italic">
                            "The Partner Portal has transformed our kitchen efficiency. Tracking orders feels as natural as plating a dish."
                        </p>
<p class="text-secondary-fixed font-label-sm mt-4 tracking-wider">— CHEF MARCO, TRATTORIA BELLA</p>
</div>
<div class="flex items-center gap-4 text-white/70 font-label-sm">
<div class="flex -space-x-2">
<div class="w-8 h-8 rounded-full border-2 border-white bg-surface-dim"></div>
<div class="w-8 h-8 rounded-full border-2 border-white bg-primary"></div>
<div class="w-8 h-8 rounded-full border-2 border-white bg-basil-green"></div>
</div>
<span>Join 500+ local restaurant partners</span>
</div>
</div>
</div>
</div>
<!-- Right Section: Secure Login Flow -->
<div class="w-full md:w-1/2 flex items-center justify-center p-6 md:p-margin-desktop bg-surface-container-lowest">
<div class="w-full max-w-md space-y-8 animate-in fade-in slide-in-from-bottom-4 duration-700">
<!-- Mobile Branding (Only visible on small screens) -->
<div class="md:hidden text-center mb-8">
<h1 class="font-display-xl text-headline-lg-mobile text-primary font-extrabold">Bite Sync</h1>
<p class="font-body-md text-on-surface-variant mt-2">Partner Portal</p>
</div>
<div class="space-y-2">
<h2 class="font-headline-lg text-headline-lg text-on-surface">Welcome Back</h2>
<p class="text-on-surface-variant font-body-md">Please enter your restaurant credentials to manage your menu and orders.</p>
</div>

<% if (message != null) { %>
    <div class="p-4 mb-4 text-sm rounded-lg <%= "error".equals(messageType) ? "bg-red-50 text-red-800" : "bg-green-50 text-green-800" %>" role="alert">
        <span class="font-medium"><%= message %></span>
    </div>
<% } %>

<!-- Login Form -->
<form class="space-y-6" action="Loginservlet" method="POST">
<!-- Email Field -->
<div class="space-y-1.5">
<label class="font-label-sm text-label-sm text-earth-brown uppercase tracking-wider" for="email">Email Address</label>
<div class="relative group">
<span class="material-symbols-outlined absolute left-4 top-1/2 -translate-y-1/2 text-outline group-focus-within:text-primary transition-colors">mail</span>
<input class="w-full pl-12 pr-4 py-3.5 bg-white border border-outline-variant rounded-xl font-body-md text-on-surface placeholder:text-outline input-focus-ring transition-all" id="email" name="login" placeholder="chef@restaurant.com" type="email" required/>
</div>
</div>
<!-- Password Field -->
<div class="space-y-1.5">
<div class="flex justify-between items-center">
<label class="font-label-sm text-label-sm text-earth-brown uppercase tracking-wider" for="password">Password</label>
<a class="text-primary font-label-sm hover:underline transition-all" href="#">Forgot Password?</a>
</div>
<div class="relative group">
<span class="material-symbols-outlined absolute left-4 top-1/2 -translate-y-1/2 text-outline group-focus-within:text-primary transition-colors">lock</span>
<input class="w-full pl-12 pr-12 py-3.5 bg-white border border-outline-variant rounded-xl font-body-md text-on-surface placeholder:text-outline input-focus-ring transition-all" id="password" name="password" placeholder="••••••••" type="password" required/>
<button id="togglePassword" class="absolute right-4 top-1/2 -translate-y-1/2 text-outline hover:text-on-surface transition-colors" type="button">
<span id="eyeIcon" class="material-symbols-outlined">visibility</span>
</button>
</div>
</div>
<!-- Remember Me -->
<div class="flex items-center">
<input class="w-5 h-5 rounded border-outline-variant text-primary focus:ring-primary/20 bg-white" id="remember" type="checkbox"/>
<label class="ml-3 font-body-md text-on-surface-variant select-none" for="remember">Remember this station</label>
</div>
<!-- Primary Action -->
<button class="w-full py-4 px-6 bg-primary text-white font-title-md text-title-md rounded-full sauce-shadow hover:bg-primary-container active:scale-[0.98] transition-all flex items-center justify-center gap-2 group" type="submit">
                        Sign In to Portal
                        <span class="material-symbols-outlined group-hover:translate-x-1 transition-transform">arrow_forward</span>
</button>
</form>
<!-- Footer Links -->
<div class="pt-6 border-t border-outline-variant text-center space-y-4">
<p class="text-on-surface-variant font-body-md">
                        New to Bite Sync? 
                        <a class="text-primary font-bold hover:underline ml-1" href="Register.jsp">Register Your Restaurant</a>
</p>
<div class="flex justify-center gap-6">
<a class="text-outline hover:text-on-surface font-label-sm flex items-center gap-1 transition-colors" href="#">
<span class="material-symbols-outlined text-[18px]">help_outline</span>
                            Support Center
                        </a>
<a class="text-outline hover:text-on-surface font-label-sm flex items-center gap-1 transition-colors" href="#">
<span class="material-symbols-outlined text-[18px]">language</span>
                            English (US)
                        </a>
</div>
</div>
</div>
</div>
</main>
<!-- Micro-interaction Script -->
<script>
    const togglePassword = document.getElementById('togglePassword');
    const password = document.getElementById('password');
    const eyeIcon = document.getElementById('eyeIcon');

    togglePassword.addEventListener('click', function (e) {
        // toggle the type attribute
        const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
        password.setAttribute('type', type);
        // toggle the icon
        eyeIcon.textContent = type === 'password' ? 'visibility' : 'visibility_off';
    });
</script>
</body>
</html>
