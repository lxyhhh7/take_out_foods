<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>商品列表 - 购物商城</title>
    <!-- 引入 jQuery（必须在 Bootstrap 之前） -->
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>

    <!-- 引入 Bootstrap 的 JS 文件（在 jQuery 之后） -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/js/bootstrap.bundle.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .product-card {
            transition: transform 0.3s;
            height: 100%;
            margin-bottom: 20px;
        }
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .card-img-top {
            height: 200px;
            object-fit: cover;
        }
        .price {
            color: #e4393c;
            font-weight: bold;
            font-size: 1.2em;
        }
        .original-price {
            color: #999;
        }
        .discount {
            color: #fff;
            background-color: #e4393c;
            padding: 2px 6px;
            border-radius: 3px;
            font-size: 12px;
        }
        .category-badge {
            position: absolute;
            top: 10px;
            left: 10px;
        }
        .search-box {
            max-width: 400px;
        }
    </style>
</head>
<body>
<!-- 调试信息（部署时移除） -->
<div style="background: #f8f9fa; padding: 10px; border: 1px solid #ddd; margin: 10px; border-radius: 5px;">
    <h5>调试信息：</h5>
    <p>productList 是否为空: <strong>${empty productList ? '是' : '否'}</strong></p>
    <p>productList 数量: <strong>${not empty productList ? productList.size() : 0}</strong></p>
    <p>当前分类: ${currentCategory}</p>
    <p>搜索关键词: ${searchKeyword}</p>
</div>

<!-- 导航栏 -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="/">购物商城</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="/shopping">商品列表</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/cart">购物车</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/orders">我的订单</a>
                </li>
            </ul>
            <form class="d-flex search-box" action="/shopping" method="get">
                <input class="form-control me-2" type="search" name="keyword"
                       placeholder="搜索商品..."
                       value="${searchKeyword}">
                <button class="btn btn-outline-light" type="submit">搜索</button>
            </form>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <!-- 面包屑 -->
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="/">首页</a></li>
            <li class="breadcrumb-item active">商品列表</li>
        </ol>
    </nav>

    <!-- 分类筛选 -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="btn-group flex-wrap" role="group">
                <a href="/shopping" class="btn ${empty currentCategory ? 'btn-primary' : 'btn-outline-primary'}">全部商品</a>
                <a href="/shopping?category=家居" class="btn ${currentCategory == '家居' ? 'btn-primary' : 'btn-outline-primary'}">家居</a>
                <a href="/shopping?category=厨具" class="btn ${currentCategory == '厨具' ? 'btn-primary' : 'btn-outline-primary'}">厨具</a>
                <a href="/shopping?category=食品" class="btn ${currentCategory == '食品' ? 'btn-primary' : 'btn-outline-primary'}">食品</a>
                <a href="/shopping?category=书籍" class="btn ${currentCategory == '书籍' ? 'btn-primary' : 'btn-outline-primary'}">书籍</a>
            </div>
        </div>
    </div>

    <!-- 商品列表 -->
    <c:choose>
        <c:when test="${empty productList}">
            <div class="alert alert-warning text-center">
                <h4><i class="bi bi-box-seam"></i> 暂无商品</h4>
                <p>当前没有商品数据，请检查数据库连接或商品表是否有数据。</p>
                <p>数据库中应有10个商品，包括：德国进口不粘锅、日本旬刀厨师刀、特级初榨橄榄油等。</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="row">
                <c:forEach var="product" items="${productList}" varStatus="status">
                    <div class="col-xl-3 col-lg-4 col-md-6 mb-4">
                        <div class="card product-card h-100">
                            <!-- 商品图片 -->
                            <div class="position-relative">
                                <c:choose>
                                    <c:when test="${not empty product.imageUrl}">
                                        <img src="${product.imageUrl}" class="card-img-top" alt="${product.name}" onerror="this.src='https://via.placeholder.com/300x200?text=商品图片'">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="https://via.placeholder.com/300x200?text=${product.name}" class="card-img-top" alt="${product.name}">
                                    </c:otherwise>
                                </c:choose>

                                <!-- 分类标签 -->
                                <c:if test="${not empty product.category}">
                                    <span class="badge bg-primary category-badge">${product.category}</span>
                                </c:if>

                                <!-- 折扣标签 -->
                                <c:if test="${product.originalPrice > product.price}">
                                    <c:set var="discount" value="${(1 - product.price / product.originalPrice) * 100}"/>
                                    <span class="badge bg-danger position-absolute" style="top: 10px; right: 10px;">
                                            省<fmt:formatNumber value="${discount}" pattern="#"/>%
                                        </span>
                                </c:if>
                            </div>

                            <div class="card-body d-flex flex-column">
                                <!-- 商品名称 -->
                                <h5 class="card-title">${product.name}</h5>

                                <!-- 商品描述 -->
                                <p class="card-text text-muted small" style="min-height: 40px; overflow: hidden; text-overflow: ellipsis; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical;">
                                    <c:choose>
                                        <c:when test="${not empty product.description}">
                                            ${product.description}
                                        </c:when>
                                        <c:otherwise>
                                            暂无商品描述
                                        </c:otherwise>
                                    </c:choose>
                                </p>

                                <!-- 价格信息 -->
                                <div class="mb-2">
                                        <span class="price">
                                            ¥<fmt:formatNumber value="${product.price}" pattern="#,##0.00"/>
                                        </span>
                                    <c:if test="${product.originalPrice > 0 and product.originalPrice > product.price}">
                                        <del class="original-price ms-2">
                                            ¥<fmt:formatNumber value="${product.originalPrice}" pattern="#,##0.00"/>
                                        </del>
                                    </c:if>
                                </div>

                                <!-- 库存信息 -->
                                <div class="d-flex justify-content-between align-items-center small text-muted mb-3">
                                        <span>库存:
                                            <c:choose>
                                                <c:when test="${product.stock > 0}">
                                                    <span class="text-success">${product.stock}件</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-danger">缺货</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </span>
                                    <c:if test="${not empty product.createTime}">
                                        <span><fmt:formatDate value="${product.createTime}" pattern="yyyy-MM-dd"/></span>
                                    </c:if>
                                </div>

                                <!-- 操作按钮 -->
                                <div class="mt-auto">
                                    <div class="d-grid gap-2">
                                        <c:choose>
                                            <c:when test="${product.stock <= 0}">
                                                <button class="btn btn-secondary" disabled>已售罄</button>
                                            </c:when>
                                            <c:otherwise>
                                                <button class="btn btn-primary add-to-cart"
                                                        data-product-id="${product.id}"
                                                        data-product-name="${product.name}">
                                                    <i class="bi bi-cart-plus"></i> 加入购物车
                                                </button>
                                            </c:otherwise>
                                        </c:choose>
                                        <a href="/product/detail?id=${product.id}" class="btn btn-outline-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

    <!-- 商品详情显示 -->
    <c:if test="${not empty productList}">
        <div class="alert alert-info mt-3">
            <h5>数据库中的商品：</h5>
            <ul>
                <c:forEach var="product" items="${productList}">
                    <li>ID: ${product.id} | 名称: ${product.name} | 价格: ¥${product.price} | 库存: ${product.stock}</li>
                </c:forEach>
            </ul>
        </div>
    </c:if>
</div>

<!-- JavaScript -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // 加入购物车功能
    document.addEventListener('DOMContentLoaded', function() {
        const addToCartButtons = document.querySelectorAll('.add-to-cart');

        addToCartButtons.forEach(button => {
            button.addEventListener('click', function() {
                const productId = this.dataset.productId;
                const productName = this.dataset.productName;

                // 这里应该发送AJAX请求到服务器
                alert('已将 "' + productName + '" 加入购物车');

                // 实际项目中应该使用以下代码：
                /*
                fetch('/cart/add', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify({
                        productId: productId,
                        quantity: 1
                    })
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('商品已加入购物车');
                    } else {
                        alert('操作失败: ' + data.message);
                    }
                });
                */
            });
        });
    });
</script>
</body>
</html>