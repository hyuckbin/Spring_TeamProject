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

    <div class="header-left">
        <div class="picker-wrapper">
            <label class="date-picker-label">
                [CALENDAR]
            </label>
            <input type="date" id="hidden-date-picker" onchange="changeDateFromPicker(this.value)">
        </div>
    </div>

    <div class="header-center">
        <span class="arrow-btn" onclick="moveDate(-1)">◀</span>
        <span id="date-display">LOADING...</span>
        <span class="arrow-btn" onclick="moveDate(1)">▶</span>
    </div>

    <div class="header-right">
        <button class="today-btn" onclick="goToday()">[ TODAY ]</button>
    </div>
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
                        [&ensp;&ensp;]
                    </a>
                </c:when>
                <c:otherwise>
                    <span class="checkbox-area">[ V ]</span>
                </c:otherwise>
            </c:choose>

            <span class="todo-title">${todo.title}</span>

            <div class="item-actions">
                <span class="pixel-badge badge-${todo.category}">${todo.category}</span>

                <button type="button" class="btn-icon btn-edit"
                        onclick="openEditModal('${todo.todoId}', '${todo.title}', '${todo.category}', '${todo.priority}', '${todo.dueDate}')">
                    [✎]
                </button>

                <a href="${pageContext.request.contextPath}/todo/delete?todoId=${todo.todoId}"
                   class="btn-icon btn-del"
                   onclick="return confirm('Delete this quest?')">
                    [X]
                </a>
            </div>
        </div>
    </c:forEach>
</div>

<div class="footer-bar">
    <button class="btn-open-modal" onclick="openAddModal()">[ ADD TASK ]</button>
</div>

<div id="taskModal" class="modal-overlay">
    <div class="modal-window">
        <div class="modal-header">
            <span id="modal-title-text">NEW_QUEST.exe</span>
            <div class="modal-close-btn" onclick="closeModal()">X</div>
        </div>
        <div class="modal-body">
            <form id="todoForm" action="${pageContext.request.contextPath}/todo/add" method="post">

                <input type="hidden" name="todoId" id="modal-todoId">

                <input type="date" name="dueDate" id="modal-date" class="pixel-input" required>

                <input type="text" name="title" id="modal-title" class="pixel-input" placeholder="QUEST TITLE..." required autocomplete="off">

                <select name="category" id="modal-category" class="pixel-select">
                    <option value="General">General</option>
                    <option value="Study">Study</option>
                    <option value="Exercise">Exercise</option>
                    <option value="Work">Work</option>
                </select>

                <select name="priority" id="modal-priority" class="pixel-select">
                    <option value="1">Priority: ★</option>
                    <option value="2">Priority: ★★</option>
                    <option value="3">Priority: ★★★</option>
                </select>

                <button type="submit" id="modal-submit-btn" class="btn-submit-task">REGISTER QUEST</button>
            </form>
        </div>
    </div>
</div>

<script>
    // --- 1. 날짜 관련 로직 ---

    function getQueryDate() {
        const params = new URLSearchParams(window.location.search);
        const dateStr = params.get('date');
        return dateStr ? new Date(dateStr) : new Date();
    }

    function formatDateISO(date) {
        const offset = date.getTimezoneOffset() * 60000;
        return (new Date(date - offset)).toISOString().slice(0, 10);
    }

    function formatDateDisplay(date) {
        const days = ['일', '월', '화', '수', '목', '금', '토'];
        const yyyy = date.getFullYear();
        const mm = String(date.getMonth() + 1).padStart(2, '0');
        const dd = String(date.getDate()).padStart(2, '0');
        const dayName = days[date.getDay()];
        return yyyy + '.' + mm + '.' + dd + ' (' + dayName + ')';
    }

    const currentDate = getQueryDate();
    document.getElementById('date-display').innerText = formatDateDisplay(currentDate);

    // 헤더의 DatePicker에 현재 날짜 세팅
    document.getElementById('hidden-date-picker').value = formatDateISO(currentDate);

    function moveDate(days) {
        const newDate = new Date(currentDate);
        newDate.setDate(newDate.getDate() + days);
        window.location.href = '?date=' + formatDateISO(newDate);
    }

    function goToday() {
        window.location.href = window.location.pathname;
    }

    // [New] DatePicker 변경 시 호출
    function changeDateFromPicker(val) {
        if(val) {
            window.location.href = '?date=' + val;
        }
    }


    // --- 2. 모달 (추가/수정) 로직 ---

    const modal = document.getElementById('taskModal');
    const form = document.getElementById('todoForm');
    const modalTitle = document.getElementById('modal-title-text');
    const submitBtn = document.getElementById('modal-submit-btn');

    // 입력 필드들
    const inputId = document.getElementById('modal-todoId');
    const inputDate = document.getElementById('modal-date');
    const inputTitle = document.getElementById('modal-title');
    const inputCategory = document.getElementById('modal-category');
    const inputPriority = document.getElementById('modal-priority');

    // A. "ADD TASK" 버튼 클릭 시 (초기화)
    function openAddModal() {
        modal.style.display = 'flex';

        // 폼 리셋 및 모드 설정
        form.action = "${pageContext.request.contextPath}/todo/add";
        modalTitle.innerText = "NEW_QUEST.exe";
        submitBtn.innerText = "REGISTER QUEST";

        // 값 비우기
        inputId.disabled = true;
        inputId.value = "";
        inputTitle.value = "";
        inputCategory.value = "General";
        inputPriority.value = "1";

        // 날짜는 현재 보고 있는 페이지 날짜로 자동 세팅
        inputDate.value = formatDateISO(currentDate);
    }

    // B. "[✎]" 수정 버튼 클릭 시 (데이터 채우기)
    // dueDate는 JSP에서 Date객체로 넘어오므로 포맷팅 주의 (여기서는 문자열로 받았다고 가정하거나 ISO 변환 필요)
    // JSP fmt 태그로 변환해서 넘기는 것이 안전함. 위쪽 HTML에서 '${todo.dueDate}'가 어떻게 찍히는지 확인 필요.
    // 보통 toString() 결과가 나오므로, 여기서는 간단히 JS Date로 변환 처리함.
    function openEditModal(id, title, category, priority, dateStr) {
        modal.style.display = 'flex';

        // 폼 모드 설정 (Update)
        form.action = "${pageContext.request.contextPath}/todo/update";
        modalTitle.innerText = "EDIT_QUEST.exe";
        submitBtn.innerText = "UPDATE QUEST";

        // 데이터 채워넣기
        inputId.diabled = false;
        inputId.value = id;
        inputTitle.value = title;
        inputCategory.value = category;
        inputPriority.value = priority;

        // Date String 포맷 처리 (Fri Dec 21... 형식이면 변환 필요)
        // 가장 확실한 건 서버에서 넘어올 때 포맷팅하는 것임.
        // 여기서는 JS로 변환 시도
        const d = new Date(dateStr);
        if(!isNaN(d)) {
            inputDate.value = formatDateISO(d);
        } else {
            // 날짜 파싱 실패 시 그냥 오늘 날짜
            inputDate.value = formatDateISO(currentDate);
        }
    }

    function closeModal() {
        modal.style.display = 'none';
    }

    window.onclick = function(event) {
        if (event.target == modal) {
            closeModal();
        }
    }

    // --- 3. 부모창 갱신 ---
    window.onload = function() {
        if (window.parent && window.parent.updateGameInterface) {
            window.parent.updateGameInterface();
        }
    }
</script>

</body>
</html>