package com.foodordersys;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

@WebServlet("/SignupServlet")
public class SignupServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Get form data
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            // Load Hibernate configuration
            Configuration cfg = new Configuration().configure(); // loads hibernate.cfg.xml
            SessionFactory factory = cfg.buildSessionFactory();

            // Open session and begin transaction
            Session session = factory.openSession();
            Transaction tx = session.beginTransaction();

            // Create User object and set values
            User user = new User();
            user.setUsername(username);
            user.setEmail(email);
            user.setPassword(password);

            // Save user to database
            session.save(user);
            tx.commit();
            session.close();
            factory.close();

            // Success response
            response.sendRedirect("login.jsp?msg=success");
        } catch (Exception e) {
            out.println("<h1>Sign-Up Failed!</h1>");
            e.printStackTrace(out);
        }
    }
}