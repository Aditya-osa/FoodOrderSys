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

@WebServlet("/OrderFoodServlet")
public class OrderFoodServlet extends HttpServlet {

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

            // ----- Collect Multiple Food Items -----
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

            // ----- Save Order -----
            FoodOrder order = new FoodOrder();
            order.setOrderItems(orderItems);
            order.setTotalAmount(totalAmount);
            order.setPrice(totalAmount); // ✅ Fix: Set price to satisfy DB constraint
            order.setCategory(category);
            order.setCustomer(customer);
            session.save(order);

            // ----- Save Payment -----
            PaymentInfo payment = new PaymentInfo();
            payment.setPaymentMode(request.getParameter("paymentMode"));
            payment.setTotalAmount(totalAmount);

            String promoCode = request.getParameter("promoCode");
            payment.setPromoCode((promoCode != null && !promoCode.trim().isEmpty()) ? promoCode.trim() : null);

            payment.setTimestamp(new Timestamp(System.currentTimeMillis()));
            payment.setCustomer(customer);
            session.save(payment);

            tx.commit();

            // ----- Forward to Success Page -----
            request.setAttribute("customerId", customer.getCustomerId());
            request.setAttribute("orderId", order.getId());
            request.getRequestDispatcher("orderSuccess.jsp").forward(request, response);

        } catch (Exception e) {
            if (tx != null) {
                try { tx.rollback(); } catch (Exception rollbackEx) { rollbackEx.printStackTrace(); }
            }
            e.printStackTrace();
            request.setAttribute("errorMessage", "Order processing failed: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}