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

<div class="shop-container">

    <c:forEach var="item" items="${shopList}">
        <div class="item-card">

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

</div>

</body>
</html>