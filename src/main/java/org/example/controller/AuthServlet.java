package org.example.controller;

import org.example.dao.GenericDao;
import org.example.models.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {
    private GenericDao<User> userDao = new GenericDao<>(User.class);

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("logout".equals(action)) {
            req.getSession().invalidate();
            resp.sendRedirect("index.jsp");
            return;
        }
        req.getRequestDispatcher("/views/auth.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        if ("register".equals(action)) {
            User user = new User();
            user.setUsername(username);
            user.setPassword(password); // In a real app, hash this!
            user.setRole("USER");
            userDao.create(user);
            resp.sendRedirect("auth?action=login&msg=AccountCreated");
        } else if ("login".equals(action)) {
            // Simple check (not for production)
            List<User> users = userDao.findAll();
            User found = null;
            for (User u : users) {
                if (u.getUsername().equals(username) && u.getPassword().equals(password)) {
                    found = u;
                    break;
                }
            }

            if (found != null) {
                HttpSession session = req.getSession();
                session.setAttribute("user", found);
                resp.sendRedirect("index.jsp");
            } else {
                resp.sendRedirect("auth?action=login&error=InvalidCredentials");
            }
        }
    }
}
