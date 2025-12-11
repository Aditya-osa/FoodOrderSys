package com.foodordersys;

import java.io.IOException;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;
import org.hibernate.query.Query;

@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Load Hibernate configuration
            Configuration cfg = new Configuration().configure();
            SessionFactory factory = cfg.buildSessionFactory();
            Session session = factory.openSession();

            // Fetch all food items
            Query<FoodItem> query = session.createQuery("FROM FoodItem", FoodItem.class);
            List<FoodItem> items = query.list();

            // Group items by category
            Map<String, List<FoodItem>> menuMap = new LinkedHashMap<>();
            for (FoodItem item : items) {
                String category = item.getCategory();
                menuMap.computeIfAbsent(category, k -> new ArrayList<>()).add(item);
            }

            session.close();
            factory.close();

            // Pass grouped data to JSP
            request.setAttribute("menuMap", menuMap);
            RequestDispatcher rd = request.getRequestDispatcher("menuinfo.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            request.setAttribute("error", "Error loading menu: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}