package com.foodordersys;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

import org.hibernate.Session;
import org.hibernate.Transaction;

@WebServlet("/FeedbackServlet")
public class FeedbackServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession httpSession = request.getSession();
        String userEmail = (String) httpSession.getAttribute("userEmail");

        if (userEmail == null || userEmail.trim().isEmpty()) {
            response.sendRedirect("login.jsp");
            return;
        }

        String name = request.getParameter("name");
        int foodQuality = Integer.parseInt(request.getParameter("foodQuality"));
        int deliveryExperience = Integer.parseInt(request.getParameter("deliveryExperience"));
        int overallSatisfaction = Integer.parseInt(request.getParameter("overallSatisfaction"));
        String message = request.getParameter("message");

        Transaction tx = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();

            // Check for existing feedback
            FoodFeedback existing = session.createQuery(
                "FROM FoodFeedback WHERE email = :email", FoodFeedback.class)
                .setParameter("email", userEmail)
                .uniqueResult();

            if (existing != null) {
                response.sendRedirect("duplicateFeedback.jsp");
                return;
            }

            FoodFeedback feedback = new FoodFeedback();
            feedback.setName(name);
            feedback.setEmail(userEmail); // ✅ Use session email
            feedback.setFoodQuality(foodQuality);
            feedback.setDeliveryExperience(deliveryExperience);
            feedback.setOverallSatisfaction(overallSatisfaction);
            feedback.setMessage(message);

            session.save(feedback);
            tx.commit();

            response.sendRedirect("thanks.jsp");

        } catch (Exception e) {
            if (tx != null && tx.getStatus().canRollback()) {
                try { tx.rollback(); } catch (Exception rollbackEx) { rollbackEx.printStackTrace(); }
            }
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}