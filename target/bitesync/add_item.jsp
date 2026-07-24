<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.project.Entities.User" %>

<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    User currentUser = (User) session.getAttribute("Currentuser");

    if(currentUser == null)
    {
        response.sendRedirect("Login.jsp");
        return;
    }

    if(!"ADMIN".equalsIgnoreCase(currentUser.getRole()))
    {
        response.sendRedirect("dashboard.jsp?error=access_denied");
        return;
    }

    String restaurantId = request.getParameter("restaurantId");

    if(restaurantId == null || restaurantId.trim().isEmpty())
    {
        response.sendRedirect("dashboard.jsp?error=invalid_restaurant");
        return;
    }

    String error=request.getParameter("error");
    String message=null;

    if("empty_fields".equals(error))
    {
        message="All fields are required. Please fill in item name, price and category.";
    }
    else if("db_insertion_failed".equals(error))
    {
        message="Could not add the menu item. Please try again.";
    }
    else if("invalid_price_format".equals(error))
    {
        message="Invalid price format.";
    }
    else if("processing_error".equals(error))
    {
        message="Something went wrong while processing the request.";
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Bitesync - Add Menu Item</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

<style>

:root{

    --primary:#e74c3c;
    --primary-hover:#c0392b;
    --bg-gradient:linear-gradient(135deg,#16171a 0%,#0d0e10 100%);
    --card-bg:rgba(26,28,33,.70);
    --card-border:rgba(255,255,255,.08);
    --text-main:#f3f4f6;
    --text-muted:#9ca3af;
    --input-bg:rgba(179,23,.60);
    --input-border:rgba(255,255,255,.10);

}

* {

margin:0;
padding:0;
box-sizing:border-box;
font-family:'Plus Jakarta Sans',sans-serif;

}

body{

background:var(--bg-gradient);
min-height:100vh;

display:flex;
justify-content:center;
align-items:center;

padding:20px;

color:var(--text-main);

}

.form-card{

width:100%;
max-width:500px;

background:var(--card-bg);

border:1px solid var(--card-border);

border-radius:20px;

padding:40px;

backdrop-filter:blur(15px);

box-shadow:0 15px 35px rgba(0,0,0,.35);

}

.form-title{

font-size:28px;
font-weight:800;

margin-bottom:10px;

background:linear-gradient(90deg,#e74c3c,#f39c12);

-webkit-background-clip:text;
-webkit-text-fill-color:transparent;

}

.form-subtitle{

font-size:14px;
color:var(--text-muted);

margin-bottom:30px;

}

.alert-banner{

padding:12px 15px;

background:rgba(231,76,60,.15);

border:1px solid rgba(231,76,60,.30);

border-radius:10px;

margin-bottom:20px;

color:#ffb3a8;

font-size:13px;

}

.form-group{

display:flex;
flex-direction:column;

margin-bottom:20px;

}

label{

font-size:13px;
font-weight:700;

margin-bottom:8px;

color:var(--text-muted);

}

input[type=text],
input[type=number],
input[type=file],
select{

width:100%;

padding:13px 15px;

background:var(--input-bg);

border:1px solid var(--input-border);

border-radius:10px;

color:white;

outline:none;

transition:.3s;

}

input:focus,
select:focus{

border-color:var(--primary);

box-shadow:0 0 0 3px rgba(231,76,60,.20);

}

.btn-submit{

width:100%;

padding:14px;

border:none;

border-radius:10px;

background:linear-gradient(90deg,#e74c3c,#f39c12);

color:white;

font-size:15px;

font-weight:700;

cursor:pointer;

transition:.3s;

}

.btn-submit:hover{

transform:translateY(-2px);

}

.btn-cancel{

display:block;

text-align:center;

text-decoration:none;

margin-top:15px;

padding:13px;

border-radius:10px;

border:1px solid var(--card-border);

color:white;

transition:.3s;

}

.btn-cancel:hover{

background:rgba(255,255,255,.06);

}

</style>

</head>

<body>

<div class="form-card">

    <h1 class="form-title">
        Add Menu Item
    </h1>

    <p class="form-subtitle">
        Create a new menu item for the selected restaurant.
    </p>
    <% if(message != null) { %>

        <div class="alert-banner">
            <%= message %>
        </div>

    <% } %>

    <form action="Menuservlet"
      method="post"
      enctype="multipart/form-data">

    <input type="hidden"
           name="restaurantId"
           value="<%=restaurantId%>">

    <div class="form-group">

        <label>Item Name</label>

        <input type="text"
               name="itemname"
               required>

    </div>

    <div class="form-group">

        <label>Price</label>

        <input type="number"
               name="price"
               step="0.01"
               required>

    </div>

    <div class="form-group">

        <label>Category</label>

        <select name="category">

            <option>Main Course</option>

            <option>Starter</option>

            <option>Beverage</option>

            <option>Dessert</option>

        </select>

    </div>

    <div class="form-group">

        <label>Description</label>

        <textarea
            name="description"
            rows="4"></textarea>

    </div>

    <div class="form-group">

        <label>Preparation Time (Minutes)</label>

        <input type="number"
               name="preparationTime">

    </div>

    <div class="form-group">

        <label>Discount (%)</label>

        <input type="number"
               name="discountPercentage"
               step="0.01"
               value="0">

    </div>

    <div class="form-group">

        <label>Food Type</label>

        <select name="isVeg">

            <option value="true">
                Veg
            </option>

            <option value="false">
                Non Veg
            </option>

        </select>

    </div>

    <div class="form-group">

        <label>Food Image</label>

        <input type="file"
               name="image"
               accept="image/*"
               required>

    </div>

    <button type="submit"
            class="submit-btn">

        Add Menu Item

    </button>

</form>
</body>

</html>