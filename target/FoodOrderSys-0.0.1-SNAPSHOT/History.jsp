<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your Order History</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
            padding: 40px;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        table {
            margin: 30px auto;
            border-collapse: collapse;
            width: 80%;
            background: #fff;
        }
        th, td {
            padding: 12px 16px;
            border: 1px solid #ccc;
            text-align: left;
        }
        th {
            background: #007bff;
            color: white;
        }
        tr:nth-child(even) {
            background: #f9f9f9;
        }
        .no-orders {
            text-align: center;
            margin-top: 50px;
            color: #777;
        }
    </style>
</head>
<body>
    <h1>Your Previous Orders</h1>

<%
    String customerId = (String) session.getAttribute("customerId"); // Ensure this is set during login
    if (customerId != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/foodorderdb", "root", "root75");

            String sql = "SELECT category, orderItems, totalAmount FROM foodorder WHERE customized = ? ORDER BY id DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, customerId);
            ResultSet rs = ps.executeQuery();

            boolean hasOrders = false;
%>
    <table>
        <tr>
            <th>Category</th>
            <th>Items Ordered</th>
            <th>Total Amount (₹)</th>
        </tr>
<%
            while (rs.next()) {
                hasOrders = true;
%>
        <tr>
            <td><%= rs.getString("category") %></td>
            <td><%= rs.getString("orderItems") %></td>
            <td><%= rs.getDouble("totalAmount") %></td>
        </tr>
<%
            }
            rs.close();
            ps.close();
            conn.close();

            if (!hasOrders) {
%>
    </table>
    <p class="no-orders">You haven’t placed any orders yet.</p>
<%
            }
        } catch (Exception e) {
%>
    <p class="no-orders">Error loading orders: <%= e.getMessage() %></p>
<%
        }
    } else {
%>
    <p class="no-orders">Please log in to view your order history.</p>
<%
    }
%>
</body>
</html>