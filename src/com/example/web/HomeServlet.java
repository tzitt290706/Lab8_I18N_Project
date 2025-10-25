package com.example.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(urlPatterns = {"/home/*"})
public class HomeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        if (pathInfo == null || "/".equals(pathInfo) || "/index".equals(pathInfo)) {
            req.setAttribute("view", "/home.jsp");
        } else if ("/about".equals(pathInfo)) {
            req.setAttribute("view", "/about.jsp");
        } else if ("/contact".equals(pathInfo)) {
            req.setAttribute("view", "/contact.jsp");
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        req.getRequestDispatcher("/layout.jsp").forward(req, resp);
    }
}
