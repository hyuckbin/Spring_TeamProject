<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>내 도감 - TodoMon</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-dark bg-dark px-4 mb-4">
    <a href="${pageContext.request.contextPath}/todo/list" class="navbar-brand">👾 Todo-Mon</a>
    <div class="text-white">
        <a href="${pageContext.request.contextPath}/todo/list" class="btn btn-outline-light btn-sm">🏠 홈으로</a>
        <a href="${pageContext.request.contextPath}/shop/list" class="btn btn-warning btn-sm">🏪 상점 가기</a>
    </div>
</nav>

<div class="container">
    <h2 class="text-center mb-5">📖 나의 수집 도감</h2>

    <div class="row">
        <c:forEach var="col" items="${collectionList}">
            <div class="col-md-3 mb-4">
                <div class="card h-100 border-success">
                    <div class="card-header bg-success text-white text-center">
                        획득일: <fmt:formatDate value="${col.acquiredAt}" pattern="yyyy-MM-dd"/>
                    </div>
                    <div class="card-body text-center">
                        <h5 class="card-title">캐릭터 ID: ${col.charId}번</h5>
                        <p class="card-text">소중한 내 몬스터!</p>
                    </div>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty collectionList}">
            <div class="col-12 text-center py-5">
                <h4 class="text-muted">아직 수집한 몬스터가 없습니다. 😢</h4>
                <p>열심히 할 일을 끝내고 상점에서 뽑아보세요!</p>
            </div>
        </c:if>
    </div>
</div>

</body>
</html>