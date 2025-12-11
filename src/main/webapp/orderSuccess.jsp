<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Boolean isUpdate = (Boolean) request.getAttribute("isUpdate");
    String heading = (isUpdate != null && isUpdate)
        ? "✅ Order Updated Successfully!"
        : "✅ Order Placed Successfully!";
    String message = (isUpdate != null && isUpdate)
    	    ? "Your changes have been saved. We’ll prepare your updated order shortly."
    	    : "Thank you for your order. Your food is being prepared and will reach you soon.";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Successful </title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #fdfdfd;
            text-align: center;
            padding: 30px;
        }
        h1 {
            color: green;
        }
        .btn-container {
            margin-top: 30px;
        }
        .btn-container a {
            display: inline-block;
            margin: 10px;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
            color: white;
        }
        .home-btn { background-color: #007bff; }
        .feedback-btn { background-color: #ff9800; }
        .update { background-color: #17a2b8; }
        .delete { background-color: #dc3545; }
        footer {
            margin-top: 50px;
            font-size: 14px;
            color: #555;
        }
        footer a {
            text-decoration: none;
            color: #007bff;
        }
        footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <h1><%= heading %></h1>
    <p><%= message %></p>

    <p><strong>Your Order ID:</strong> <%= request.getAttribute("orderId") %></p>
<p><strong>Your Customer ID:</strong> <%= request.getAttribute("customerId") %></p>
    <div class="btn-container">
        <a href="tourinfo.jsp" class="home-btn">🏠 Go Back to Home</a>
        <a href="feedback.jsp" class="feedback-btn">📝 Give Feedback</a>
        <a href="orderForm.jsp?orderId=<%= request.getAttribute("orderId") %>" class="update">🔄 Update Order</a>
        <a href="DeleteOrder?orderId=<%= request.getAttribute("orderId") %>" class="delete">❌ Delete Order</a>
    </div>

    <footer>
        <p>&copy; 2025 TastyBites. All rights reserved.</p>
        <p><a href="privacy.jsp">Privacy Policy</a> | <a href="terms.jsp">Terms of Service</a></p>
    </footer>

</body>
</html>