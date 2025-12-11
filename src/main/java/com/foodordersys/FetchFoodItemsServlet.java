package com.foodordersys;

import com.foodordersys.FoodItem;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;
import org.hibernate.query.Query;

import java.io.IOException;
import java.util.List;

@WebServlet("/FetchFoodItemsServlet")
public class FetchFoodItemsServlet extends HttpServlet {

    private SessionFactory sessionFactory;

    @Override
    public void init() throws ServletException {
        sessionFactory = new Configuration()
                .configure("hibernate.cfg.xml")
                .addAnnotatedClass(FoodItem.class)
                .buildSessionFactory();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String category = request.getParameter("category");

        response.setContentType("text/html");
        response.setCharacterEncoding("UTF-8");

        try (Session session = sessionFactory.openSession()) {
            Query<FoodItem> query = session.createQuery("FROM FoodItem WHERE category = :cat", FoodItem.class);
            query.setParameter("cat", category);
            List<FoodItem> items = query.list();

            for (FoodItem item : items) {
                response.getWriter().println(
                    "<option value=\"" + item.getName() + "\" data-price=\"" + item.getPrice() + "\">" +
                    item.getName() + "</option>"
                );
            }
        }
    }

    @Override
    public void destroy() {
        if (sessionFactory != null) {
            sessionFactory.close();
        }
    }
}