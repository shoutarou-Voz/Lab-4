package com.example.lab4.servlet;

import com.example.lab4.dao.EmployeeDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/employees/edit")
public class EmployeeEditServlet extends HttpServlet {

    private final EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String code = request.getParameter("code");
        request.setAttribute("employee", employeeDAO.findByCode(code));
        request.getRequestDispatcher("/employees/edit.jsp").forward(request, response);
    }
}
