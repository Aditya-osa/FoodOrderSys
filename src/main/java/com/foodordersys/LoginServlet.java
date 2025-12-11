package com.foodordersys;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;
import org.hibernate.query.Query;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            // Load Hibernate configuration
            Configuration cfg = new Configuration().configure();
            SessionFactory factory = cfg.buildSessionFactory();
            Session session = factory.openSession();

            // Query user by username and password
            String hql = "FROM User WHERE username = :uname AND password = :pwd";
            Query<User> query = session.createQuery(hql, User.class);
            query.setParameter("uname", username);
            query.setParameter("pwd", password);

            User user = query.uniqueResult();

            if (user != null) {
                // Valid user: create session and store email
                HttpSession httpSession = request.getSession();
                httpSession.setAttribute("username", username);
                httpSession.setAttribute("userEmail", user.getEmail()); // ✅ Store email
                response.sendRedirect("tourinfo.jsp");
            } else {               
                response.sendRedirect("login.jsp?error=invalid");
            }

            session.close();
            factory.close();

        } catch (Exception e) {
            out.println("<h1>Login Failed!</h1>");
            e.printStackTrace(out);
        }
    }
}