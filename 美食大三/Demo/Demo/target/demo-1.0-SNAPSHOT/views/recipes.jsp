<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>菜谱列表</title>
    <!-- 引入 jQuery（必须在 Bootstrap 之前） -->
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>

    <!-- 引入 Bootstrap 的 JS 文件（在 jQuery 之后） -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/js/bootstrap.bundle.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .recipe-card {
            transition: transform 0.2s;
            height: 100%;
        }
        .recipe-card:hover {
            transform: translateY(-5px);
        }
        .card-img-top {
            height: 200px;
            object-fit: cover;
        }
        .category-badge {
            position: absolute;
            top: 10px;
            right: 10px;
        }
    </style>
</head>
<body>
<!-- 导航栏 -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="#">美食菜谱</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="recipes">全部菜谱</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="recipes?category=热菜">热菜</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="recipes?category=凉菜">凉菜</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="recipes?category=汤羹">汤羹</a>
                </li>
            </ul>
            <form class="d-flex" action="recipes" method="get">
                <input class="form-control me-2" type="search" name="keyword" placeholder="搜索菜谱..." value="${param.keyword}">
                <button class="btn btn-outline-light" type="submit">搜索</button>
            </form>
        </div>
    </div>
</nav>

<!-- 主要内容 -->
<div class="container mt-4">
    <!-- 面包屑导航 -->
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="/">首页</a></li>
            <li class="breadcrumb-item active">菜谱列表</li>
        </ol>
    </nav>

    <!-- 分类筛选 -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="btn-group" role="group">
                <a href="recipes" class="btn btn-outline-primary ${empty param.category ? 'active' : ''}">全部</a>
                <a href="recipes?category=热菜" class="btn btn-outline-primary ${param.category == '热菜' ? 'active' : ''}">热菜</a>
                <a href="recipes?category=凉菜" class="btn btn-outline-primary ${param.category == '凉菜' ? 'active' : ''}">凉菜</a>
                <a href="recipes?category=汤羹" class="btn btn-outline-primary ${param.category == '汤羹' ? 'active' : ''}">汤羹</a>
                <a href="recipes?category=主食" class="btn btn-outline-primary ${param.category == '主食' ? 'active' : ''}">主食</a>
                <a href="recipes?category=甜品" class="btn btn-outline-primary ${param.category == '甜品' ? 'active' : ''}">甜品</a>
            </div>
        </div>
    </div>

    <!-- 菜谱列表 -->
    <c:if test="${empty recipeList}">
        <div class="alert alert-info text-center">
            <h4>暂无菜谱数据</h4>
            <p>当前没有找到符合条件的菜谱</p>
        </div>
    </c:if>

    <c:if test="${not empty recipeList}">
        <div class="row">
            <c:forEach var="recipe" items="${recipeList}">
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="card recipe-card shadow-sm">
                        <!-- 修复图片显示 -->
                        <c:choose>
                            <c:when test="${not empty recipe.imageUrl}">

                            </c:when>
                            <c:otherwise>

                            </c:otherwise>
                        </c:choose>

                        <!-- 分类标签 -->
                        <c:if test="${not empty recipe.category}">
                            <span class="badge bg-primary category-badge">${recipe.category}</span>
                        </c:if>

                        <!-- 修复的关键部分：卡片内容 -->
                        <div class="card-body d-flex flex-column">
                            <!-- 修复title属性问题 -->
                            <h5 class="card-title">
                                <c:choose>
                                    <c:when test="${not empty recipe.name}">
                                        ${recipe.name}
                                    </c:when>
                                    <c:when test="${not empty recipe.title}">
                                        ${recipe.title}
                                    </c:when>
                                    <c:otherwise>
                                        菜谱
                                    </c:otherwise>
                                </c:choose>
                            </h5>

                            <p class="card-text flex-grow-1" style="min-height: 60px;">
                                <c:choose>
                                    <c:when test="${not empty recipe.description}">
                                        ${recipe.description}
                                    </c:when>
                                    <c:otherwise>
                                        暂无描述
                                    </c:otherwise>
                                </c:choose>
                            </p>

                            <div class="mt-auto">
                                <div class="d-flex justify-content-between align-items-center">
                                    <small class="text-muted">
                                        <c:if test="${not empty recipe.createTime}">
                                            <fmt:formatDate value="${recipe.createTime}" pattern="yyyy-MM-dd"/>
                                        </c:if>
                                    </small>
                                    <a href="recipe-detail?id=${recipe.id}" class="btn btn-sm btn-outline-primary">查看详情</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>

    <!-- 分页 -->
    <c:if test="${not empty recipeList and pageInfo.totalPages > 1}">
        <nav aria-label="Page navigation">
            <ul class="pagination justify-content-center">
                <li class="page-item ${pageInfo.firstPage ? 'disabled' : ''}">
                    <a class="page-link" href="recipes?page=${pageInfo.pageNumber - 1}&keyword=${param.keyword}&category=${param.category}">上一页</a>
                </li>

                <c:forEach begin="1" end="${pageInfo.totalPages}" var="i">
                    <li class="page-item ${pageInfo.pageNumber == i ? 'active' : ''}">
                        <a class="page-link" href="recipes?page=${i}&keyword=${param.keyword}&category=${param.category}">${i}</a>
                    </li>
                </c:forEach>

                <li class="page-item ${pageInfo.lastPage ? 'disabled' : ''}">
                    <a class="page-link" href="recipes?page=${pageInfo.pageNumber + 1}&keyword=${param.keyword}&category=${param.category}">下一页</a>
                </li>
            </ul>
        </nav>
    </c:if>
</div>

<!-- 页脚 -->
<footer class="bg-dark text-light py-4 mt-5">
    <div class="container text-center">
        <p>&copy; 2023 美食菜谱网. All rights reserved.</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>