<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome to Our Food Ordering System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #e6f0ff; /* Light blue background */
            margin: 0;
            padding: 0;
            text-align: center;
        }

        .container {
            margin: 100px auto;
            max-width: 700px; /* increased width */
            padding: 40px;   /* more padding */
            background: #ffffff;
            border: 1px solid #ddd;
            border-radius: 10px;
        }

        h1 {
            color: #333;
            font-size: 2.5em; /* bigger heading */
            margin-bottom: 20px;
        }

        p {
            color: #555;
            font-size: 1.2em; /* bigger paragraph */
            margin-bottom: 30px;
            line-height: 1.6;
        }

        .btn {
            display: inline-block;
            padding: 15px 30px; /* bigger button */
            font-size: 1.2em;   /* larger text */
            background: #007bff;
            color: #fff;
            text-decoration: none;
            border-radius: 6px;
        }

        .btn:hover {
            background: #0056b3;
        }

        footer {
            margin-top: 50px;
            padding: 15px;
            background: #333;
            color: #fff;
            font-size: 1em; /* slightly bigger footer text */
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Welcome, <%= session.getAttribute("username") != null ? session.getAttribute("username") : "Guest" %>!</h1>
        <p>Browse through our menu and enjoy delicious food from your favorite restaurants.</p>
        <a href="MenuServlet" class="btn">Browse Menu</a>
    </div>

    <footer>
        <p>&copy; 2025 Food Ordering System. All rights reserved.</p>
    </footer>
</body>
</html>
