<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>수정하기 - TodoMon</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow">
        <div class="card-header bg-warning text-dark">
            ✏️ 퀘스트 수정하기
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/todo/update" method="post">
                <input type="hidden" name="todoId" value="${todo.todoId}">

                <div class="mb-3">
                    <label class="form-label">제목</label>
                    <input type="text" name="title" class="form-control" value="${todo.title}" required>
                </div>

                <div class="row mb-3">
                    <div class="col">
                        <label class="form-label">카테고리</label>
                        <select name="category" class="form-select">
                            <option value="General" ${todo.category == 'General' ? 'selected' : ''}>일상</option>
                            <option value="Study" ${todo.category == 'Study' ? 'selected' : ''}>공부</option>
                            <option value="Exercise" ${todo.category == 'Exercise' ? 'selected' : ''}>운동</option>
                        </select>
                    </div>
                    <div class="col">
                        <label class="form-label">중요도</label>
                        <select name="priority" class="form-select">
                            <option value="1" ${todo.priority == 1 ? 'selected' : ''}>⭐ 보통</option>
                            <option value="2" ${todo.priority == 2 ? 'selected' : ''}>⭐⭐ 높음</option>
                            <option value="3" ${todo.priority == 3 ? 'selected' : ''}>⭐⭐⭐ 긴급</option>
                        </select>
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label">내용</label>
                    <textarea name="content" class="form-control" rows="5">${todo.content}</textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label">마감일</label>
                    <input type="date" name="dueDate" class="form-control" value="${todo.dueDate}" required>
                </div>

                <div class="d-flex justify-content-end gap-2">
                    <button type="submit" class="btn btn-success">수정 완료</button>
                    <a href="javascript:history.back()" class="btn btn-secondary">취소</a>
                </div>
            </form>
        </div>
    </div>
</div>

</body>
</html>