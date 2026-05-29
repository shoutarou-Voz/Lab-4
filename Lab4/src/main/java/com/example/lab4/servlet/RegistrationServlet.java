package com.example.lab4.servlet;

import com.example.lab4.dao.UserDAO;
import com.example.lab4.model.User;
import com.example.lab4.util.ValidationUtils;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/register.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String gender = request.getParameter("gender");
        String major = request.getParameter("major");
        String ageRaw = request.getParameter("age");

        Map<String, String> errors = new HashMap<>();

        if (ValidationUtils.isBlank(fullName)) {
            errors.put("fullName", "Họ tên không được để trống hoặc chỉ có khoảng trắng.");
        }

        if (!ValidationUtils.isValidEmail(email)) {
            errors.put("email", "Email phải đúng định dạng và có chứa ký tự @.");
        }

        if (ValidationUtils.isBlank(gender)) {
            errors.put("gender", "Vui lòng chọn giới tính.");
        }

        if (ValidationUtils.isBlank(major)) {
            errors.put("major", "Vui lòng chọn chuyên ngành.");
        }

        Integer age = ValidationUtils.parseAge(ageRaw, errors);

        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
            request.setAttribute("fullName", fullName);
            request.setAttribute("email", email);
            request.setAttribute("gender", gender);
            request.setAttribute("major", major);
            request.setAttribute("age", ageRaw);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        User user = new User(fullName.trim(), email.trim(), gender.trim(), major.trim(), age);
        int generatedId = userDAO.insert(user);

        request.setAttribute("user", user);
        request.setAttribute("generatedId", generatedId);
        request.setAttribute("message", "Đăng ký và lưu dữ liệu vào SQL Server thành công.");
        request.getRequestDispatcher("/result.jsp").forward(request, response);
    }
}
