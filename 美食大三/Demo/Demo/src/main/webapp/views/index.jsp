<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>美食家</title>
    <!-- 引入 jQuery（必须在 Bootstrap 之前） -->
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>

    <!-- 引入 Bootstrap 的 JS 文件（在 jQuery 之后） -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/js/bootstrap.bundle.min.js"></script>
    <!-- 本地资源引入 -->
    <script src="${pageContext.request.contextPath}/js/script3.js"></script>
    <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style3.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css?family=Montserrat:400,700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://fonts.googleapis.com/css?family=Roboto:400,700&display=swap" rel="stylesheet">
</head>

<body>

<!-- 融合后的导航栏 -->
<nav class="navbar navbar-expand-lg navbar-dark" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 15px 0; position: sticky; top: 0; z-index: 1000; box-shadow: 0 4px 20px rgba(0,0,0,0.15);">
    <div class="container-fluid" style="max-width: 1200px;">
        <!-- 网站标题 -->
        <a class="navbar-brand" href="${pageContext.request.contextPath}/index" style="font-size: 1.8rem; font-weight: 700; font-family: 'Playfair Display', serif;">
            美食家
        </a>

        <!-- 移动端菜单按钮 -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- 导航菜单 -->
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/index">首页</a>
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
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/contact">关于我们</a>
                </li>
            </ul>

            <!-- 搜索框 -->
            <form class="d-flex me-3" action="${pageContext.request.contextPath}/search" method="get">
                <input id="searchKeyword" class="form-control me-2" type="search" name="keyword" placeholder="搜索食谱、菜谱、商品..." aria-label="Search" required>
                <button class="btn btn-outline-light" type="submit">搜索</button>
            </form>
            <!-- 新增：搜索结果展示区（放在搜索框下方，保留 Bootstrap 布局） -->
            <div id="searchResultContainer" class="mt-3 row"></div>
            <!-- 新增：加载中提示 -->
            <div id="searchLoading" class="mt-2 text-light" style="display: none;">正在搜索...</div>
            <!-- 用户信息区域 -->

            <div class="user-info">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <!-- 已登录状态 -->
                        <div class="d-flex align-items-center gap-3">
                            <span class="text-white" style="font-size: 1rem;">
                                欢迎，${sessionScope.user.realName != null ? sessionScope.user.realName : sessionScope.user.username}
                            </span>
                            <a href="${pageContext.request.contextPath}/user/detail" class="btn btn-outline-light btn-sm">
                                个人中心
                            </a>
                            <a href="${pageContext.request.contextPath}/logout" class="btn btn-light btn-sm"
                               style="background: linear-gradient(45deg, #ff6b6b, #ee5a24); border: none;">
                                退出登录
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <!-- 未登录状态 -->
                        <div class="d-flex gap-2">
                            <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-light btn-sm">
                                登录
                            </a>
                            <a href="${pageContext.request.contextPath}/register" class="btn btn-light btn-sm"
                               style="background: linear-gradient(45deg, #667eea, #764ba2); border: none;">
                                注册
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</nav>

<!--轮播图-->
<div class="carousel-container">

    <div class="carousel" id="carousel">
        <!-- 第一组图片 -->
        <div class="carousel-group">
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/chinese/fo_tiao.jpg" alt="图片1">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/chinese/kai_shui_bai_cai.jpg" alt="图片2">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/chinese/tang_cu_li_ji.jpg" alt="图片3">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/chinese/hong_hua_xie.jpg" alt="图片4">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/chinese/la_wei_he_zheng.jpg" alt="图片5">
            </div>
        </div>
        <!-- 第二组图片 -->
        <div class="carousel-group">
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/west/pi_sa.jpg" alt="图片1">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/west/e_gan.jpg" alt="图片2">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/west/hong_jiu.jpg" alt="图片3">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/west/hai_xian_fan.jpg" alt="图片4">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/west/mei_shi.jpg" alt="图片5">
            </div>
        </div>
        <!-- 第三组图片 -->
        <div class="carousel-group">
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/sweet/shuang_pi_nai.jpg" alt="图片1">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/sweet/tang_hu_lu.jpg" alt="图片2">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/sweet/wan_dou_huang.jpg" alt="图片3">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/sweet/mi_hua_tang.jpg" alt="图片4">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/sweet/ou_fen.jpg" alt="图片5">
            </div>
        </div>
        <!-- 第四组图片 -->
        <div class="carousel-group">
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/jan/he_guo_zi.jpg" alt="图片1">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/jan/tian_fu_luo.jpg" alt="图片2">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/jan/sou_si.jpg" alt="图片3">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/jan/tong_luo_shao.jpg" alt="图片4">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/images/jan/bai_shao_man_yu.jpg" alt="图片5">
            </div>
        </div>
    </div>
    <div class="indicators" id="indicators"></div>
    <button class="prev carousel-button" onclick="moveSlide(-1)">&#10094;</button>
    <button class="next carousel-button" onclick="moveSlide(1)">&#10095;</button>
</div>

<!-- 内容区域 -->
<div class="container mt-3">
    <!-- 特色菜品展示 -->

    <!-- 热门菜谱板块 -->
    <div class="row">
        <div class="col-md-4">
            <div class="sidebar popular" style="background-color: pink;">
                <h3><i class="fa-brands fa-instagram"></i>热门菜谱</h3>
                <ul class="list-unstyled">
                    <li><a href="#">中式美食</a></li>
                    <li><a href="#">西式美食</a></li>
                    <li><a href="#">日式料理</a></li>
                    <li><a href="#">了解更多...</a></li>
                </ul>
            </div>
        </div>

        <!-- 食材推荐板块 -->
        <div class="col-md-4">
            <div class="sidebar ingredients" style="background-color: greenyellow;">
                <h3><i class="fa-solid fa-utensils"></i>食材推荐</h3>
                <ul class="list-unstyled">
                    <li><a href="#">土豆</a></li>
                    <li><a href="#">西红柿</a></li>
                    <li><a href="#">黑木耳</a></li>
                    <li><a href="#">了解更多...</a></li>
                </ul>
            </div>
        </div>

        <!-- 购物车板块 -->
        <div class="col-md-4">
            <div class="sidebar new-section" style="background-color: blanchedalmond;">
                <h3><i class="fa-solid fa-cart-shopping"></i>购物商城</h3>
                <ul class="list-unstyled">
                    <li><a href="#">速食牛排</a></li>
                    <li><a href="#">新鲜肉质品</a></li>
                    <li><a href="#">同城送货上门</a></li>
                    <li><a href="#">更多...</a></li>
                </ul>
            </div>
        </div>
    </div>

    <!-- 美食分类导航板块 -->
    <div class="row mt-4">
        <div class="col-md-12">
            <div class="food-categories">
                <h3>美食分类导航</h3>
                <div class="category-list">
                    <div class="category-tabs">
                        <a href="#" class="category-item active" data-category="chinese-food">中式美食</a>
                        <a href="#" class="category-item" data-category="western-food">西式美食</a>
                        <a href="#" class="category-item" data-category="japanese-food">日式美食</a>
                        <a href="#" class="category-item" data-category="korean-food">韩式美食</a>
                        <a href="#" class="category-item" data-category="dessert">甜品点心</a>
                        <a href="#" class="category-item" data-category="vegetarian">素食佳肴</a>
                        <a href="#" class="category-item" data-category="seafood">海鲜料理</a>
                    </div>
                    <div class="category-content" id="chinese-food-content" style="display: block">
                        <!-- 中式美食内容 -->
                        <div class="row">
                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/chinese/bei_jing_kao_ya.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">北京烤鸭</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/chinese/dong_po.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">东坡肉</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/chinese/ma_po_dou_fu.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">四川麻婆豆腐</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/chinese/qing_zheng.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">清蒸武昌鱼</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/chinese/dong_an.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">东安子鸡</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/chinese/la_wei_he_zheng.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">腊味合蒸</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/chinese/la_zi_ji.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">辣子鸡</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/chinese/kai_shui_bai_cai.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">开水白菜</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>


                    <div class="category-content" id="western-food-content" style="display: none;">
                        <!-- 西式美食内容 -->
                        <div class="row">

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/west/huo_tui.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">伊比利亚火腿</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/west/tu_er_qi.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">土耳其烤肉</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/west/zhu_jiao.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">德国猪脚</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/west/xiang_chang.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">德国香肠</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/west/pi_sa.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">意大利披萨</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/west/niu_pai.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">意大利牛排</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/west/yi_da_li_mian.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">意大利面</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/west/yi_cai.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">意大利菜肴</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>

                    <div class="category-content" id="japanese-food-content" style="display: none;">
                        <!-- 日式美食内容 -->
                        <div class="row">

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/jan/he_guo_zi.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">和果子</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/jan/ga_li_fan.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">咖喱饭</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/jan/tian_fu_luo.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">天妇罗</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/jan/sou_si.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">寿司</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/jan/la_mian.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">拉面</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/jan/yang_geng.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">羊羹</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/jan/tong_luo_shao.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">铜锣烧</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/jan/bai_shao_man_yu.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">白烧鳗鱼</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                        </div>

                    </div>
                    <div class="category-content" id="korean-food-content" style="display: none;">
                        <!-- 韩式美食内容 -->

                        <div class="row">

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/han/leng_mian.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">冷面</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/han/cen_ji_tang.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">参鸡汤</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/han/chao_nian_gao.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">炒年糕</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/han/shi_ban_ban_fan.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">石板拌饭</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/han/ji_kuai.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">韩式蒜香鸡块</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/han/yu_bin_guo.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">韩式鱼饼锅</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/han/han_shi_tian_ping.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">韩式甜品</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/han/bin_gan.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">韩式饼干</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                        </div>

                    </div>
                    <div class="category-content" id="dessert-content" style="display: none;">
                        <!-- 甜品点心内容 -->

                        <div class="row">

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sweet/wan_dou_huang.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">北京豌豆黄</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sweet/tang_hu_lu.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">哈尔滨糖葫芦</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sweet/tang_hua.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">天津糖画</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sweet/shuang_pi_nai.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">广州双皮奶</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sweet/tang_gao.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">成都担担糖糕</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sweet/tuan_zi.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">扬州富贵团子</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sweet/ou_fen.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">杭州西湖藕粉</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sweet/tang_yu_miao.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">苏州桂花糖芋苗</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="category-content" id="vegetarian-content" style="display: none;">
                        <!-- 素食佳肴内容 -->

                        <div class="row">

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/su/hua_sheng.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">樱桃花生</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/su/ye_zi.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">海南椰子船</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/su/sheng_cai.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">白灼生菜</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/su/dou_fu.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">肉桂烤豆腐</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/su/cao_gu.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">草菇烧笋</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/su/zeng_dou_fu.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">蒸豆腐</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/su/huang_gua.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">辣黄瓜</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>

                    <div class="category-content" id="seafood-content" style="display: none;">
                        <!-- 海鲜料理内容 -->

                        <div class="row">

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sea/hai_xian_da_ka.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">海鲜大咖</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sea/xie.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">清蒸梭子蟹</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sea/bai_zhuo_xia.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">白灼东方对虾</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sea/dai_yu.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">糖醋带鱼</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sea/hai_dan.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">紫海胆</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sea/xi_ban_ya.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">西班牙红魔虾</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sea/hai_shen.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">佛跳墙</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-3">
                                <div class="card recipe-card">
                                    <img src="${pageContext.request.contextPath}/images/sea/xia_ren.jpg" class="card-img-top" alt="...">
                                    <div class="card-body">
                                        <h5 class="card-title">龙井虾仁</h5>
                                        <a href="#" class="btn btn-primary">查看详情</a>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 特色小吃 -->
    <div class="container mt-3">
        <h3 style="text-align: center;"><b>各地特色小吃</b></h3><br>
        <!-- 食谱卡片 -->
        <div class="row">
            <div class="col-md-3">
                <div class="card recipe-card">
                    <img src="${pageContext.request.contextPath}/images/te/xiao_long_bao.jpg" class="card-img-top" alt="...">
                    <div class="card-body">
                        <h5 class="card-title">小笼包</h5>
                        <a href="#" class="btn btn-primary">查看详情</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card recipe-card">
                    <img src="${pageContext.request.contextPath}/images/te/liang_pi.jpg" class="card-img-top" alt="...">
                    <div class="card-body">
                        <h5 class="card-title">凉皮</h5>
                        <a href="#" class="btn btn-primary">查看详情</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card recipe-card">
                    <img src="${pageContext.request.contextPath}/images/te/jian_jiao_zi.jpg" class="card-img-top" alt="...">
                    <div class="card-body">
                        <h5 class="card-title">煎饺子</h5>
                        <a href="#" class="btn btn-primary">查看详情</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card recipe-card">
                    <img src="${pageContext.request.contextPath}/images/te/zang_yu.jpg" class="card-img-top" alt="...">
                    <div class="card-body">
                        <h5 class="card-title">章鱼小丸子</h5>
                        <a href="#" class="btn btn-primary">查看详情</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 原有JSP的数据显示部分 -->
    <div style="margin-top: 50px;">
        <h2 class="page-title" style="font-size: 36px; color: #2c3e50; margin-bottom: 40px; text-align: center; font-family: 'Playfair Display', 'Georgia', serif; font-weight: 500; position: relative; padding-bottom: 15px;">
            精选美食
        </h2>

        <c:if test="${empty foods}">
            <div class="empty-message" style="text-align: center; color: #95a5a6; font-size: 18px; padding: 60px; background: white; border-radius: 16px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); font-style: italic;">
                <p>🍽️ 暂无美食信息，请稍后再来品尝</p>
            </div>
        </c:if>

        <div class="food-grid" style="display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 30px; margin-bottom: 50px;">
            <c:forEach var="food" items="${foods}">
                <div class="food-card" style="background: white; border-radius: 16px; overflow: hidden; box-shadow: 0 5px 20px rgba(0,0,0,0.08); transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275); position: relative; border: 1px solid #f0e6d2;">
                    <div class="food-content" style="padding: 25px;">
                        <div class="food-title" style="font-size: 22px; color: #2c3e50; margin-bottom: 12px; font-weight: 600; font-family: 'Playfair Display', 'Georgia', serif; line-height: 1.3;">${food.title}</div>
                        <div class="food-info" style="color: #7f8c8d; margin-bottom: 8px; font-size: 14px; display: flex; align-items: center; gap: 8px;">
                            <strong style="color: #34495e; font-weight: 500; min-width: 70px; display: inline-block;">主厨：</strong>${food.author}
                        </div>
                        <c:if test="${not empty food.publisher}">
                            <div class="food-info" style="color: #7f8c8d; margin-bottom: 8px; font-size: 14px; display: flex; align-items: center; gap: 8px;">
                                <strong style="color: #34495e; font-weight: 500; min-width: 70px; display: inline-block;">餐厅：</strong>${food.publisher}
                            </div>
                        </c:if>
                        <c:if test="${not empty food.isbn}">
                            <div class="food-info" style="color: #7f8c8d; margin-bottom: 8px; font-size: 14px; display: flex; align-items: center; gap: 8px;">
                                <strong style="color: #34495e; font-weight: 500; min-width: 70px; display: inline-block;">编号：</strong>${food.isbn}
                            </div>
                        </c:if>
                        <c:if test="${not empty food.publishDate}">
                            <div class="food-meta" style="display: flex; justify-content: space-between; align-items: center; margin-top: 15px; padding-top: 15px; border-top: 1px solid #f8f4e9;">
                                <div class="food-badge" style="background: linear-gradient(135deg, #e74c3c, #c0392b); color: white; padding: 4px 12px; border-radius: 20px; font-size: 12px; font-weight: 500;">
                                    <fmt:formatDate value="${food.publishDate}" pattern="yyyy年MM月"/>
                                </div>
                                <div class="food-price" style="color: #e74c3c; font-size: 24px; font-weight: 700; margin-top: 15px; text-align: right; font-family: 'Playfair Display', 'Georgia', serif; position: relative;">${food.price}</div>
                            </div>
                        </c:if>
                        <c:if test="${empty food.publishDate and not empty food.price}">
                            <div class="food-price" style="color: #e74c3c; font-size: 24px; font-weight: 700; margin-top: 15px; text-align: right; font-family: 'Playfair Display', 'Georgia', serif; position: relative;">${food.price}</div>
                        </c:if>
                        <c:if test="${not empty food.description}">
                            <div class="food-description" style="color: #7f8c8d; font-size: 14px; margin-top: 15px; line-height: 1.7; display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden; padding-top: 15px; border-top: 1px dashed #f0e6d2;">${food.description}</div>
                        </c:if>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>

<!-- Bootstrap JavaScript (本地) -->
<script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>

<!-- 自定义JavaScript文件 -->
<script src="${pageContext.request.contextPath}/js/script3.js"></script>
<script src="${pageContext.request.contextPath}/js/index-main.js"></script>

<script>
    // 页面加载完成后初始化
    document.addEventListener('DOMContentLoaded', function() {

        // 在页面中添加这个JavaScript代码
        document.addEventListener('DOMContentLoaded', function() {
            const categoryItems = document.querySelectorAll('.category-item');
            const categoryContents = document.querySelectorAll('.category-content');

            console.log('初始化分类导航，找到标签:', categoryItems.length, '找到内容:', categoryContents.length);

            categoryItems.forEach(item => {
                item.addEventListener('click', function(e) {
                    e.preventDefault();

                    // 获取点击的分类
                    const text = this.textContent.trim();
                    const idMap = {
                        '中式美食': 'chinese-food',
                        '西式美食': 'western-food',
                        '日式美食': 'japanese-food',
                        '韩式美食': 'korean-food',
                        '甜品点心': 'dessert',
                        '素食佳肴': 'vegetarian',
                        '海鲜料理': 'seafood'
                    };

                    const categoryId = idMap[text];
                    if (!categoryId) return;

                    // 移除所有激活状态
                    categoryItems.forEach(i => i.classList.remove('active'));

                    // 隐藏所有内容
                    categoryContents.forEach(content => {
                        content.classList.remove('active');
                        // 使用内联样式确保优先级
                        content.style.display = 'none';
                    });

                    // 激活当前
                    this.classList.add('active');

                    // 显示对应内容
                    const targetContent = document.getElementById(categoryId + '-content');
                    if (targetContent) {
                        targetContent.classList.add('active');
                        // 使用内联样式确保显示
                        targetContent.style.display = 'block';
                        console.log('显示:', categoryId);
                    }
                });
            });

            // 默认显示第一个
            if (categoryItems.length > 0) {
                const firstItem = categoryItems[0];
                const firstText = firstItem.textContent.trim();
                const idMap = {
                    '中式美食': 'chinese-food',
                    '西式美食': 'western-food',
                    '日式美食': 'japanese-food',
                    '韩式美食': 'korean-food',
                    '甜品点心': 'dessert',
                    '素食佳肴': 'vegetarian',
                    '海鲜料理': 'seafood'
                };

                const categoryId = idMap[firstText];
                if (categoryId) {
                    const targetContent = document.getElementById(categoryId + '-content');
                    if (targetContent) {
                        targetContent.style.display = 'block';
                        targetContent.classList.add('active');
                        firstItem.classList.add('active');
                    }
                }
            }
        });
        // 分类切换功能
        var categoryItems = document.querySelectorAll('.category-item');
        categoryItems.forEach(function(item) {
            item.addEventListener('click', function(e) {
                e.preventDefault();

                // 移除所有激活状态
                categoryItems.forEach(function(i) {
                    i.classList.remove('active');
                });

                // 激活当前项
                this.classList.add('active');

                // 切换内容显示
                var category = this.getAttribute('data-category');
                var contents = document.querySelectorAll('.category-content');
                contents.forEach(function(content) {
                    content.style.display = 'none';
                });

                var activeContent = document.getElementById(category + '-content');
                if (activeContent) {
                    activeContent.style.display = 'block';
                }
            });
        });
    });
</script>
</body>
</html>