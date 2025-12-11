<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Feedback Already Submitted</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #4b6cb7, #182848);
            color: #fff;
            text-align: center;
            padding: 60px;
        }

        .message-box {
            background-color: rgba(0, 0, 0, 0.6);
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
            display: inline-block;
            animation: fadeIn 1s ease-in-out;
        }

        h1 {
            font-size: 32px;
            color: #FFD700;
            margin-bottom: 20px;
        }

        p {
            font-size: 18px;
            margin-bottom: 30px;
        }

        a {
            display: inline-block;
            padding: 12px 24px;
            background-color: #007BFF;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: background-color 0.3s ease;
        }

        a:hover {
            background-color: #0056b3;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
    <div class="message-box">
        <h1>Feedback Already Submitted</h1>
        <p>Thank you! We've already received your feedback. If you'd like to update it or share more, please contact support or try again later.</p>
        <a href="tourinfo.jsp">Return to Home</a>
    </div>
</body>
</html>