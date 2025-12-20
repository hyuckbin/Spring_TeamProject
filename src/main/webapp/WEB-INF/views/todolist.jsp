<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>투두리스트 - TodoMon</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-dark bg-dark px-4 mb-4">
    <span class="navbar-brand mb-0 h1">👾 Todo-Mon</span>
    <div class="text-white">
        <span class="me-3">👤 ${sessionScope.login.nickname} (💰 ${sessionScope.login.point} P)</span>
        <a href="${pageContext.request.contextPath}/shop/list" class="btn btn-warning btn-sm">상점</a>
        <a href="${pageContext.request.contextPath}/collection/my" class="btn btn-info btn-sm">도감</a>
    </div>
</nav>

<div class="container">
    <div class="card shadow-sm mb-4">
        <div class="card-header bg-primary text-white">📝 새로운 퀘스트 등록</div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/todo/add" method="post">
                <div class="row g-2">
                    <div class="col-md-6">
                        <input type="text" name="title" class="form-control" placeholder="제목 (예: 자바 과제하기)" required>
                    </div>
                    <div class="col-md-3">
                        <select name="category" class="form-select">
                            <option value="General">일상</option>
                            <option value="Study">공부</option>
                            <option value="Exercise">운동</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <select name="priority" class="form-select">
                            <option value="1">⭐ 중요도: 보통</option>
                            <option value="2">⭐⭐ 중요도: 높음</option>
                            <option value="3">⭐⭐⭐ 중요도: 긴급</option>
                        </select>
                    </div>
                    <div class="col-12">
                        <textarea name="content" class="form-control" placeholder="상세 내용을 적어주세요" rows="2"></textarea>
                    </div>
                    <div class="col-md-6">
                        <label class="small text-muted">마감일</label>
                        <input type="date" name="dueDate" class="form-control" required>
                    </div>
                    <div class="col-md-6 d-grid align-items-end">
                        <button type="submit" class="btn btn-success">퀘스트 추가</button>
                    </div>
                </div>
            </form>
        </div>
    </div>

    <h4 class="mb-3">📋 내 할 일 목록</h4>
    <div class="list-group">
        <c:forEach var="todo" items="${list}">
            <a href="${pageContext.request.contextPath}/todo/detail?id=${todo.todoId}"
               class="list-group-item list-group-item-action d-flex justify-content-between align-items-center"
               style="${todo.isDone == 'Y' ? 'background-color: #f8f9fa; text-decoration: line-through; color: gray;' : ''}">

                <div>
                    <div class="d-flex w-100 justify-content-between">
                        <h5 class="mb-1">
                            <span class="badge bg-secondary me-2">${todo.category}</span>
                                ${todo.title}
                        </h5>
                    </div>
                    <small>
                        마감: <fmt:formatDate value="${todo.dueDate}" pattern="yyyy-MM-dd"/> |
                        중요도:
                        <c:forEach begin="1" end="${todo.priority}">⭐</c:forEach>
                    </small>
                </div>

                <c:if test="${todo.isDone == 'N'}">
                    <button type="button" class="btn btn-outline-success btn-sm z-index-front"
                            onclick="location.href='${pageContext.request.contextPath}/todo/complete?todoId=${todo.todoId}'; return false;">
                        ✅ 완료
                    </button>
                </c:if>
                <c:if test="${todo.isDone == 'Y'}">
                    <span class="badge bg-success">완료됨</span>
                </c:if>
            </a>
        </c:forEach>
    </div>
</div>
</body>
</html>