<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Lab 4 - Home</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background: #f7f7fb; }
        .card { max-width: 760px; background: #fff; border-radius: 16px; padding: 24px; box-shadow: 0 8px 30px rgba(0,0,0,.08); }
        a { display: inline-block; margin-right: 12px; padding: 10px 16px; background: #1d4ed8; color: #fff; text-decoration: none; border-radius: 10px; }
    </style>
</head>
<body>
<div class="card">
    <h1>Lab 4</h1>
    <p>Dự án Maven sử dụng <strong>javax</strong> + <strong>JSP/Servlet</strong> + <strong>SQL Server</strong>.</p>
    <a href="${pageContext.request.contextPath}/register">Bài 1 - Form đăng ký</a>
    <a href="${pageContext.request.contextPath}/employees">Bài 3 - Quản lý nhân viên</a>
</div>
</body>
</html>
