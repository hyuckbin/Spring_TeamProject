<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>TodoMon - Todo List</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/todo.css">
</head>
<body>

<div class="date-header">
    <div class="date-control">
        <span class="arrow-btn" onclick="moveDate(-1)">◀</span>
        <span id="date-display">LOADING...</span>
        <span class="arrow-btn" onclick="moveDate(1)">▶</span>
    </div>
    <button class="today-btn" onclick="goToday()">[ TODAY ]</button>
</div>

<div class="todo-list-container">
    <c:if test="${empty list}">
        <div style="text-align:center; margin-top: 50px; color:#555; font-size:10px;">
            NO QUESTS FOR THIS DATE...
        </div>
    </c:if>

    <c:forEach var="todo" items="${list}">
        <div class="todo-item ${todo.isDone == 'Y' ? 'item-done' : ''}">

            <c:choose>
                <c:when test="${todo.isDone == 'N'}">
                    <a href="${pageContext.request.contextPath}/todo/complete?todoId=${todo.todoId}"
                       class="checkbox-area"
                       onclick="return confirm('Complete this quest?')">
                        [ ]
                    </a>
                </c:when>
                <c:otherwise>
                    <span class="checkbox-area">[V]</span>
                </c:otherwise>
            </c:choose>

            <span class="todo-title">${todo.title}</span>

            <span class="pixel-badge badge-${todo.category}">${todo.category}</span>
        </div>
    </c:forEach>
</div>

<div class="footer-bar">
    <button class="btn-open-modal" onclick="openModal()">[ ADD TASK ]</button>
</div>

<div id="taskModal" class="modal-overlay">
    <div class="modal-window">
        <div class="modal-header">
            <span>NEW_QUEST.exe</span>
            <div class="modal-close-btn" onclick="closeModal()">X</div>
        </div>
        <div class="modal-body">
            <form action="${pageContext.request.contextPath}/todo/add" method="post">
                <input type="date" name="dueDate" id="modal-date" class="pixel-input" required>

                <input type="text" name="title" class="pixel-input" placeholder="QUEST TITLE..." required autocomplete="off">

                <select name="category" class="pixel-select">
                    <option value="General">General</option>
                    <option value="Study">Study</option>
                    <option value="Exercise">Exercise</option>
                    <option value="Work">Work</option>
                </select>

                <select name="priority" class="pixel-select">
                    <option value="1">Priority: ★</option>
                    <option value="2">Priority: ★★</option>
                    <option value="3">Priority: ★★★</option>
                </select>

                <button type="submit" class="btn-submit-task">REGISTER QUEST</button>
            </form>
        </div>
    </div>
</div>

<script>
    // --- 날짜 관련 로직 ---

    // URL 파라미터에서 날짜 가져오기 (없으면 오늘)
    function getQueryDate() {
        const params = new URLSearchParams(window.location.search);
        const dateStr = params.get('date');
        return dateStr ? new Date(dateStr) : new Date();
    }

    // 날짜를 YYYY-MM-DD 형식 문자열로 변환
    function formatDateISO(date) {
        const offset = date.getTimezoneOffset() * 60000;
        const localISOTime = (new Date(date - offset)).toISOString().slice(0, 10);
        return localISOTime;
    }

    // 화면에 보여줄 포맷 (2025.12.09 화요일)
    function formatDateDisplay(date) {
        const days = ['일', '월', '화', '수', '목', '금', '토'];
        const yyyy = date.getFullYear();
        const mm = String(date.getMonth() + 1).padStart(2, '0');
        const dd = String(date.getDate()).padStart(2, '0');
        const dayName = days[date.getDay()];
        return yyyy + '.' + mm + '.' + dd + ' (' + dayName + ')';
    }

    // 초기화
    const currentDate = getQueryDate();
    document.getElementById('date-display').innerText = formatDateDisplay(currentDate);
    // 모달창의 날짜 인풋도 현재 선택된 날짜로 기본 설정
    document.getElementById('modal-date').value = formatDateISO(currentDate);

    // 날짜 이동 함수
    function moveDate(days) {
        const newDate = new Date(currentDate);
        newDate.setDate(newDate.getDate() + days);
        const newDateStr = formatDateISO(newDate);

        // 페이지 새로고침하며 날짜 파라미터 전달
        window.location.href = '?date=' + newDateStr;
    }

    // 오늘로 이동
    function goToday() {
        window.location.href = window.location.pathname; // 파라미터 제거하면 보통 오늘 날짜 로직 타게 됨
        // 혹은 명시적으로: window.location.href = '?date=' + formatDateISO(new Date());
    }


    // --- 모달 팝업 로직 ---
    function openModal() {
        document.getElementById('taskModal').style.display = 'flex';
    }

    function closeModal() {
        document.getElementById('taskModal').style.display = 'none';
    }

    // 모달 바깥 배경 클릭 시 닫기
    window.onclick = function(event) {
        const modal = document.getElementById('taskModal');
        if (event.target == modal) {
            closeModal();
        }
    }

    // --- 부모창 포인트 갱신 로직 (기존 유지) ---
    window.onload = function() {
        if (window.parent && window.parent.updateGameInterface) {
            window.parent.updateGameInterface();
        }
    }
</script>

</body>
</html>