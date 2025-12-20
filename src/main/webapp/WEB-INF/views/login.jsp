<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Todo RPG - Login</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>

<div class="terminal-window">
    <div class="terminal-header">
        <span class="terminal-title">LOGIN_TERMINAL.exe</span>
        <div class="window-controls">
            <div class="control-box"></div>
            <div class="control-box" style="background: #ff0055;"></div>
        </div>
    </div>

    <div class="terminal-body">

        <c:if test="${param.error != null}">
            <div class="system-msg" style="color: #ff0055; margin-bottom: 20px; animation: none;">
                ERROR: ID_OR_PASSWORD_INCORRECT...
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/user/loginProcess" method="post">

            <div class="input-group">
                <span class="input-label">USERNAME:</span>
                <span style="color:#aaa;">[</span>
                <input type="text" name="email" class="pixel-input" autocomplete="off" autofocus>
                <span style="color:#aaa;">]</span>
            </div>

            <div class="input-group">
                <span class="input-label">PASSWORD:</span>
                <span style="color:#aaa;">[</span>
                <input type="password" name="password" class="pixel-input">
                <span style="color:#aaa;">]</span>
            </div>

            <div class="button-group">
                <button type="submit" class="pixel-btn btn-login">LOGIN</button>
                <a href="${pageContext.request.contextPath}/user/register" class="pixel-btn btn-register">REGISTER</a>
            </div>

        </form>

        <c:if test="${param.error == null}">
            <div class="system-msg">
                ACCESS_DENIED // WAITING_FOR_INPUT...
            </div>
        </c:if>
    </div>
</div>

</body>
</html>