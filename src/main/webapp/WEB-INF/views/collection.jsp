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
        // 삭제 후 메시지가 있다면 알림
        const msg = "${msg}";
        if(msg) {
            alert(msg);
        }
    </script>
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
                <div class="col-tooltip">
                    <span class="tooltip-grade">[${col.grade}]</span>
                    <div class="tooltip-name">${col.name}</div>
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

            <form action="${pageContext.request.contextPath}/collection/delete" method="post" style="width: 100%; text-align: center;">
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

</div>

</body>
</html>