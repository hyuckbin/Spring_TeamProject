<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>TodoMon - Collection</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/collection.css">
</head>
<body>

<div class="collection-header">
    <span>> USER_COLLECTION.exe</span>
    <span>TOTAL: ${collectionList.size()}</span>
</div>

<div class="collection-grid">

    <c:forEach var="col" items="${collectionList}">
        <div class="col-card">

            <div class="img-wrapper">
                <img src="${pageContext.request.contextPath}/resources/img/characters/${col.imageUrl}"
                     class="monster-img border-${col.grade}"
                     alt="${col.name}"
                     onerror="this.src='https://via.placeholder.com/130/000000/FFFFFF?text=?'">
            </div>

            <div class="monster-info">
                <div class="monster-name">${col.name}</div>
                <div class="acquire-date">
                    GET: <fmt:formatDate value="${col.acquiredAt}" pattern="yyyy.MM.dd"/>
                </div>
            </div>

        </div>
    </c:forEach>

    <c:if test="${empty collectionList}">
        <div class="empty-msg">
            NO MONSTERS FOUND...<br><br>
            CHECK THE ITEM SHOP!
        </div>
    </c:if>

</div>

</body>
</html>