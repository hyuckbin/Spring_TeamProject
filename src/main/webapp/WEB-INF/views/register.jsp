<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Todo RPG - Register</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>

<div class="terminal-window" style="width: 600px;"> <div class="terminal-header">
    <span class="terminal-title">NEW_USER_REGISTRATION.exe</span>
    <div class="window-controls">
        <div class="control-box"></div>
        <div class="control-box" style="background: #ff0055;"></div>
    </div>
</div>

    <div class="terminal-body">
        <form action="${pageContext.request.contextPath}/user/register" method="post">

            <div class="input-group">
                <span class="input-label">EMAIL :</span>
                <span style="color:#aaa;">[</span>
                <input type="email" name="email" class="pixel-input" placeholder="id@game.com">
                <span style="color:#aaa;">]</span>
            </div>

            <div class="input-group">
                <span class="input-label">NICKNAME:</span>
                <span style="color:#aaa;">[</span>
                <input type="text" name="nickname" class="pixel-input">
                <span style="color:#aaa;">]</span>
            </div>

            <div class="input-group">
                <span class="input-label">PASSWD  :</span>
                <span style="color:#aaa;">[</span>
                <input type="password" name="password" class="pixel-input">
                <span style="color:#aaa;">]</span>
            </div>

            <div class="button-group">
                <button type="submit" class="pixel-btn btn-login" style="color:#ff00ff; border-color:#ff00ff; box-shadow:0 0 10px #ff00ff;">JOIN</button>
                <a href="${pageContext.request.contextPath}/user/login" class="pixel-btn btn-register" style="color:#fff; border-color:#fff; box-shadow:none;">BACK</a>
            </div>

        </form>

        <div class="system-msg" style="color: #00ff00;">
            WAITING_FOR_NEW_PLAYER_DATA...
        </div>
    </div>
</div>

</body>
</html>