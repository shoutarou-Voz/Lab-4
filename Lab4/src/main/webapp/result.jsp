<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Kết quả đăng ký</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f6f7fb; margin: 0; padding: 32px; }
        .container { max-width: 760px; margin: 0 auto; background: #fff; padding: 24px; border-radius: 16px; box-shadow: 0 8px 28px rgba(0,0,0,.08); }
        .item { margin: 10px 0; }
        .label { font-weight: 700; }
        a { display: inline-block; margin-top: 18px; text-decoration: none; background: #1d4ed8; color: #fff; padding: 10px 16px; border-radius: 10px; }
        .success { background: #dcfce7; color: #166534; padding: 12px 14px; border-radius: 10px; margin-bottom: 16px; }
    </style>
</head>
<body>
<div class="container">
    <c:if test="${not empty message}">
        <div class="success">${message}</div>
    </c:if>

    <h1>Thông tin người dùng đã nhập</h1>

    <div class="item"><span class="label">ID sinh tự động:</span> ${generatedId}</div>
    <div class="item"><span class="label">Họ tên:</span> ${user.fullName}</div>
    <div class="item"><span class="label">Email:</span> ${user.email}</div>
    <div class="item"><span class="label">Giới tính:</span> ${user.gender}</div>
    <div class="item"><span class="label">Chuyên ngành:</span> ${user.major}</div>
    <div class="item"><span class="label">Tuổi:</span> <c:out value="${user.age}" default="(không nhập)"/></div>

    <a href="${pageContext.request.contextPath}/register">Quay lại form</a>
</div>
</body>
</html>
