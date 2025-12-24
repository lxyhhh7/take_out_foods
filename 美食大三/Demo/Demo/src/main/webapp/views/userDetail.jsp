<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>个人详情 - 美食网站</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            background: #f5f5f5;
        }

        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 0;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h1 {
            font-size: 24px;
        }

        .btn {
            padding: 8px 20px;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: background 0.3s;
        }

        .btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        .container {
            max-width: 800px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .detail-card {
            background: white;
            border-radius: 10px;
            padding: 40px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .page-title {
            font-size: 28px;
            color: #333;
            margin-bottom: 30px;
            text-align: center;
        }

        .info-group {
            margin-bottom: 25px;
            padding-bottom: 25px;
            border-bottom: 1px solid #eee;
        }

        .info-group:last-child {
            border-bottom: none;
        }

        .info-label {
            font-size: 14px;
            color: #999;
            margin-bottom: 8px;
        }

        .info-value {
            font-size: 18px;
            color: #333;
            font-weight: 500;
        }

        .actions {
            text-align: center;
            margin-top: 30px;
        }

        .btn-primary {
            display: inline-block;
            padding: 12px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: transform 0.2s;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
        }

        .error-msg {
            text-align: center;
            color: #e74c3c;
            padding: 20px;
            background: #ffe6e6;
            border-radius: 5px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="header-content">
            <h1>美食网站</h1>
            <a href="${pageContext.request.contextPath}/index" class="btn">返回首页</a>
        </div>
    </div>

    <div class="container">
        <div class="detail-card">
            <h2 class="page-title">个人详情</h2>

            <c:if test="${not empty errorMsg}">
                <div class="error-msg">${errorMsg}</div>
            </c:if>

            <c:if test="${not empty user}">
                <div class="info-group">
                    <div class="info-label">用户ID</div>
                    <div class="info-value">${user.id}</div>
                </div>

                <div class="info-group">
                    <div class="info-label">用户名</div>
                    <div class="info-value">${user.username}</div>
                </div>

                <c:if test="${not empty user.realName}">
                    <div class="info-group">
                        <div class="info-label">真实姓名</div>
                        <div class="info-value">${user.realName}</div>
                    </div>
                </c:if>

                <c:if test="${not empty user.email}">
                    <div class="info-group">
                        <div class="info-label">邮箱</div>
                        <div class="info-value">${user.email}</div>
                    </div>
                </c:if>

                <c:if test="${not empty user.phone}">
                    <div class="info-group">
                        <div class="info-label">手机号</div>
                        <div class="info-value">${user.phone}</div>
                    </div>
                </c:if>

                <c:if test="${not empty user.createTime}">
                    <div class="info-group">
                        <div class="info-label">注册时间</div>
                        <div class="info-value">
                            <fmt:formatDate value="${user.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/>
                        </div>
                    </div>
                </c:if>

                <div class="actions">
                    <a href="${pageContext.request.contextPath}/index" class="btn-primary">返回首页</a>
                </div>
            </c:if>
        </div>
    </div>
</body>
</html>

