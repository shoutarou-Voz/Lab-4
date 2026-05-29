<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f6f7fb; margin: 0; padding: 32px; }
        .container { max-width: 760px; margin: 0 auto; background: #fff; padding: 24px; border-radius: 16px; box-shadow: 0 8px 28px rgba(0,0,0,.08); }
        .row { margin-bottom: 16px; }
        label { display: block; font-weight: 600; margin-bottom: 6px; }
        input, select { width: 100%; padding: 10px 12px; border: 1px solid #cbd5e1; border-radius: 10px; box-sizing: border-box; }
        .error { color: #dc2626; font-size: 0.92rem; margin-top: 6px; }
        .actions { margin-top: 20px; }
        button, .link-btn { display: inline-block; background: #1d4ed8; color: #fff; border: none; padding: 10px 16px; border-radius: 10px; cursor: pointer; text-decoration: none; }
        .link-btn { background: #475569; }
        .inline { display: flex; gap: 12px; flex-wrap: wrap; }
        .inline label { font-weight: normal; margin-bottom: 0; display: inline-flex; align-items: center; gap: 6px; }
    </style>
</head>
<body>
<div class="container">
    <h1>Form đăng ký</h1>
    <p>Form này đáp ứng phần 1: POST -> Servlet -> validation -> forward sang result.jsp. Tuổi là trường tùy chọn để khớp yêu cầu kiểm tra trong đề.</p>

    <form action="${pageContext.request.contextPath}/register" method="post">
        <div class="row">
            <label for="fullName">Họ tên</label>
            <input type="text" id="fullName" name="fullName" required
                   value="${fullName}" placeholder="Nhập họ tên">
            <c:if test="${not empty errors.fullName}">
                <div class="error">${errors.fullName}</div>
            </c:if>
        </div>

        <div class="row">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" required
                   value="${email}" placeholder="example@gmail.com">
            <c:if test="${not empty errors.email}">
                <div class="error">${errors.email}</div>
            </c:if>
        </div>

        <div class="row">
            <label>Giới tính</label>
            <div class="inline">
                <label><input type="radio" name="gender" value="Nam" ${gender == 'Nam' ? 'checked' : ''} required> Nam</label>
                <label><input type="radio" name="gender" value="Nữ" ${gender == 'Nữ' ? 'checked' : ''}> Nữ</label>
                <label><input type="radio" name="gender" value="Khác" ${gender == 'Khác' ? 'checked' : ''}> Khác</label>
            </div>
            <c:if test="${not empty errors.gender}">
                <div class="error">${errors.gender}</div>
            </c:if>
        </div>

        <div class="row">
            <label for="major">Chuyên ngành</label>
            <select id="major" name="major" required>
                <option value="">-- Chọn chuyên ngành --</option>
                <option value="Công nghệ phần mềm" ${major == 'Công nghệ phần mềm' ? 'selected' : ''}>Công nghệ phần mềm</option>
                <option value="Khoa học dữ liệu" ${major == 'Khoa học dữ liệu' ? 'selected' : ''}>Khoa học dữ liệu</option>
                <option value="Mạng máy tính" ${major == 'Mạng máy tính' ? 'selected' : ''}>Mạng máy tính</option>
                <option value="Hệ thống thông tin" ${major == 'Hệ thống thông tin' ? 'selected' : ''}>Hệ thống thông tin</option>
            </select>
            <c:if test="${not empty errors.major}">
                <div class="error">${errors.major}</div>
            </c:if>
        </div>

        <div class="row">
            <label for="age">Tuổi (tùy chọn)</label>
            <input type="number" id="age" name="age" min="18" max="60"
                   value="${age}" placeholder="18 - 60">
            <c:if test="${not empty errors.age}">
                <div class="error">${errors.age}</div>
            </c:if>
        </div>

        <div class="actions">
            <button type="submit">Gửi đăng ký</button>
            <a class="link-btn" href="${pageContext.request.contextPath}/index.jsp">Trang chủ</a>
        </div>
    </form>
</div>
</body>
</html>
