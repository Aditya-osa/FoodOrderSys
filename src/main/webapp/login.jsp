<%
    String msg = request.getParameter("msg");
    if ("success".equals(msg)) {
%>
    <p style="color:green; font-weight:bold; text-align:center;">
        Sign-Up Successful! Please log in.
    </p>
<%
    }
%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - TastyBites</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: lightblue;
            text-align: center;
        }

        h1 {
            color: black;
        }

        .container {
            width: 280px;
            margin: 0 auto;
            padding: 15px;
            border: 1px solid black;
            background-color: white;
        }

        label {
            display: block;
            text-align: left;
            margin-top: 8px;
            color: black;
        }

        input {
            width: 95%;
            padding: 6px;
            margin-bottom: 10px;
            border: 1px solid gray;
        }

        button {
            width: 100%;
            padding: 8px;
            background-color: orange;
            color: white;
            border: none;
        }

        .text-link {
            margin-top: 10px;
            font-size: 13px;
        }

        .text-link a {
            color: orange;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <h1>Welcome to TastyBites 🍕🍔</h1>
    <p>"Satisfy Your Cravings, One Click Away!"</p>

    <div class="container">
        <form action="LoginServlet" method="post">
            <label for="username">Username:</label>
            <input type="text" id="username" name="username" required>
            
            <label for="password">Password:</label>
            <input type="password" id="password" name="password" required>
            
            <button type="submit">Login</button>
        </form>
        <p class="text-link">New here? <a href="signup.jsp">Sign Up</a></p>
    </div>
</body>
</html>
