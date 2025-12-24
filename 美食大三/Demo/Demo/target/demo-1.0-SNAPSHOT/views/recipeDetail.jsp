<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>${recipe.title} - 菜谱详情</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">美食网站</a>
        <a href="${pageContext.request.contextPath}/recipes" class="btn btn-outline-secondary">返回菜谱大全</a>
    </div>
</nav>

<div class="container mt-4">
    <div class="row">
        <div class="col-md-8">
            <h1>${recipe.title}</h1>
            <div class="d-flex gap-3 mb-3">
                <span class="badge bg-primary">${recipe.cookingTime}分钟</span>
                <span class="badge bg-${recipe.difficulty == '简单' ? 'success' : recipe.difficulty == '中等' ? 'warning' : 'danger'}">
                    ${recipe.difficulty}
                </span>
                <span class="text-muted"><i class="bi bi-eye"></i> ${recipe.viewCount}次浏览</span>
            </div>

            <c:if test="${not empty recipe.imageUrl}">

            </c:if>

            <div class="mb-4">
                <h3>菜品描述</h3>
                <p>${recipe.description}</p>
            </div>

            <div class="mb-4">
                <h3>食材清单</h3>
                <div class="bg-light p-3 rounded">
                    ${recipe.ingredients}
                </div>
            </div>

            <div class="mb-4">
                <h3>制作步骤</h3>
                <div class="steps">
                    ${recipe.steps}
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>