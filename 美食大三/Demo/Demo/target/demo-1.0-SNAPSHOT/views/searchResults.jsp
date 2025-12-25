<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>搜索结果 - 美食网站</title>
    <!-- 引入 jQuery（必须在 Bootstrap 之前） -->
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>

    <!-- 引入 Bootstrap 的 JS 文件（在 jQuery 之后） -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/js/bootstrap.bundle.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .search-section { margin-bottom: 40px; }
        .result-count { color: #666; margin-bottom: 15px; }
        .card { margin-bottom: 20px; }
    </style>
</head>
<body>
<!-- 导航菜单 -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">美食网站</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="index.jsp">首页</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/recipes">菜谱大全</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/make">美食教学</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/shopping">购物商城</a>
                </li>
            </ul>
            <!-- 搜索框 -->
            <form class="d-flex" action="${pageContext.request.contextPath}/search" method="get">
                <input class="form-control me-2" type="search" name="keyword"
                       placeholder="搜索..." value="${keyword}">
                <button class="btn btn-outline-light" type="submit">搜索</button>
            </form>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <h2>搜索结果：${keyword}</h2>

    <!-- 菜谱搜索结果 -->
    <c:if test="${not empty recipes}">
        <div class="search-section">
            <h4>菜谱 (${recipes.size()})</h4>
            <div class="row">
                <c:forEach var="recipe" items="${recipes}">
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">${recipe.title}</h5>
                                <p class="card-text">${recipe.description}</p>
                                <div class="d-flex justify-content-between">
                                    <span class="badge bg-primary">${recipe.cookingTime}分钟</span>
                                    <a href="${pageContext.request.contextPath}/recipe/detail?id=${recipe.id}"
                                       class="btn btn-sm btn-outline-primary">查看</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </c:if>

    <!-- 商品搜索结果 -->
    <c:if test="${not empty products}">
        <div class="search-section">
            <h4>商品 (${products.size()})</h4>
            <div class="row">
                <c:forEach var="product" items="${products}">
                    <div class="col-md-3">
                        <div class="card">
                            <div class="card-body">
                                <h6 class="card-title">${product.name}</h6>
                                <p class="text-danger">¥${product.price}</p>
                                <a href="${pageContext.request.contextPath}/product/detail?id=${product.id}"
                                   class="btn btn-sm btn-outline-success">查看</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </c:if>

    <!-- 美食搜索结果 -->
    <c:if test="${not empty foods}">
        <div class="search-section">
            <h4>美食 (${foods.size()})</h4>
            <div class="row">
                <c:forEach var="food" items="${foods}">
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">${food.title}</h5>
                                <p class="card-text">${food.author} - ${food.publisher}</p>
                                <p class="text-success">¥${food.price}</p>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </c:if>

    <c:if test="${empty recipes and empty products and empty foods}">
        <div class="text-center py-5">
            <h4>没有找到相关结果</h4>
            <p class="text-muted">请尝试其他关键词</p>
        </div>
    </c:if>
</div>
</body>
</html>