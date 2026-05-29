package com.example.lab4.servlet;

import com.example.lab4.dao.EmployeeDAO;
import com.example.lab4.model.Employee;
import com.example.lab4.util.ValidationUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/employees/update")
public class EmployeeUpdateServlet extends HttpServlet {

    private final EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String empCode = request.getParameter("empCode");
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");

        Map<String, String> errors = new HashMap<>();

        if (ValidationUtils.isBlank(empCode)) {
            errors.put("empCode", "Mã nhân viên không hợp lệ.");
        }

        if (ValidationUtils.isBlank(fullName)) {
            errors.put("fullName", "Họ tên không được để trống.");
        }

        if (!ValidationUtils.isValidEmail(email)) {
            errors.put("email", "Email phải hợp lệ.");
        }

        if (!errors.isEmpty()) {
            Employee employee = new Employee(empCode, fullName, email);
            request.setAttribute("errors", errors);
            request.setAttribute("employee", employee);
            request.getRequestDispatcher("/employees/edit.jsp").forward(request, response);
            return;
        }

        Employee employee = new Employee(empCode.trim(), fullName.trim(), email.trim());
        employeeDAO.update(employee);
        response.sendRedirect(request.getContextPath() + "/employees");
    }
}
