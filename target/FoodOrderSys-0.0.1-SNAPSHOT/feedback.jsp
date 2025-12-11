<%
    String userEmail = (String) session.getAttribute("userEmail"); 
    if (userEmail == null) { 
        response.sendRedirect("login.jsp"); 
        return; 
    } 
%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Feedback Form - Online Food Ordering System</title>
    <style>
        /* Global Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(135deg, #6e7f9d, #5d6872);
            color: #fff;
            text-align: center;
            padding: 50px;
        }

        h1 {
            font-size: 36px;
            font-weight: 700;
            color: #FFD700;
            margin-bottom: 20px;
            text-shadow: 2px 2px 15px rgba(255, 215, 0, 0.8);
        }

        /* Container for form */
        .container {
            width: 50%;
            margin: auto;
            background: rgba(0, 0, 0, 0.7);
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.5);
            animation: fadeIn 1.5s ease-in-out;
        }

        .container h2 {
            font-size: 28px;
            margin-bottom: 20px;
            color: #FFD700;
        }

        /* Styling form fields */
        label {
            font-size: 16px;
            font-weight: 500;
            color: #fff;
            margin-bottom: 8px;
            display: block;
            text-align: left;
        }

        input, textarea {
            width: 100%;
            padding: 12px;
            margin-bottom: 18px;
            border-radius: 8px;
            border: none;
            font-size: 16px;
            background-color: #f4f4f9;
            color: #333;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
        }

        input[type="number"] {
            width: 30%;
            display: inline-block;
        }

        textarea {
            resize: vertical;
            height: 150px;
        }

        button {
            width: 100%;
            padding: 15px;
            background-color: #007BFF;
            color: white;
            font-size: 18px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }

        button:hover {
            background-color: #0056b3;
        }

        /* Add animation effect */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .feedback-container {
            margin-top: 30px;
        }

        .rating-inputs {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .rating-inputs input {
            width: 20%;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .container {
                width: 80%;
                padding: 20px;
            }

            input, textarea {
                font-size: 14px;
            }

            button {
                font-size: 16px;
                padding: 12px;
            }

            .rating-inputs input {
                width: 30%;
            }
        }

        @media (max-width: 480px) {
            h1 {
                font-size: 28px;
            }

            .container h2 {
                font-size: 24px;
            }

            input, textarea {
                font-size: 14px;
            }
        }
    </style>
</head>
<body>
    <h1>Thank You for Providing Your Feedback</h1>
    <div class="container">
        <h2>We Value Your Feedback!</h2>
        <form action="FeedbackServlet" method="post">
            <label for="name">Your Name:</label>
            <input type="text" id="name" name="name" required>

           <p><strong>Your Email:</strong> <%= userEmail %></p>
            <div class="feedback-container">
                <label for="foodQuality">Food Quality (1-5):</label>
                <div class="rating-inputs">
                    <input type="number" id="foodQuality" name="foodQuality" min="1" max="5" required>
                </div>
            </div>

            <div class="feedback-container">
                <label for="deliveryExperience">Delivery Experience (1-5):</label>
                <div class="rating-inputs">
                    <input type="number" id="deliveryExperience" name="deliveryExperience" min="1" max="5" required>
                </div>
            </div>

            <div class="feedback-container">
                <label for="overallSatisfaction">Overall Satisfaction (1-5):</label>
                <div class="rating-inputs">
                    <input type="number" id="overallSatisfaction" name="overallSatisfaction" min="1" max="5" required>
                </div>
            </div>

            <label for="message">Additional Comments:</label>
            <textarea id="message" name="message" rows="4"></textarea>

            <button type="submit">Submit Feedback</button>
        </form>
    </div>
</body>
</html>
