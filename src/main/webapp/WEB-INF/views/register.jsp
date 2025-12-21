<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>회원가입 - TodoMon</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center justify-content-center" style="height: 100vh;">

<div class="card shadow p-4" style="width: 400px;">
    <h3 class="text-center mb-4">회원가입</h3>

    <form action="${pageContext.request.contextPath}/user/signupProcess" method="post">
        <div class="mb-3">
            <label class="form-label">이메일 (ID)</label>
            <input type="email" name="email" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">비밀번호</label>
            <input type="password" name="password" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">닉네임</label>
            <input type="text" name="nickname" class="form-control" required>
        </div>
        <button type="submit" class="btn btn-success w-100">가입하기</button>
    </form>

    <div class="mt-3 text-center">
        <a href="${pageContext.request.contextPath}/user/login">로그인 하러가기</a>
    </div>
</div>

<script>
    // URL에 ?error=duplicate 가 있으면 경고창 띄우기
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('error') === 'duplicate') {
        alert("🚨 이미 가입된 이메일입니다! 다른 이메일을 사용해주세요.");
    }
</script>

</body>
</html>