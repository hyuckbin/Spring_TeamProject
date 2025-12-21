<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>TodoMon - Collection</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/collection.css">
    <script>
        const msg = "${msg}";
        if(msg) {
            alert(msg);
        }
    </script>
</head>
<body>

<div class="collection-header">
    <div class="control-group">
        <input type="text" id="searchInput" class="pixel-search" placeholder="SEARCH..." onkeyup="filterCards()">

        <select id="sortSelect" class="pixel-sort" onchange="sortCards()">
            <option value="date_desc">GET: NEW ▼</option> <option value="date_asc">GET: OLD ▲</option>  <option value="grade_desc">GRADE ▼</option>   <option value="name_asc">NAME (A-Z)</option>  </select>
    </div>

    <div class="total-count" id="totalDisplay">
        TOTAL: ${collectionList.size()}
    </div>
</div>

<div class="collection-grid" id="cardContainer">

    <c:forEach var="col" items="${collectionList}">
        <div class="col-card"
             data-name="${col.name}"
             data-grade="${col.grade}"
             data-date="${col.acquiredAt.time}">

            <div class="img-wrapper">
                <div class="col-tooltip">
                    <div class="tooltip-name">${col.name}</div>
                    <span class="tooltip-grade">[${col.grade}]</span>
                    <div class="tooltip-desc">
                        <c:out value="${col.description}" default="No description available." />
                    </div>
                </div>

                <img src="${pageContext.request.contextPath}/resources/img/characters/${col.imageUrl}"
                     class="monster-img border-${fn:toUpperCase(col.grade)}"
                     alt="${col.name}"
                     onerror="this.src='https://via.placeholder.com/130/000000/FFFFFF?text=?'">
            </div>

            <div class="monster-info">
                <div class="monster-name">${col.name}</div>
                <span class="acquire-date">
                        GET: <fmt:formatDate value="${col.acquiredAt}" pattern="yyyy.MM.dd"/>
                    </span>
            </div>

            <form action="${pageContext.request.contextPath}/collection/delete" method="post" style="width: 100%; text-align: center; margin-top: auto;">
                <input type="hidden" name="collectionId" value="${col.collectionId}">

                <button type="submit" class="btn-delete" onclick="return confirm('Really release [${col.name}]?');">
                    RELEASE
                </button>
            </form>

        </div>
    </c:forEach>

    <c:if test="${empty collectionList}">
        <div class="empty-msg">
            NO MONSTERS FOUND...<br>
            CHECK THE ITEM SHOP!
        </div>
    </c:if>

    <div id="noSearchResult" class="empty-msg" style="display: none;">
        NO SEARCH RESULTS...
    </div>

</div>

<script>
    // 1. 등급별 가중치 설정 (정렬용)
    const gradeWeight = {
        'LEGEND': 4,
        'EPIC': 3,
        'RARE': 2,
        'COMMON': 1
    };

    // 2. 검색 기능
    function filterCards() {
        const input = document.getElementById('searchInput').value.toLowerCase();
        const cards = document.getElementsByClassName('col-card');
        let visibleCount = 0;

        for (let i = 0; i < cards.length; i++) {
            const name = cards[i].getAttribute('data-name').toLowerCase();

            // 검색어가 이름에 포함되어 있으면 보임, 아니면 숨김
            if (name.includes(input)) {
                cards[i].style.display = "flex";
                visibleCount++;
            } else {
                cards[i].style.display = "none";
            }
        }

        // TOTAL 개수 업데이트
        document.getElementById('totalDisplay').innerText = "TOTAL: " + visibleCount;

        // 검색 결과 없음 메시지 처리
        const noResultMsg = document.getElementById('noSearchResult');
        if (visibleCount === 0 && cards.length > 0) {
            noResultMsg.style.display = "block";
        } else {
            noResultMsg.style.display = "none";
        }
    }

    // 3. 정렬 기능
    function sortCards() {
        const container = document.getElementById('cardContainer');
        const cards = Array.from(container.getElementsByClassName('col-card')); // 배열로 변환
        const sortType = document.getElementById('sortSelect').value;

        // 정렬 로직
        cards.sort((a, b) => {
            const nameA = a.getAttribute('data-name');
            const nameB = b.getAttribute('data-name');

            const dateA = parseInt(a.getAttribute('data-date'));
            const dateB = parseInt(b.getAttribute('data-date'));

            // 대소문자 무시를 위해 대문자로 변환 후 비교
            const gradeA = gradeWeight[a.getAttribute('data-grade').toUpperCase()] || 0;
            const gradeB = gradeWeight[b.getAttribute('data-grade').toUpperCase()] || 0;

            if (sortType === 'date_desc') {
                return dateB - dateA; // 최신순
            } else if (sortType === 'date_asc') {
                return dateA - dateB; // 오래된순
            } else if (sortType === 'grade_desc') {
                // 등급이 같으면 최신순으로 2차 정렬
                if (gradeB !== gradeA) return gradeB - gradeA;
                return dateB - dateA;
            } else if (sortType === 'name_asc') {
                return nameA.localeCompare(nameB); // 가나다순
            }
        });

        // 정렬된 순서대로 다시 DOM에 추가 (이동됨)
        cards.forEach(card => container.appendChild(card));

        // 검색 결과 없음 메시지는 항상 맨 뒤로 보내기
        const noResultMsg = document.getElementById('noSearchResult');
        container.appendChild(noResultMsg);
    }
</script>

</body>
</html>