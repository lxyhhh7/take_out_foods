<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>美食教学 - 美食网站</title>
    <!-- 引入 jQuery（必须在 Bootstrap 之前） -->
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>

    <!-- 引入 Bootstrap 的 JS 文件（在 jQuery 之后） -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/js/bootstrap.bundle.min.js"></script>
    <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style3.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .class-card { transition: transform 0.3s; margin-bottom: 20px; height: 100%; }
        .class-card:hover { transform: translateY(-5px); box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .level-badge { font-size: 0.8em; padding: 3px 8px; }
        .price { color: #e74c3c; font-weight: bold; font-size: 1.2em; }
        .duration { color: #6c757d; }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 15px 0; position: sticky; top: 0; z-index: 1000; box-shadow: 0 4px 20px rgba(0,0,0,0.15);">
    <div class="container-fluid" style="max-width: 1200px;">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/index" style="font-size: 1.8rem; font-weight: 700; font-family: 'Playfair Display', serif;">
            美食家
        </a>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/index">首页</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/recipes">菜谱大全</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/make">美食教学</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/shopping">购物商城</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/contact">关于我们</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <h1><i class="fas fa-video text-success"></i> 美食教学</h1>

    <!-- 难度筛选 -->
    <div class="btn-group mb-4">
        <a href="${pageContext.request.contextPath}/make" class="btn btn-outline-secondary">全部</a>
        <a href="${pageContext.request.contextPath}/make?level=初级" class="btn btn-outline-success">初级</a>
        <a href="${pageContext.request.contextPath}/make?level=中级" class="btn btn-outline-warning">中级</a>
        <a href="${pageContext.request.contextPath}/make?level=高级" class="btn btn-outline-danger">高级</a>
    </div>

    <div class="row">
        <c:forEach var="cookingClass" items="${cookingClasses}" varStatus="status">
            <div class="col-md-4 mb-4">
                <div class="card class-card">
                    <div class="card-body">
                        <!-- 修复：使用正确的属性名 -->
                        <h5 class="card-title">${cookingClass.title}</h5>
                        <span class="badge bg-${cookingClass.level == '初级' ? 'success' : cookingClass.level == '中级' ? 'warning' : 'danger'} level-badge">
                                ${cookingClass.level}
                        </span>
                        <p class="card-text">${cookingClass.description}</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <span class="price">¥${cookingClass.price}</span>
                                <span class="duration ms-2">${cookingClass.duration}分钟</span>
                            </div>
                            <a href="${pageContext.request.contextPath}/make/detail?id=${cookingClass.id}"
                               class="btn btn-primary">查看课程</a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>
</body>
</html>