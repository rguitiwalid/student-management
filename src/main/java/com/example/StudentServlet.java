package com.example;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {

    private final StudentDAO dao = new StudentDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new" -> {
                req.setAttribute("student", new Student());
                req.getRequestDispatcher("/WEB-INF/views/form.jsp").forward(req, resp);
            }
            case "edit" -> {
                int id = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("student", dao.findById(id));
                req.getRequestDispatcher("/WEB-INF/views/form.jsp").forward(req, resp);
            }
            case "delete" -> {
                dao.delete(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/students");
            }
            default -> {
                req.setAttribute("students", dao.findAll());
                req.getRequestDispatcher("/WEB-INF/views/list.jsp").forward(req, resp);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String idParam = req.getParameter("id");
        Student s = new Student();
        s.setName(req.getParameter("name"));
        s.setEmail(req.getParameter("email"));
        s.setAge(Integer.parseInt(req.getParameter("age")));

        if (idParam == null || idParam.isEmpty()) {
            dao.save(s);
        } else {
            s.setId(Integer.parseInt(idParam));
            dao.update(s);
        }
        resp.sendRedirect(req.getContextPath() + "/students");
    }
}
