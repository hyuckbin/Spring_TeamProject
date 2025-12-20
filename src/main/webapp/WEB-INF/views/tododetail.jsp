<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>상세보기 - TodoMon</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow">
        <div class="card-header bg-dark text-white d-flex justify-content-between">
            <span>🔍 퀘스트 상세 정보</span>
            <a href="${pageContext.request.contextPath}/todo/list" class="btn btn-outline-light btn-sm">목록으로</a>
        </div>
        <div class="card-body">
            <h3 class="card-title">
                [${todo.category}] ${todo.title}
                <span class="badge bg-warning text-dark">
                        <c:forEach begin="1" end="${todo.priority}">⭐</c:forEach>
                    </span>
            </h3>
            <p class="text-muted small border-bottom pb-3">
                마감일: <fmt:formatDate value="${todo.dueDate}" pattern="yyyy-MM-dd"/> |
                상태: <span class="${todo.isDone == 'Y' ? 'text-success fw-bold' : 'text-danger fw-bold'}">
                ${todo.isDone == 'Y' ? '완료됨' : '진행중'}
            </span>
            </p>

            <div class="p-3 bg-white border rounded mb-4" style="min-height: 150px;">
                ${todo.content}
            </div>

            <div class="d-flex justify-content-end gap-2">
                <a href="${pageContext.request.contextPath}/todo/edit?id=${todo.todoId}" class="btn btn-primary">✏️ 수정</a>
                <a href="${pageContext.request.contextPath}/todo/delete?id=${todo.todoId}"
                   class="btn btn-danger" onclick="return confirm('정말 삭제하시겠습니까?');">🗑 삭제</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>