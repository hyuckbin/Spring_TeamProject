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

            <span class="todo-title"
                  onclick="openDetailModal(this)"
                  data-title="${todo.title}"
                  data-category="${todo.category}"
                  data-priority="${todo.priority}"
                  data-duedate="<fmt:formatDate value='${todo.dueDate}' pattern='yyyy-MM-dd'/>"
                  data-isdone="${todo.isDone}"
                  data-created="<fmt:formatDate value='${todo.createdDate}' pattern='yyyy-MM-dd'/>">
                    ${todo.title}
            </span>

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

<div id="detailModal" class="modal-overlay">
    <div class="modal-window">
        <div class="modal-header">
            <span>QUEST_INFO.exe</span> <div class="modal-close-btn" onclick="closeDetailModal()">X</div>
        </div>
        <div class="modal-body">
            <div class="detail-row">
                <span class="detail-label">> QUEST TITLE</span>
                <span class="detail-value" id="detail-title"></span>
            </div>

            <div class="detail-row">
                <span class="detail-label">> CATEGORY</span>
                <span class="detail-value pixel-badge" id="detail-category" style="display:inline-block;"></span>
            </div>

            <div class="detail-row">
                <span class="detail-label">> PRIORITY</span>
                <span class="detail-value" id="detail-priority" style="color:yellow;"></span>
            </div>

            <div class="detail-row">
                <span class="detail-label">> DUE DATE</span>
                <span class="detail-value" id="detail-duedate"></span>
            </div>

            <div class="detail-row">
                <span class="detail-label">> STATUS</span>
                <span class="detail-value" id="detail-status"></span>
            </div>

            <div class="detail-row" style="border-bottom:none;">
                <span class="detail-label">> CREATED AT</span>
                <span class="detail-value" id="detail-created" style="color:#555;"></span>
            </div>

            <button type="button" class="btn-submit-task" onclick="closeDetailModal()">CLOSE</button>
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
    document.getElementById('hidden-date-picker').value = formatDateISO(currentDate);

    function moveDate(days) {
        const newDate = new Date(currentDate);
        newDate.setDate(newDate.getDate() + days);
        window.location.href = '?date=' + formatDateISO(newDate);
    }

    function goToday() {
        window.location.href = window.location.pathname;
    }

    function changeDateFromPicker(val) {
        if(val) {
            window.location.href = '?date=' + val;
        }
    }


    // --- 2. 추가/수정 모달 로직 ---
    const modal = document.getElementById('taskModal');
    const form = document.getElementById('todoForm');
    const modalTitle = document.getElementById('modal-title-text');
    const submitBtn = document.getElementById('modal-submit-btn');

    const inputId = document.getElementById('modal-todoId');
    const inputDate = document.getElementById('modal-date');
    const inputTitle = document.getElementById('modal-title');
    const inputCategory = document.getElementById('modal-category');
    const inputPriority = document.getElementById('modal-priority');

    function openAddModal() {
        modal.style.display = 'flex';
        form.action = "${pageContext.request.contextPath}/todo/add";
        modalTitle.innerText = "NEW_QUEST.exe";
        submitBtn.innerText = "REGISTER QUEST";
        inputId.disabled = true;
        inputId.value = "";
        inputTitle.value = "";
        inputCategory.value = "General";
        inputPriority.value = "1";
        inputDate.value = formatDateISO(currentDate);
    }

    function openEditModal(id, title, category, priority, dateStr) {
        modal.style.display = 'flex';
        form.action = "${pageContext.request.contextPath}/todo/update";
        modalTitle.innerText = "EDIT_QUEST.exe";
        submitBtn.innerText = "UPDATE QUEST";

        inputId.disabled = false;
        inputId.value = id;
        inputTitle.value = title;
        inputCategory.value = category;
        inputPriority.value = priority;

        const d = new Date(dateStr);
        if(!isNaN(d)) {
            inputDate.value = formatDateISO(d);
        } else {
            inputDate.value = formatDateISO(currentDate);
        }
    }

    function closeModal() {
        modal.style.display = 'none';
    }


    // --- 3. [New] 상세보기 모달 로직 ---
    const detailModal = document.getElementById('detailModal');

    function openDetailModal(element) {
        // data-* 속성에서 값 읽어오기
        const title = element.getAttribute('data-title');
        const category = element.getAttribute('data-category');
        const priority = element.getAttribute('data-priority');
        const dueDate = element.getAttribute('data-duedate');
        const isDone = element.getAttribute('data-isdone');
        const created = element.getAttribute('data-created');

        // 모달 내용 채우기
        document.getElementById('detail-title').innerText = title;

        const catEl = document.getElementById('detail-category');
        catEl.innerText = category;
        catEl.className = 'detail-value pixel-badge badge-' + category; // 색상 클래스 적용

        // 우선순위 별표 변환
        let starStr = "★";
        if(priority == "2") starStr = "★★";
        if(priority == "3") starStr = "★★★";
        document.getElementById('detail-priority').innerText = starStr;

        document.getElementById('detail-duedate').innerText = dueDate;

        // 상태 표시
        const statusEl = document.getElementById('detail-status');
        if(isDone === 'Y') {
            statusEl.innerText = "COMPLETED";
            statusEl.style.color = "#555";
        } else {
            statusEl.innerText = "IN PROGRESS";
            statusEl.style.color = "#00ff00";
        }

        document.getElementById('detail-created').innerText = created ? created : '-';

        // 모달 보이기
        detailModal.style.display = 'flex';
    }

    function closeDetailModal() {
        detailModal.style.display = 'none';
    }


    // --- 4. 공통: 모달 외부 클릭 시 닫기 ---
    window.onclick = function(event) {
        if (event.target == modal) {
            closeModal();
        }
        if (event.target == detailModal) {
            closeDetailModal();
        }
    }

    // --- 5. 부모창 갱신 ---
    window.onload = function() {
        if (window.parent && window.parent.updateGameInterface) {
            window.parent.updateGameInterface();
        }
    }
</script>

</body>
</html>