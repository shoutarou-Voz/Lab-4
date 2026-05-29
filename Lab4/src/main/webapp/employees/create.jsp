<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Create Employee</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f6f7fb; margin: 0; padding: 32px; }
        .container { max-width: 760px; margin: 0 auto; background: #fff; padding: 24px; border-radius: 16px; box-shadow: 0 8px 28px rgba(0,0,0,.08); }
        .row { margin-bottom: 16px; }
        label { display:block; font-weight:600; margin-bottom:6px; }
        input { width:100%; padding:10px 12px; border:1px solid #cbd5e1; border-radius:10px; box-sizing:border-box; }
        .error { color:#dc2626; font-size:0.92rem; margin-top:6px; }
        .actions { margin-top:20px; display:flex; gap:10px; }
        button, a { padding:10px 16px; border:none; border-radius:10px; text-decoration:none; cursor:pointer; }
        button { background:#1d4ed8; color:#fff; }
        a { background:#475569; color:#fff; }
    </style>
</head>
<body>
<div class="container">
    <h1>Thêm nhân viên</h1>

    <form action="${pageContext.request.contextPath}/employees/create" method="post">
        <div class="row">
            <label for="empCode">emp_code</label>
            <input type="text" id="empCode" name="empCode" required value="${empCode}" placeholder="NV001">
            <c:if test="${not empty errors.empCode}">
                <div class="error">${errors.empCode}</div>
            </c:if>
        </div>

        <div class="row">
            <label for="fullName">full_name</label>
            <input type="text" id="fullName" name="fullName" required value="${fullName}" placeholder="Nguyễn Văn A">
            <c:if test="${not empty errors.fullName}">
                <div class="error">${errors.fullName}</div>
            </c:if>
        </div>

        <div class="row">
            <label for="email">email</label>
            <input type="email" id="email" name="email" required value="${email}" placeholder="a@gmail.com">
            <c:if test="${not empty errors.email}">
                <div class="error">${errors.email}</div>
            </c:if>
        </div>

        <div class="actions">
            <button type="submit">Lưu</button>
            <a href="${pageContext.request.contextPath}/employees">Hủy</a>
        </div>
    </form>
</div>
</body>
</html>
