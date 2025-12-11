package com.foodordersys;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

import org.hibernate.Session;
import org.hibernate.Transaction;

@WebServlet("/DeleteOrder")
public class DeleteOrderServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String orderIdStr = request.getParameter("orderId");
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        if (orderIdStr == null || orderIdStr.trim().isEmpty()) {
            out.println("<script>alert('❌ Invalid Order ID'); window.location='tourinfo.jsp';</script>");
            return;
        }

        int orderId = Integer.parseInt(orderIdStr);
        Transaction tx = null;
        boolean deleted = false;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();

            FoodOrder order = session.get(FoodOrder.class, orderId);
            if (order != null) {
                session.delete(order);
                tx.commit();
                deleted = true;
            }

        } catch (Exception e) {
            if (tx != null) {
                try { tx.rollback(); } catch (Exception rollbackEx) { rollbackEx.printStackTrace(); }
            }
            e.printStackTrace();
        }

        if (deleted) {
            out.println("<script>alert('✅ Order ID " + orderId + " deleted successfully.'); window.location='tourinfo.jsp';</script>");
        } else {
            out.println("<script>alert('⚠️ No order found with ID: " + orderId + "'); window.location='tourinfo.jsp';</script>");
        }
    }
}