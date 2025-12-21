<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Todo Monstack</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>

<div class="status-bar">
    <div class="user-info">
        <span class="user-nickname">${sessionScope.login.nickname} <span class="user-name">님</span></span>
        <a href="${pageContext.request.contextPath}/user/logout">
            <img class="btn-logout" src="${pageContext.request.contextPath}/resources/img/icon_logout.png" width="20px" height="20px">
        </a>

    </div>

    <div class="coin-display">
        <img src="${pageContext.request.contextPath}/resources/img/point.png" width="20px" height="20px">
        <span class="coin-amount">${sessionScope.login.point}</span>
    </div>
</div>

<div class="launcher-dock">
    <button class="launcher-btn icon-todo" onclick="openWindow('win-todo',this)">
        <img src="${pageContext.request.contextPath}/resources/img/icon_todo.png" alt="Todo" class="launcher-icon-img">
        <span class="launcher-label">TodoList</span>
    </button>

    <button class="launcher-btn icon-shop" onclick="openWindow('win-shop',this)">
        <img src="${pageContext.request.contextPath}/resources/img/icon_shop.png" alt="Shop" class="launcher-icon-img">
        <span class="launcher-label">Shop</span>
    </button>

    <button class="launcher-btn icon-coll" onclick="openWindow('win-collection',this)">
        <img src="${pageContext.request.contextPath}/resources/img/icon_collection.png" alt="Collection" class="launcher-icon-img">
        <span class="launcher-label">Collection</span>
    </button>
</div>

<div id="win-todo" class="app-window window-todo" onmousedown="focusWindow(this)">
    <div class="window-header">
        <span>TODO_LIST.exe</span>
        <div class="window-close-btn" onclick="closeWindow('win-todo')">X</div>
    </div>
    <div class="window-content">
        <iframe src="${pageContext.request.contextPath}/todo/list" class="content-frame"></iframe>
    </div>
</div>

<div id="win-shop" class="app-window window-shop" onmousedown="focusWindow(this)">
    <div class="window-header">
        <span>ITEM_SHOP.exe</span>
        <div class="window-close-btn" onclick="closeWindow('win-shop')">X</div>
    </div>
    <div class="window-content">
        <iframe src="${pageContext.request.contextPath}/shop/list" class="content-frame"></iframe>
    </div>
</div>

<div id="win-collection" class="app-window window-collection" onmousedown="focusWindow(this)">
    <div class="window-header">
        <span>USER_COLLECTION.exe</span>
        <div class="window-close-btn" onclick="closeWindow('win-collection')">X</div>
    </div>
    <div class="window-content">
        <iframe src="${pageContext.request.contextPath}/collection/my" class="content-frame"></iframe>
    </div>
</div>

<script>
    let maxZIndex = 100;

    // 페이지 로드 시 초기 세팅
    window.onload = function() {
        const windows = document.querySelectorAll('.app-window');
        windows.forEach(win => {
            // 모든 창을 중앙 정렬 모드로 시작
            win.classList.add('centered');
            // CSS 충돌 방지를 위해 JS에서 직접 transform 제거
            win.style.transform = "";
        });
    };

    function openWindow(id, btnElement) {
        const win = document.getElementById(id);

        // (A) 이미 열려있는 경우 (흔들림 효과)
        if (win.classList.contains('open')) {
            focusWindow(win);
            // 흔들림 애니메이션
            const keyframes = win.classList.contains('centered')
                ? [ { transform: 'translate(-50%, -50%) rotate(0deg)' }, { transform: 'translate(-50%, -50%) rotate(-2deg)' }, { transform: 'translate(-50%, -50%) rotate(2deg)' }, { transform: 'translate(-50%, -50%) rotate(0deg)' } ]
                : [ { transform: 'rotate(0deg)' }, { transform: 'rotate(-2deg)' }, { transform: 'rotate(2deg)' }, { transform: 'rotate(0deg)' } ];

            win.animate(keyframes, { duration: 200 });
            return;
        }

        // (B) 닫혀있던 창 열기
        // 1. 줌인 효과의 기준점 설정 (버튼 위치에서 시작)
        if (btnElement) {
            const btnRect = btnElement.getBoundingClientRect();
            const winRect = win.getBoundingClientRect();
            // 버튼 중심점 계산 (복잡하면 제외 가능)
            // 이번 수정에서는 안정성을 위해 transform-origin은 기본(center)으로 둡니다.
            win.style.transformOrigin = "center";
        }

        // 2. 일단 화면에 표시 (투명한 상태)
        win.style.display = 'block';
        focusWindow(win);

        // 3. 아주 짧은 시간 뒤에 'open' 클래스 추가 (애니메이션 발동)
        setTimeout(() => {
            win.classList.add('open');
        }, 10);
    }

    function closeWindow(id) {
        const win = document.getElementById(id);

        // 1. open 클래스 제거 (작아지면서 투명해짐)
        win.classList.remove('open');

        // 2. 애니메이션 시간(0.2초) 뒤에 진짜로 숨김
        setTimeout(() => {
            // 애니메이션 도중에 다시 열버리면 display:none 되면 안됨
            if (!win.classList.contains('open')) {
                win.style.display = 'none';
            }
        }, 200);
    }

    function focusWindow(element) {
        maxZIndex++;
        element.style.zIndex = maxZIndex;
    }

    // --- 드래그 앤 드롭 로직 ---
    document.querySelectorAll('.app-window').forEach(win => {
        const header = win.querySelector('.window-header');

        header.onmousedown = function(e) {
            focusWindow(win);

            // 드래그 시작 시점 처리
            // 1. 'centered' 클래스 제거 (이제 top/left로 제어함)
            if (win.classList.contains('centered')) {
                // 현재 보이는 위치를 픽셀로 고정
                const rect = win.getBoundingClientRect();
                win.style.top = rect.top + "px";
                win.style.left = rect.left + "px";

                win.classList.remove('centered');
                win.classList.add('moved');

                // moved 상태가 되면 transform에 translate가 없으므로 즉시 적용
            }

            let pos3 = e.clientX;
            let pos4 = e.clientY;

            document.onmousemove = function(e) {
                e.preventDefault();
                let pos1 = pos3 - e.clientX;
                let pos2 = pos4 - e.clientY;
                pos3 = e.clientX;
                pos4 = e.clientY;

                win.style.top = (win.offsetTop - pos2) + "px";
                win.style.left = (win.offsetLeft - pos1) + "px";
            };

            document.onmouseup = function() {
                document.onmousemove = null;
                document.onmouseup = null;
            };
        };
    });

    function updateGameInterface() {
        // 1. 포인트 갱신 (AJAX 비동기 통신)
        fetch('${pageContext.request.contextPath}/user/api/point')
            .then(response => response.text())
            .then(point => {
                // 상단 상태바의 포인트 텍스트 변경
                // .coin-amount 클래스를 가진 요소를 찾아 변경
                document.querySelector('point').innerText = Number(point).toLocaleString() + " P";
            })
            .catch(err => console.error('포인트 갱신 실패:', err));

        const collectionFrame = document.querySelector('#win-collection iframe');
        if(collectionFrame) {
            collectionFrame.contentWindow.location.reload();
        }
        // const todoFrame = document.querySelector('#win-todo iframe');
        // if(todoFrame) todoFrame.contentWindow.location.reload();
    }
</script>

</body>
</html>