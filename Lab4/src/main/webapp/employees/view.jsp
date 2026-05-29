<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>View Employee</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f6f7fb; margin: 0; padding: 32px; }
        .container { max-width: 760px; margin: 0 auto; background: #fff; padding: 24px; border-radius: 16px; box-shadow: 0 8px 28px rgba(0,0,0,.08); }
        .item { margin: 10px 0; }
        .label { font-weight:700; }
        a { display:inline-block; margin-top:18px; text-decoration:none; background:#1d4ed8; color:#fff; padding:10px 16px; border-radius:10px; }
    </style>
</head>
<body>
<div class="container">
    <h1>Chi tiết nhân viên</h1>
    <div class="item"><span class="label">Mã nhân viên:</span> ${employee.empCode}</div>
    <div class="item"><span class="label">Họ tên:</span> ${employee.fullName}</div>
    <div class="item"><span class="label">Email:</span> ${employee.email}</div>
    <a href="${pageContext.request.contextPath}/employees">Quay lại danh sách</a>
</div>
</body>
</html>
