<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Sign-Up - TastyBites</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: lightblue;
            text-align: center;
            margin: 0;
            padding: 20px;
        }

        h1 {
            color: navy;
        }

        .tagline {
            font-size: 14px;
            color: darkslategray;
            margin-bottom: 15px;
        }

        .container {
            width: 300px;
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
            margin-top: 4px;
            margin-bottom: 10px;
            border: 1px solid gray;
            background-color: white;
            color: black;
        }

        button {
            width: 100%;
            padding: 8px;
            background-color: navy;
            color: white;
            border: none;
            cursor: pointer;
        }

        button:hover {
            background-color: darkblue;
        }

        .text-link {
            margin-top: 10px;
            font-size: 13px;
            color: black;
        }

        .text-link a {
            color: navy;
            text-decoration: none;
        }

        .text-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <h1>Welcome to TastyBites 🍕🍔</h1>
    <p class="tagline">"Order your favorite meals, delivered fresh & fast!"</p>

    <div class="container">
        <form action="SignupServlet" method="post">
            <label for="username">Username:</label>
            <input type="text" id="username" name="username" required>
            
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            
            <label for="password">Password:</label>
            <input type="password" id="password" name="password" required>
            
            <button type="submit">Sign Up</button>
        </form>
        <p class="text-link">Already have an account? <a href="login.jsp">Login</a></p>
    </div>
</body>
</html>
