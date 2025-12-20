<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>로그인 - TodoMon</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center justify-content-center" style="height: 100vh;">

<div class="card shadow p-4" style="width: 400px;">
    <h2 class="text-center mb-4">👾 Todo-Mon</h2>

    <c:if test="${param.error != null}">
        <div class="alert alert-danger">아이디 또는 비밀번호를 확인해주세요.</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/user/loginProcess" method="post">
        <div class="mb-3">
            <label class="form-label">이메일</label>
            <input type="text" name="email" class="form-control" required placeholder="user@example.com">
        </div>
        <div class="mb-3">
            <label class="form-label">비밀번호</label>
            <input type="password" name="password" class="form-control" required>
        </div>
        <button type="submit" class="btn btn-primary w-100">로그인</button>
    </form>

    <div class="mt-3 text-center">
        <a href="${pageContext.request.contextPath}/user/register">아직 회원이 아니신가요? 회원가입</a>
    </div>
</div>

</body>
</html>