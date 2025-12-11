<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Thank You - TastyBites</title>
    <style>
        /* Full-page background */
        body {
            font-family: 'Arial', sans-serif;
            background: url('https://example.com/food-background.jpg') no-repeat center center fixed;
            background-size: cover;
            color: white;
            text-align: center;
            padding: 0;
            margin: 0;
        }

        /* Thank you message container */
        .container {
            background: rgba(0, 0, 0, 0.7); /* Semi-transparent background */
            padding: 50px 30px;
            border-radius: 15px;
            width: 60%;
            margin: auto;
            margin-top: 15%;
            box-shadow: 0 0 20px rgba(255, 215, 0, 0.5);
            animation: fadeIn 1s ease-in-out;
        }

        h1 {
            color: #FFD700; /* Gold color */
            font-size: 40px;
            text-shadow: 2px 2px 10px rgba(255, 215, 0, 0.8);
            margin-bottom: 20px;
        }

        p {
            font-size: 18px;
            line-height: 1.6;
            margin-bottom: 20px;
            font-weight: 400;
        }

        b {
            font-weight: bold;
            color: #FF6347; /* Tomato red */
        }

        /* Styled button */
        .btn {
            display: inline-block;
            padding: 12px 25px;
            font-size: 18px;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: 0.3s;
            background: #FF6347; /* Tomato Red */
            font-weight: bold;
            margin-top: 20px;
        }

        .btn:hover {
            background-color: #FF4500; /* Darker Red */
            transform: scale(1.05);
        }

        /* Animation for fade-in effect */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Responsive design */
        @media (max-width: 768px) {
            .container {
                width: 80%;
            }

            h1 {
                font-size: 30px;
            }

            p {
                font-size: 16px;
            }

            .btn {
                font-size: 16px;
                padding: 10px 20px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🙏 Thank You for Ordering from TastyBites! 🙏</h1>
        <p>We truly appreciate your feedback. Your input helps us improve our food and service, ensuring a better experience for you every time.</p>
        <p>We hope you enjoyed your meal and look forward to serving you again at <b>TastyBites</b>!</p>
        <p>Have a wonderful day filled with delicious food and great moments! 🍔🍕🍲</p>
        <a href="tourinfo.jsp" class="btn">🏠 Back to Home</a>
    </div>
</body>
</html>
