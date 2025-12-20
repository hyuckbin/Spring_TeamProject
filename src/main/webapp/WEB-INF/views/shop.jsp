<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>상점 - TodoMon</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script>
        // 구매 성공/실패 메시지가 있으면 알림창 띄우기
        const msg = "${msg}";
        if(msg) {
            alert(msg);
        }
    </script>
</head>
<body>

<nav class="navbar navbar-dark bg-dark px-4 mb-4">
    <a href="${pageContext.request.contextPath}/todo/list" class="navbar-brand">👾 Todo-Mon</a>
    <div class="text-white">
        <span class="me-3">💰 내 포인트: <strong>${sessionScope.login.point} P</strong></span>
        <a href="${pageContext.request.contextPath}/todo/list" class="btn btn-outline-light btn-sm">🏠 홈으로</a>
        <a href="${pageContext.request.contextPath}/collection/my" class="btn btn-info btn-sm">📖 내 도감</a>
    </div>
</nav>

<div class="container">
    <h2 class="text-center mb-5">🏪 몬스터 상점</h2>

    <div class="row">
        <c:forEach var="item" items="${shopList}">
            <div class="col-md-3 mb-4">
                <div class="card h-100 shadow-sm">
                    <img src="${pageContext.request.contextPath}/resources/img/${item.imageUrl}"
                         class="card-img-top p-3" alt="${item.name}"
                         onerror="this.src='https://via.placeholder.com/150?text=No+Image'">

                    <div class="card-body text-center">
                        <h5 class="card-title fw-bold">${item.name}</h5>
                        <p class="card-text text-muted small">${item.description}</p>
                        <div class="badge bg-warning text-dark mb-2">${item.grade}</div>
                        <p class="fw-bold text-primary">가격: 1000 P</p> <p class="small text-danger">남은 수량: ${item.amount}개</p>

                        <form action="${pageContext.request.contextPath}/shop/buy" method="post">
                            <input type="hidden" name="charId" value="${item.charId}">

                            <c:choose>
                                <c:when test="${item.amount > 0}">
                                    <button type="submit" class="btn btn-primary w-100"
                                            onclick="return confirm('1000포인트를 사용하여 구매하시겠습니까?')">
                                        구매하기
                                    </button>
                                </c:when>
                                <c:otherwise>
                                    <button type="button" class="btn btn-secondary w-100" disabled>품절</button>
                                </c:otherwise>
                            </c:choose>
                        </form>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

</body>
</html>