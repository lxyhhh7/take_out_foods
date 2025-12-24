<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>关于我们 - 美食网站</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 80px 0;
            margin-bottom: 50px;
        }
        .feature-icon {
            width: 60px;
            height: 60px;
            background: #f8f9fa;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
        }
        .team-card {
            transition: transform 0.3s;
            border: none;
            box-shadow: 0 2px 15px rgba(0,0,0,0.1);
        }
        .team-card:hover {
            transform: translateY(-5px);
        }
        .contact-info {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 30px;
        }
        .social-links a {
            color: #666;
            margin: 0 10px;
            font-size: 1.2em;
            transition: color 0.3s;
        }
        .social-links a:hover {
            color: #007bff;
        }
        .stat-number {
            font-size: 2.5em;
            font-weight: bold;
            color: #007bff;
        }
    </style>
</head>
<body>
<!-- 导航菜单 -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/index">
            <i class="fas fa-utensils"></i> 美食网站
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/index">首页</a>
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
                    <a class="nav-link active" href="${pageContext.request.contextPath}/contact">关于我们</a>
                </li>
            </ul>
            <ul class="navbar-nav">
                <li class="nav-item">
                        <span class="navbar-text me-3">
                            <i class="fas fa-user"></i> ${sessionScope.user.username}
                        </span>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/logout">
                        <i class="fas fa-sign-out-alt"></i> 退出
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- 英雄区域 -->
<section class="hero-section text-center">
    <div class="container">
        <h1 class="display-4 fw-bold mb-4">关于美食网站</h1>
        <p class="lead mb-4">致力于传播美食文化，分享烹饪乐趣，让每个人都能成为厨房里的艺术家</p>
        <a href="#contact" class="btn btn-light btn-lg">联系我们</a>
    </div>
</section>

<!-- 关于我们内容 -->
<div class="container">
    <!-- 网站简介 -->
    <section class="row align-items-center mb-5">
        <div class="col-lg-6">
            <h2 class="fw-bold mb-4">我们的故事</h2>
            <p class="lead">美食网站成立于2020年，是一个专注于美食分享和烹饪学习的平台。我们相信美食能够连接人心，传递温暖。</p>
            <p>从最初简单的菜谱分享，发展到如今拥有完整的美食生态圈，我们始终坚持以用户为中心，不断优化服务体验。</p>
            <p>我们的使命是让烹饪变得更简单、更有趣，让每个人都能在厨房中找到快乐。</p>
        </div>
        <div class="col-lg-6">

        </div>
    </section>

    <!-- 数据统计 -->
    <section class="row text-center mb-5 py-5 bg-light rounded">
        <div class="col-md-3">
            <div class="stat-number">1000+</div>
            <p>精品菜谱</p>
        </div>
        <div class="col-md-3">
            <div class="stat-number">500+</div>
            <p>教学视频</p>
        </div>
        <div class="col-md-3">
            <div class="stat-number">50,000+</div>
            <p>注册用户</p>
        </div>
        <div class="col-md-3">
            <div class="stat-number">5年</div>
            <p>运营经验</p>
        </div>
    </section>

    <!-- 核心价值 -->
    <section class="mb-5">
        <h2 class="text-center fw-bold mb-5">我们的核心价值</h2>
        <div class="row">
            <div class="col-md-4 text-center mb-4">
                <div class="feature-icon">
                    <i class="fas fa-heart text-primary fa-2x"></i>
                </div>
                <h4>热爱美食</h4>
                <p>我们对美食充满热情，致力于发现和分享世界各地的美味佳肴。</p>
            </div>
            <div class="col-md-4 text-center mb-4">
                <div class="feature-icon">
                    <i class="fas fa-users text-success fa-2x"></i>
                </div>
                <h4>社区共享</h4>
                <p>建立温暖的美食社区，让用户能够互相学习、分享烹饪心得。</p>
            </div>
            <div class="col-md-4 text-center mb-4">
                <div class="feature-icon">
                    <i class="fas fa-graduation-cap text-warning fa-2x"></i>
                </div>
                <h4>专业教学</h4>
                <p>提供专业的烹饪教学课程，帮助用户提升厨艺水平。</p>
            </div>
        </div>
    </section>

    <!-- 团队介绍 -->
    <section class="mb-5">
        <h2 class="text-center fw-bold mb-5">核心团队</h2>
        <div class="row">
            <div class="col-md-4 mb-4">
                <div class="card team-card text-center h-100">
                    <div class="card-body">

                        <h5 class="card-title">张三</h5>
                        <p class="text-muted">创始人 & CEO</p>
                        <p class="card-text">资深美食爱好者，拥有10年餐饮行业经验，致力于推广中华美食文化。</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="card team-card text-center h-100">
                    <div class="card-body">

                        <h5 class="card-title">李四</h5>
                        <p class="text-muted">首席厨师长</p>
                        <p class="card-text">国家特级厨师，擅长中西餐烹饪，负责课程内容研发和质量把控。</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="card team-card text-center h-100">
                    <div class="card-body">

                        <h5 class="card-title">王五</h5>
                        <p class="text-muted">技术总监</p>
                        <p class="card-text">负责平台技术架构和用户体验优化，确保网站稳定流畅运行。</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- 联系我们 -->
    <section id="contact" class="mb-5">
        <div class="row">
            <div class="col-lg-8">
                <h2 class="fw-bold mb-4">联系我们</h2>
                <form>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="name" class="form-label">姓名</label>
                            <input type="text" class="form-control" id="name" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="email" class="form-label">邮箱</label>
                            <input type="email" class="form-control" id="email" required>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label for="subject" class="form-label">主题</label>
                        <input type="text" class="form-control" id="subject" required>
                    </div>
                    <div class="mb-3">
                        <label for="message" class="form-label">留言内容</label>
                        <textarea class="form-control" id="message" rows="5" required></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">发送消息</button>
                </form>
            </div>
            <div class="col-lg-4">
                <div class="contact-info h-100">
                    <h4 class="mb-4">联系信息</h4>
                    <div class="mb-3">
                        <h6><i class="fas fa-map-marker-alt me-2"></i>地址</h6>
                        <p>北京市朝阳区美食大街123号</p>
                    </div>
                    <div class="mb-3">
                        <h6><i class="fas fa-phone me-2"></i>电话</h6>
                        <p>+86 10 8888 8888</p>
                    </div>
                    <div class="mb-3">
                        <h6><i class="fas fa-envelope me-2"></i>邮箱</h6>
                        <p>contact@meishi.com</p>
                    </div>
                    <div class="mb-3">
                        <h6><i class="fas fa-clock me-2"></i>工作时间</h6>
                        <p>周一至周五: 9:00-18:00</p>
                    </div>
                    <div class="social-links text-center">
                        <a href="#"><i class="fab fa-weixin"></i></a>
                        <a href="#"><i class="fab fa-weibo"></i></a>
                        <a href="#"><i class="fab fa-qq"></i></a>
                        <a href="#"><i class="fab fa-github"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- 地图 -->
    <section class="mb-5">
        <div class="ratio ratio-21x9">
            <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d244723.2343033673!2d116.2863858848878!3d39.90596332226405!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x35f052e17adc7b7d%3A0xe8f7e8e8e8e8e8e8!2z5YyX5Lqs5aSn5a6u5Y2X!5e0!3m2!1szh-CN!2scn!4v1234567890"
                    style="border:0;" allowfullscreen="" loading="lazy"></iframe>
        </div>
    </section>
</div>

<!-- 页脚 -->
<footer class="bg-dark text-light py-4">
    <div class="container">
        <div class="row">
            <div class="col-md-4">
                <h5>美食网站</h5>
                <p>分享美食，传递快乐</p>
            </div>
            <div class="col-md-4">
                <h5>快速链接</h5>
                <ul class="list-unstyled">
                    <li><a href="${pageContext.request.contextPath}/index" class="text-light">首页</a></li>
                    <li><a href="${pageContext.request.contextPath}/recipes" class="text-light">菜谱大全</a></li>
                    <li><a href="${pageContext.request.contextPath}/make" class="text-light">美食教学</a></li>
                </ul>
            </div>
            <div class="col-md-4">
                <h5>关注我们</h5>
                <div class="social-links">
                    <a href="#" class="text-light me-3"><i class="fab fa-weixin"></i></a>
                    <a href="#" class="text-light me-3"><i class="fab fa-weibo"></i></a>
                    <a href="#" class="text-light"><i class="fab fa-qq"></i></a>
                </div>
            </div>
        </div>
        <hr class="my-4">
        <div class="text-center">
            <p>&copy; 2023 美食网站. 保留所有权利. | <a href="#" class="text-light">隐私政策</a> | <a href="#" class="text-light">服务条款</a></p>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // 简单的表单验证
    document.querySelector('form').addEventListener('submit', function(e) {
        e.preventDefault();
        const name = document.getElementById('name').value;
        const email = document.getElementById('email').value;
        const message = document.getElementById('message').value;

        if (name && email && message) {
            alert('感谢您的留言！我们会尽快回复您。');
            this.reset();
        } else {
            alert('请填写所有必填字段！');
        }
    });
</script>
</body>
</html>