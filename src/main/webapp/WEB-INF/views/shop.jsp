<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>TodoMon - Item Shop</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/shop.css">
    <script>
        /* 기존 스크립트 유지 */
        const msg = "${msg}";
        if(msg) {
            alert(msg);
            if (window.parent && window.parent.updateGameInterface) {
                window.parent.updateGameInterface();
            }
        }
    </script>
</head>
<body>

<div class="shop-header">
    <div class="control-group">
        <input type="text" id="searchInput" class="pixel-search" placeholder="SEARCH ITEM..." onkeyup="filterShop()">

        <select id="sortSelect" class="pixel-sort" onchange="sortShop()">
            <option value="price_asc">PRICE: LOW ▲</option>  <option value="price_desc">PRICE: HIGH ▼</option> <option value="grade_desc">GRADE ▼</option>       <option value="name_asc">NAME (A-Z)</option>      </select>
    </div>

    <div class="total-count" id="totalDisplay">
        ITEMS: ${shopList.size()}
    </div>
</div>

<div class="shop-container" id="shopContainer">

    <c:forEach var="item" items="${shopList}">
        <div class="item-card"
             data-name="${item.name}"
             data-grade="${item.grade}"
             data-price="${item.price}">

            <div class="img-wrapper">
                <img src="${pageContext.request.contextPath}/resources/img/characters/${item.imageUrl}"
                     class="item-img border-${fn:toUpperCase(item.grade)}"
                     alt="${item.name}"
                     onerror="this.src='https://via.placeholder.com/130/000000/FFFFFF?text=?'">
            </div>

            <div class="item-info">
                <div class="item-name">${item.name}</div>
                <div class="item-meta">
                        ${item.price}P
                    <span class="stock-text">[${item.amount}]</span>
                </div>
            </div>

            <form action="${pageContext.request.contextPath}/shop/buy" method="post" style="width: 100%; text-align: center;">
                <input type="hidden" name="charId" value="${item.charId}">
                <c:choose>
                    <c:when test="${item.amount > 0}">
                        <button type="submit" class="btn-buy" onclick="return confirm('Buy [${item.name}]?')">
                            BUY
                        </button>
                    </c:when>
                    <c:otherwise>
                        <button type="button" class="btn-soldout" disabled>
                            SOLD
                        </button>
                    </c:otherwise>
                </c:choose>
            </form>

        </div>
    </c:forEach>

    <div id="noSearchResult" class="empty-msg">
        NO ITEMS FOUND...
    </div>

</div>

<script>
    // 1. 등급 가중치 (도감과 동일)
    const gradeWeight = {
        'LEGEND': 4,
        'EPIC': 3,
        'RARE': 2,
        'COMMON': 1
    };

    // 2. 검색 기능
    function filterShop() {
        const input = document.getElementById('searchInput').value.toLowerCase();
        const cards = document.getElementsByClassName('item-card');
        let visibleCount = 0;

        for (let i = 0; i < cards.length; i++) {
            const name = cards[i].getAttribute('data-name').toLowerCase();

            if (name.includes(input)) {
                cards[i].style.display = "flex"; // shop.css의 item-card display 속성에 맞춤 (보통 flex나 block)
                visibleCount++;
            } else {
                cards[i].style.display = "none";
            }
        }

        // 개수 업데이트
        document.getElementById('totalDisplay').innerText = "ITEMS: " + visibleCount;

        // 결과 없음 메시지
        const noResultMsg = document.getElementById('noSearchResult');
        if (visibleCount === 0 && cards.length > 0) {
            noResultMsg.style.display = "block";
        } else {
            noResultMsg.style.display = "none";
        }
    }

    // 3. 정렬 기능
    function sortShop() {
        const container = document.getElementById('shopContainer');
        // item-card 클래스를 가진 요소만 배열로 변환 (noSearchResult 제외)
        const cards = Array.from(container.querySelectorAll('.item-card'));
        const sortType = document.getElementById('sortSelect').value;

        cards.sort((a, b) => {
            const nameA = a.getAttribute('data-name');
            const nameB = b.getAttribute('data-name');

            const priceA = parseInt(a.getAttribute('data-price'));
            const priceB = parseInt(b.getAttribute('data-price'));

            const gradeA = gradeWeight[a.getAttribute('data-grade').toUpperCase()] || 0;
            const gradeB = gradeWeight[b.getAttribute('data-grade').toUpperCase()] || 0;

            if (sortType === 'price_asc') {
                return priceA - priceB; // 가격 낮은순
            } else if (sortType === 'price_desc') {
                return priceB - priceA; // 가격 높은순
            } else if (sortType === 'grade_desc') {
                // 등급 높은순 -> 가격 높은순
                if (gradeB !== gradeA) return gradeB - gradeA;
                return priceB - priceA;
            } else if (sortType === 'name_asc') {
                return nameA.localeCompare(nameB); // 이름순
            }
        });

        // 재배치
        cards.forEach(card => container.appendChild(card));

        // 메시지는 맨 뒤로
        const noResultMsg = document.getElementById('noSearchResult');
        container.appendChild(noResultMsg);
    }
</script>

</body>
</html>