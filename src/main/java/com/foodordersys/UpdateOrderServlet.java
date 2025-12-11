package com.foodordersys;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.HashSet;
import java.util.Set;

import org.hibernate.Session;
import org.hibernate.Transaction;

@WebServlet("/UpdateOrderServlet")
public class UpdateOrderServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Transaction tx = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();

            // ----- Get Email -----
            String userEmail = (String) request.getSession().getAttribute("userEmail");
            if (userEmail == null || userEmail.trim().isEmpty()) {
                userEmail = request.getParameter("email");
            }

            // ----- Load Existing Order -----
            String orderIdStr = request.getParameter("orderId");
            if (orderIdStr == null || orderIdStr.trim().isEmpty()) {
                throw new ServletException("Missing orderId for update.");
            }

            int orderId = Integer.parseInt(orderIdStr);
            FoodOrder order = session.get(FoodOrder.class, orderId);
            if (order == null) {
                throw new ServletException("Order not found for ID: " + orderId);
            }

            // ----- Customer -----
            CustomerInfo customer = session.createQuery(
                    "FROM CustomerInfo WHERE email = :email", CustomerInfo.class)
                    .setParameter("email", userEmail)
                    .uniqueResult();

            if (customer == null) {
                customer = new CustomerInfo();
                customer.setFullName(request.getParameter("fullName"));
                customer.setPhone(request.getParameter("phone"));
                customer.setEmail(userEmail);
                customer.setAddress(request.getParameter("address"));
                session.save(customer);
            }

            // ----- Collect Updated Food Items -----
            String[] categories = request.getParameterValues("category[]");
            String[] foodItems = request.getParameterValues("foodItem[]");
            String[] quantities = request.getParameterValues("quantity[]");
            String[] prices = request.getParameterValues("price[]");

            StringBuilder orderItemsBuilder = new StringBuilder();
            BigDecimal totalAmount = BigDecimal.ZERO;
            Set<String> categorySet = new HashSet<>();

            if (foodItems != null) {
                for (int i = 0; i < foodItems.length; i++) {
                    if (foodItems[i] == null || foodItems[i].trim().isEmpty()) continue;

                    int qty = Integer.parseInt(quantities[i]);
                    BigDecimal price = new BigDecimal(prices[i]);
                    BigDecimal itemTotal = price.multiply(new BigDecimal(qty));

                    orderItemsBuilder
                            .append(categories[i]).append(": ")
                            .append(foodItems[i]).append(" x").append(qty)
                            .append(" (₹").append(itemTotal).append("), ");

                    totalAmount = totalAmount.add(itemTotal);
                    categorySet.add(categories[i]);
                }
            }

            String orderItems = orderItemsBuilder.toString().replaceAll(", $", "");
            String category = String.join(", ", categorySet);

            // ----- Update Order -----
            order.setOrderItems(orderItems);
            order.setTotalAmount(totalAmount);
            order.setPrice(totalAmount);
            order.setCategory(category);
            order.setCustomer(customer);

            session.update(order);

            // ----- Update Payment Info (optional) -----
            PaymentInfo payment = session.createQuery(
                    "FROM PaymentInfo WHERE customer.customerId = :cid ORDER BY timestamp DESC",
                    PaymentInfo.class)
                    .setParameter("cid", customer.getCustomerId())
                    .setMaxResults(1)
                    .uniqueResult();

            if (payment != null) {
                payment.setTotalAmount(totalAmount);
                payment.setPaymentMode(request.getParameter("paymentMode"));
                String promoCode = request.getParameter("promoCode");
                payment.setPromoCode((promoCode != null && !promoCode.trim().isEmpty()) ? promoCode.trim() : null);
                payment.setTimestamp(new Timestamp(System.currentTimeMillis()));
                session.update(payment);
            }

            tx.commit();

            // ----- Forward to Update Success Page -----
            request.setAttribute("customerId", customer.getCustomerId());
            request.setAttribute("orderId", order.getId());
            request.getRequestDispatcher("orderSuccess.jsp").forward(request, response);
        } catch (Exception e) {
            if (tx != null) {
                try { tx.rollback(); } catch (Exception rollbackEx) { rollbackEx.printStackTrace(); }
            }
            e.printStackTrace();
            request.setAttribute("errorMessage", "Order update failed: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}