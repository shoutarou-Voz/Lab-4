<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Employee List</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f6f7fb; margin: 0; padding: 32px; }
        .container { max-width: 1020px; margin: 0 auto; background: #fff; padding: 24px; border-radius: 16px; box-shadow: 0 8px 28px rgba(0,0,0,.08); }
        table { width: 100%; border-collapse: collapse; }
        th, td { border: 1px solid #e2e8f0; padding: 10px; text-align: left; }
        th { background: #eff6ff; }
        a, button { padding: 8px 12px; border-radius: 8px; text-decoration: none; border: none; cursor: pointer; }
        .btn-primary { background: #1d4ed8; color: #fff; }
        .btn-secondary { background: #475569; color: #fff; }
        .btn-danger { background: #dc2626; color: #fff; }
        .actions { display: flex; gap: 8px; flex-wrap: wrap; }
        .topbar { display:flex; justify-content:space-between; align-items:center; gap:16px; margin-bottom: 18px; flex-wrap: wrap; }
    </style>
</head>
<body>
<div class="container">
    <div class="topbar">
        <h1>Quản lý nhân viên</h1>
        <div>
            <a class="btn-primary" href="${pageContext.request.contextPath}/employees/create">Thêm nhân viên</a>
            <a class="btn-secondary" href="${pageContext.request.contextPath}/index.jsp">Trang chủ</a>
        </div>
    </div>

    <table>
        <thead>
        <tr>
            <th>emp_code</th>
            <th>full_name</th>
            <th>email</th>
            <th>actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="e" items="${employees}">
            <tr>
                <td>${e.empCode}</td>
                <td>${e.fullName}</td>
                <td>${e.email}</td>
                <td>
                    <div class="actions">
                        <a class="btn-secondary" href="${pageContext.request.contextPath}/employees/view?code=${e.empCode}">View</a>
                        <a class="btn-primary" href="${pageContext.request.contextPath}/employees/edit?code=${e.empCode}">Edit</a>
                        <form action="${pageContext.request.contextPath}/employees/delete" method="post" onsubmit="return confirm('Bạn có chắc muốn xóa nhân viên này không?');" style="margin:0;">
                            <input type="hidden" name="empCode" value="${e.empCode}">
                            <button type="submit" class="btn-danger">Delete</button>
                        </form>
                    </div>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
