<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.foodordersys.FoodItem" %>
<!DOCTYPE html>
<html>
<head>
    <title>Menu Information - TastyBites</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <h1><b>Welcome, <%= session.getAttribute("username") != null ? session.getAttribute("username") : "Guest" %>!</b></h1>
    <h2><b>Order your favorite food with TastyBites!</b></h2>

    <!-- Navigation Links -->
    <div>
        <a href="#Pizza">Pizza</a> |
        <a href="#Burger">Burger</a> |
        <a href="#Pasta">Pasta</a> |
        <a href="#Salad">Salad</a> |
        <a href="#Main Course">Main Course</a> |
        <a href="#Dessert">Dessert</a> |
        <a href="#Drinks">Drinks</a>
    </div>

    <%
        Map<String, List<FoodItem>> menuMap = (Map<String, List<FoodItem>>) request.getAttribute("menuMap");
        if (menuMap == null) {
    %>
        <p style="color:red;">Menu data not available. Please access this page via <a href="MenuServlet">MenuServlet</a>.</p>
    <%
        } else {
            String[] categories = {"Pizza", "Burger", "Pasta", "Salad", "Main Course", "Dessert", "Drinks"};

            for (String category : categories) {
                List<FoodItem> items = menuMap.get(category);
                if (items != null && !items.isEmpty()) {
    %>
        <!-- Section for <%= category %> -->
        <div id="<%= category %>">
            <h2><%= category %></h2>
            <div class="menu-container">
                <% for (FoodItem item : items) { %>
<div class="food-box">
    <img src="<%= item.getImageUrl().startsWith("http") ? item.getImageUrl() : request.getContextPath() + "/" + item.getImageUrl() %>" 
         alt="<%= item.getName() %>" 
         style="width:100%; height:100%; object-fit:cover;" />
    <div class="text">
        <h3><%= item.getName() %></h3>
        <ul>5
            <li>Cost: ₹<%= item.getPrice() %></li>
            <li><%= item.getDescription() %></li>
        </ul>
    </div>
</div>

                <% } %>
            </div>
            <button class="order-btn" onclick="window.location.href='orderFood.jsp';">Order Now</button>
        </div>
    <%
                }
            }
        }
    %>
</body>
</html>