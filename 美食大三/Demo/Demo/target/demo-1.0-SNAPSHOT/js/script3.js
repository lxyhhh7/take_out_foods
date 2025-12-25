/**
 * 美食网站功能脚本
 * 整合了原有功能和INDEX4专属功能，保留原有登录逻辑
 */

// 全局变量
let currentSlide = 0;
let autoPlayInterval;

/**
 * 主初始化函数
 */
function initPage() {
    console.log('初始化美食网站...');

    // 初始化通用功能
    initCommonFeatures();

    // 初始化INDEX4专属功能
    if (document.getElementById('index4-carousel-container')) {
        initIndex4Features();
    }

    // 初始化其他页面功能
    initOtherFeatures();
}

/**
 * 初始化通用功能
 */
function initCommonFeatures() {
    console.log('初始化通用功能...');
    initNavigation();
    initCarousel();
    initCardAnimations();
    initInteractiveEffects();
    initLazyLoading();
}

/**
 * 初始化INDEX4专属功能
 */
function initIndex4Features() {
    console.log('初始化INDEX4功能...');
    Index4Carousel.init();
    initIndex4Animations();
    initIndex4TouchSupport();
}

/**
 * 初始化其他页面功能
 */
function initOtherFeatures() {
    console.log('初始化其他功能...');
    // 可以根据需要添加其他页面的特定功能
}

/**
 * 导航栏功能
 */
function initNavigation() {
    console.log('初始化导航栏...');

    // 移动端菜单切换
    const mobileMenuBtn = document.getElementById('mobileMenuBtn');
    const navMenu = document.getElementById('navMenu');

    if (mobileMenuBtn && navMenu) {
        mobileMenuBtn.addEventListener('click', function() {
            navMenu.classList.toggle('active');
            this.innerHTML = navMenu.classList.contains('active') ? '✕' : '☰';
        });
    }

    // 导航链接激活状态
    const navLinks = document.querySelectorAll('.nav-link');
    const currentPage = window.location.pathname.split('/').pop();

    navLinks.forEach(link => {
        // 移除所有激活状态
        link.classList.remove('active');

        // 根据当前页面设置激活状态
        if (link.getAttribute('href') === currentPage ||
            (currentPage === 'index.jsp' && link.getAttribute('href') === 'index.jsp')) {
            link.classList.add('active');
        }

        // 点击链接时设置激活状态
        link.addEventListener('click', function(e) {
            if (this.getAttribute('href').startsWith('#')) {
                e.preventDefault();
                const targetId = this.getAttribute('href').substring(1);
                scrollToElement(targetId, 80);
            } else {
                navLinks.forEach(l => l.classList.remove('active'));
                this.classList.add('active');
            }

            // 移动端点击后关闭菜单
            if (window.innerWidth <= 768 && navMenu) {
                navMenu.classList.remove('active');
                if (mobileMenuBtn) {
                    mobileMenuBtn.innerHTML = '☰';
                }
            }
        });
    });

    // 窗口大小变化时调整菜单
    window.addEventListener('resize', debounce(() => {
        if (window.innerWidth > 768 && navMenu) {
            navMenu.classList.remove('active');
            if (mobileMenuBtn) {
                mobileMenuBtn.innerHTML = '☰';
            }
        }
    }, 250));

    // 点击页面其他区域关闭移动端菜单
    document.addEventListener('click', function(e) {
        if (window.innerWidth <= 768 && navMenu && mobileMenuBtn) {
            if (!navMenu.contains(e.target) && !mobileMenuBtn.contains(e.target)) {
                navMenu.classList.remove('active');
                mobileMenuBtn.innerHTML = '☰';
            }
        }
    });

    // 导航栏滚动效果
    window.addEventListener('scroll', throttle(() => {
        const header = document.querySelector('.header');
        if (header) {
            if (window.scrollY > 50) {
                header.classList.add('scrolled');
            } else {
                header.classList.remove('scrolled');
            }
        }
    }, 100));
}

/**
 * INDEX4轮播图功能
 */
const Index4Carousel = {
    totalSlides: 3,
    autoPlayInterval: null,
    autoPlayDelay: 5000,
    isPlaying: true,

    init() {
        console.log('初始化INDEX4轮播图...');
        this.createNavigationDots();
        this.startAutoPlay();
        this.bindArrowButtons();
        this.bindDotNavigation();
        this.bindExploreButtons();
        this.bindOrderButtons();
    },

    createNavigationDots() {
        const navContainer = document.getElementById('index4-carousel-nav');
        if (!navContainer) return;

        navContainer.innerHTML = '';

        for (let i = 0; i < this.totalSlides; i++) {
            const dot = document.createElement('div');
            dot.className = 'index4-nav-dot' + (i === 0 ? ' active' : '');
            dot.dataset.index = i;
            navContainer.appendChild(dot);
        }
    },

    moveSlide(direction) {
        const newIndex = (this.currentSlide + direction + this.totalSlides) % this.totalSlides;
        this.goToSlide(newIndex);
    },

    goToSlide(index) {
        if (index < 0 || index >= this.totalSlides) return;

        const carousel = document.getElementById('index4-carousel');
        const dots = document.querySelectorAll('.index4-nav-dot');

        if (!carousel) return;

        this.currentSlide = index;
        carousel.style.transform = `translateX(-${index * 100}%)`;

        dots.forEach((dot, i) => {
            dot.classList.toggle('active', i === index);
        });
    },

    startAutoPlay() {
        this.autoPlayInterval = setInterval(() => {
            this.moveSlide(1);
        }, this.autoPlayDelay);

        // 鼠标悬停时暂停自动播放
        const container = document.getElementById('index4-carousel-container');
        if (container) {
            container.addEventListener('mouseenter', () => {
                this.pauseAutoPlay();
            });

            container.addEventListener('mouseleave', () => {
                this.resumeAutoPlay();
            });
        }
    },

    pauseAutoPlay() {
        if (this.isPlaying) {
            clearInterval(this.autoPlayInterval);
            this.isPlaying = false;
        }
    },

    resumeAutoPlay() {
        if (!this.isPlaying) {
            this.autoPlayInterval = setInterval(() => {
                this.moveSlide(1);
            }, this.autoPlayDelay);
            this.isPlaying = true;
        }
    },

    bindArrowButtons() {
        const prevBtn = document.querySelector('.index4-carousel-arrow.prev');
        const nextBtn = document.querySelector('.index4-carousel-arrow.next');

        if (prevBtn) {
            prevBtn.addEventListener('click', () => this.moveSlide(-1));
        }

        if (nextBtn) {
            nextBtn.addEventListener('click', () => this.moveSlide(1));
        }
    },

    bindDotNavigation() {
        document.addEventListener('click', (e) => {
            if (e.target.classList.contains('index4-nav-dot')) {
                const index = parseInt(e.target.dataset.index);
                this.goToSlide(index);
            }
        });
    },

    bindExploreButtons() {
        document.addEventListener('click', (e) => {
            if (e.target.classList.contains('index4-btn-explore')) {
                const slideIndex = this.currentSlide;
                let targetPage = '';

                switch(slideIndex) {
                    case 0:
                        targetPage = 'recipes.html';
                        break;
                    case 1:
                        targetPage = 'make.html';
                        break;
                    case 2:
                        targetPage = 'shopping.html';
                        break;
                }

                if (targetPage) {
                    window.location.href = targetPage;
                } else {
                    this.showMessage('开始探索美食世界！', 'success');
                }
            }
        });
    },

    bindOrderButtons() {
        document.addEventListener('click', (e) => {
            if (e.target.classList.contains('index4-btn-order')) {
                const dishCard = e.target.closest('.index4-dish-card');
                if (dishCard) {
                    const dishName = dishCard.querySelector('h5')?.textContent || '该菜品';
                    this.showMessage(`已为您添加 "${dishName}" 的菜谱查看需求！`, 'success');
                }
            }
        });
    },

    showMessage(message, type = 'info') {
        showMessage(type, message);
    }
};

/**
 * 初始化INDEX4动画效果
 */
function initIndex4Animations() {
    console.log('初始化INDEX4动画...');

    // 服务卡片动画
    const serviceCards = document.querySelectorAll('.index4-service-card');
    serviceCards.forEach((card, index) => {
        card.style.animationDelay = `${index * 0.2}s`;
        animateElement(card, 'fadeIn');
    });

    // 菜品卡片动画
    const dishCards = document.querySelectorAll('.index4-dish-card');
    dishCards.forEach((card, index) => {
        card.style.animationDelay = `${index * 0.15}s`;
        animateElement(card, 'fadeIn');
    });
}

/**
 * 初始化INDEX4触摸支持
 */
function initIndex4TouchSupport() {
    const carouselContainer = document.getElementById('index4-carousel-container');
    if (!carouselContainer) return;

    let touchStartX = 0;
    let touchEndX = 0;

    carouselContainer.addEventListener('touchstart', (e) => {
        touchStartX = e.touches[0].clientX;
    });

    carouselContainer.addEventListener('touchend', (e) => {
        touchEndX = e.changedTouches[0].clientX;
        handleSwipe(touchStartX, touchEndX);
    });

    function handleSwipe(startX, endX) {
        const diff = endX - startX;
        const minSwipeDistance = 50;

        if (Math.abs(diff) > minSwipeDistance) {
            if (diff > 0) {
                Index4Carousel.moveSlide(-1); // 向左滑动
            } else {
                Index4Carousel.moveSlide(1); // 向右滑动
            }
        }
    }
}

/**
 * 轮播图功能（原有）
 */
function initCarousel() {
    const carousel = document.getElementById('carousel');
    const indicators = document.getElementById('indicators');
    const totalSlides = document.querySelectorAll('.carousel-group')?.length || 0;

    if (!carousel || totalSlides === 0) return;

    // 创建指示器
    if (indicators) {
        for (let i = 0; i < totalSlides; i++) {
            const indicator = document.createElement('div');
            indicator.className = 'indicator' + (i === 0 ? ' active' : '');
            indicator.addEventListener('click', () => goToSlide(i));
            indicators.appendChild(indicator);
        }
    }

    // 设置轮播图自动播放
    startAutoPlay();

    // 添加鼠标悬停控制
    const carouselContainer = document.querySelector('.carousel-container');
    if (carouselContainer) {
        carouselContainer.addEventListener('mouseenter', () => {
            clearInterval(autoPlayInterval);
        });

        carouselContainer.addEventListener('mouseleave', () => {
            startAutoPlay();
        });
    }
}

/**
 * 跳转到指定幻灯片
 */
function goToSlide(index) {
    const carousel = document.getElementById('carousel');
    const indicators = document.querySelectorAll('.indicator');
    const totalSlides = document.querySelectorAll('.carousel-group').length;

    if (!carousel) return;

    currentSlide = index;
    carousel.style.transform = `translateX(-${index * 100}%)`;

    indicators.forEach((indicator, i) => {
        indicator.classList.toggle('active', i === currentSlide);
    });
}

/**
 * 移动到下一个或上一个幻灯片
 */
function moveSlide(direction) {
    const totalSlides = document.querySelectorAll('.carousel-group').length;
    const nextIndex = (currentSlide + direction + totalSlides) % totalSlides;
    goToSlide(nextIndex);
}

/**
 * 开始自动播放
 */
function startAutoPlay() {
    clearInterval(autoPlayInterval);
    autoPlayInterval = setInterval(() => {
        moveSlide(1);
    }, 5000);
}

/**
 * 初始化卡片动画效果
 */
function initCardAnimations() {
    const foodCards = document.querySelectorAll('.food-card');
    foodCards.forEach((card, index) => {
        card.style.animationDelay = `${index * 0.1}s`;
        animateElement(card, 'fadeIn');

        // 添加悬停效果
        card.addEventListener('mouseenter', function() {
            this.style.transform = 'translateY(-8px) scale(1.02)';
            this.style.boxShadow = '0 12px 30px rgba(0, 0, 0, 0.15)';
        });

        card.addEventListener('mouseleave', function() {
            this.style.transform = 'translateY(0) scale(1)';
            this.style.boxShadow = '0 5px 20px rgba(0, 0, 0, 0.08)';
        });
    });
}

/**
 * 元素动画函数
 */
function animateElement(element, animationName) {
    element.classList.add('animated');
    element.style.animationName = animationName;
}

/**
 * 初始化交互效果
 */
function initInteractiveEffects() {
    console.log('初始化交互效果...');

    // 平滑滚动到锚点
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function(e) {
            e.preventDefault();
            const targetId = this.getAttribute('href');
            if (targetId === '#') return;

            const targetElement = document.querySelector(targetId);
            if (targetElement) {
                targetElement.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });

    // 表单验证（如果有表单的话）
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        form.addEventListener('submit', function(e) {
            const inputs = this.querySelectorAll('input[required], textarea[required]');
            let isValid = true;

            inputs.forEach(input => {
                if (!input.value.trim()) {
                    isValid = false;
                    input.style.borderColor = '#e74c3c';

                    // 添加错误提示
                    if (!input.nextElementSibling?.classList.contains('error-message')) {
                        const errorMsg = document.createElement('div');
                        errorMsg.className = 'error-message';
                        errorMsg.textContent = '此字段不能为空';
                        errorMsg.style.color = '#e74c3c';
                        errorMsg.style.fontSize = '12px';
                        errorMsg.style.marginTop = '5px';
                        input.parentNode.appendChild(errorMsg);
                    }
                } else {
                    input.style.borderColor = '';
                    const errorMsg = input.parentNode.querySelector('.error-message');
                    if (errorMsg) errorMsg.remove();
                }
            });

            if (!isValid) {
                e.preventDefault();
                return false;
            }
        });
    });
}

/**
 * 显示消息提示
 */
function showMessage(type, message) {
    const messageContainer = document.getElementById('message-container') || createMessageContainer();

    const messageElement = document.createElement('div');
    messageElement.className = `alert alert-${type}`;
    messageElement.textContent = message;
    messageElement.style.cssText = `
        opacity: 0;
        transform: translateX(100px);
        transition: all 0.3s ease;
    `;

    messageContainer.appendChild(messageElement);

    // 显示动画
    setTimeout(() => {
        messageElement.style.opacity = '1';
        messageElement.style.transform = 'translateX(0)';
    }, 10);

    // 3秒后自动消失
    setTimeout(() => {
        messageElement.style.opacity = '0';
        messageElement.style.transform = 'translateX(100px)';
        setTimeout(() => {
            if (messageElement.parentNode) {
                messageElement.parentNode.removeChild(messageElement);
            }
        }, 300);
    }, 3000);
}

/**
 * 创建消息容器
 */
function createMessageContainer() {
    const container = document.createElement('div');
    container.id = 'message-container';
    container.className = 'message-container';
    document.body.appendChild(container);
    return container;
}

/**
 * 图片懒加载
 */
function initLazyLoading() {
    const images = document.querySelectorAll('img[data-src]');

    if ('IntersectionObserver' in window) {
        const imageObserver = new IntersectionObserver((entries, observer) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const img = entry.target;
                    img.src = img.dataset.src;
                    img.onload = () => {
                        img.removeAttribute('data-src');
                        img.style.opacity = '1';
                    };
                    imageObserver.unobserve(img);
                }
            });
        }, {
            rootMargin: '50px 0px',
            threshold: 0.1
        });

        images.forEach(img => {
            img.style.opacity = '0';
            img.style.transition = 'opacity 0.3s ease';
            imageObserver.observe(img);
        });
    } else {
        // 不支持IntersectionObserver的回退方案
        images.forEach(img => {
            img.src = img.dataset.src;
            img.removeAttribute('data-src');
        });
    }
}

/**
 * 防抖函数
 */
function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
        const later = () => {
            clearTimeout(timeout);
            func(...args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}

/**
 * 节流函数
 */
function throttle(func, limit) {
    let inThrottle;
    return function() {
        const args = arguments;
        const context = this;
        if (!inThrottle) {
            func.apply(context, args);
            inThrottle = true;
            setTimeout(() => inThrottle = false, limit);
        }
    };
}

/**
 * 滚动到指定元素
 */
function scrollToElement(elementId, offset = 0) {
    const element = document.getElementById(elementId);
    if (element) {
        const elementPosition = element.getBoundingClientRect().top;
        const offsetPosition = elementPosition + window.pageYOffset - offset;

        window.scrollTo({
            top: offsetPosition,
            behavior: 'smooth'
        });
    }
}

/**
 * 页面性能监控
 */
function initPerformanceMonitoring() {
    window.addEventListener('load', () => {
        setTimeout(() => {
            const loadTime = performance.timing.loadEventEnd - performance.timing.navigationStart;
            console.log(`页面加载完成，耗时: ${loadTime}ms`);
        }, 0);
    });
}

/**
 * 错误处理
 */
function initErrorHandling() {
    window.addEventListener('error', function(e) {
        console.error('发生错误:', e.error);
        showMessage('error', '发生了一些错误，请刷新页面重试');
    });

    window.addEventListener('unhandledrejection', function(e) {
        console.error('未处理的Promise拒绝:', e.reason);
        showMessage('error', '发生了一些错误，请刷新页面重试');
    });
}

// 页面加载完成后初始化
document.addEventListener('DOMContentLoaded', function() {
    console.log('DOM内容加载完成，开始初始化...');
    initPage();
    initPerformanceMonitoring();
    initErrorHandling();

    // 重载页面时滚动到顶部
    window.scrollTo(0, 0);

    // 窗口调整大小时重新初始化
    window.addEventListener('resize', debounce(() => {
        console.log('窗口大小改变，重新调整布局');
    }, 250));

    // 页面可见性变化时处理自动播放
    document.addEventListener('visibilitychange', function() {
        if (document.hidden) {
            console.log('页面隐藏，暂停自动播放');
            clearInterval(autoPlayInterval);
            if (Index4Carousel.autoPlayInterval) {
                clearInterval(Index4Carousel.autoPlayInterval);
            }
        } else {
            console.log('页面显示，恢复自动播放');
            startAutoPlay();
            if (Index4Carousel.isPlaying) {
                Index4Carousel.resumeAutoPlay();
            }
        }
    });
});

// 导出函数供其他脚本使用
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        initPage,
        showMessage,
        debounce,
        throttle,
        scrollToElement
    };
}

/**
 * 工具函数：格式化日期
 */
function formatDate(date, format = 'YYYY-MM-DD') {
    const d = new Date(date);
    const year = d.getFullYear();
    const month = String(d.getMonth() + 1).padStart(2, '0');
    const day = String(d.getDate()).padStart(2, '0');

    return format
        .replace('YYYY', year)
        .replace('MM', month)
        .replace('DD', day);
}

/**
 * 工具函数：深拷贝对象
 */
function deepClone(obj) {
    if (obj === null || typeof obj !== 'object') return obj;
    if (obj instanceof Date) return new Date(obj);
    if (obj instanceof Array) return obj.map(item => deepClone(item));

    const cloned = {};
    for (const key in obj) {
        if (obj.hasOwnProperty(key)) {
            cloned[key] = deepClone(obj[key]);
        }
    }
    return cloned;
}

console.log('美食网站脚本加载完成');


/**
 * 新添加功能lxy
 * 异步搜索烹饪课程
 * @param {String} keyword 搜索关键词
 * @param {String} level 难度筛选（可选）
 */
function searchCookingClasses(keyword = '', level = '') {
    // 显示加载中
    const loading = document.getElementById('loading');
    const resultContainer = document.getElementById('searchResult');
    loading.style.display = 'block';
    resultContainer.innerHTML = '';

    // 拼接请求参数
    const params = new URLSearchParams();
    if (keyword) params.append('keyword', keyword);
    // 如果是按难度搜索，切换请求地址
    const url = level
        ? `/api/cookingClasses/level?level=${level}`
        : `/api/cookingClasses/search?${params.toString()}`;

    // 发送 Ajax 请求
    fetch(url, {
        method: 'GET',
        headers: {
            'Content-Type': 'application/json'
        }
    })
        .then(response => {
            if (!response.ok) throw new Error('请求失败');
            return response.json();
        })
        .then(data => {
            // 隐藏加载中
            loading.style.display = 'none';
            // 渲染搜索结果
            renderClassList(data);
        })
        .catch(error => {
            loading.style.display = 'none';
            resultContainer.innerHTML = `<div class="error">搜索失败：${error.message}</div>`;
            console.error('搜索出错：', error);
        });
}

/**
 * 渲染烹饪课程列表
 * @param {Array} classList 课程列表数据
 */
function renderClassList(classList) {
    const container = document.getElementById('searchResult');
    if (classList.length === 0) {
        container.innerHTML = '<div class="empty">未找到相关课程</div>';
        return;
    }

    // 拼接课程卡片 HTML
    let html = '';
    classList.forEach(cls => {
        html += `
            <div class="food-card cooking-class-card">
                <img src="${cls.imageUrl || 'default.jpg'}" alt="${cls.title}" class="card-img">
                <div class="card-content">
                    <h3>${cls.title}</h3>
                    <p>难度：${cls.level}</p>
                    <p>时长：${cls.duration || 0} 分钟</p>
                    <p>价格：¥${cls.price || 0.00}</p>
                    <p class="desc">${cls.description || '暂无描述'}</p>
                </div>
            </div>
        `;
    });
    container.innerHTML = html;

    // 重新初始化卡片动画
    initCardAnimations();
}

// 页面加载完成后绑定搜索事件
document.addEventListener('DOMContentLoaded', function() {
    // 搜索按钮点击事件
    const searchBtn = document.getElementById('searchBtn');
    const searchInput = document.getElementById('searchInput');
    const levelSelect = document.getElementById('levelSelect');

    searchBtn.addEventListener('click', function() {
        const keyword = searchInput.value.trim();
        searchCookingClasses(keyword);
    });

    // 输入框回车触发搜索
    searchInput.addEventListener('keydown', function(e) {
        if (e.key === 'Enter') {
            const keyword = searchInput.value.trim();
            searchCookingClasses(keyword);
        }
    });

    // 难度筛选下拉框变化事件
    levelSelect.addEventListener('change', function() {
        const level = this.value;
        const keyword = searchInput.value.trim();
        searchCookingClasses(keyword, level);
    });
});
/**
 * 你的原有节流函数（保留）
 */
function throttle(func, limit) {
    let inThrottle;
    return function() {
        const args = arguments;
        const context = this;
        if (!inThrottle) {
            func.apply(context, args);
            inThrottle = true;
            setTimeout(() => inThrottle = false, limit);
        }
    };
}

/**
 * 新增：Ajax 搜索核心函数（节流处理，避免重复请求）
 */
const ajaxSearch = throttle(function(keyword) {
    const loading = document.getElementById('searchLoading');
    const resultContainer = document.getElementById('searchResultContainer');

    // 显示加载中
    loading.style.display = 'block';
    resultContainer.innerHTML = '';

    // 发送 Ajax 请求（适配你的项目路径）
    fetch(`${pageContext.request.contextPath}/search?keyword=${encodeURIComponent(keyword)}&isAjax=true`, {
        method: 'GET',
        headers: {
            'Accept': 'application/json'
        }
    })
        .then(response => {
            if (!response.ok) throw new Error('搜索失败，请重试');
            return response.json();
        })
        .then(data => {
            loading.style.display = 'none';
            // 渲染搜索结果（复用你的卡片动画）
            renderSearchResult(data);
        })
        .catch(error => {
            loading.style.display = 'none';
            resultContainer.innerHTML = `<div class="col-12 text-danger">${error.message}</div>`;
            console.error('搜索出错：', error);
        });
}, 500); // 500ms 节流，避免频繁请求

/**
 * 新增：渲染搜索结果（适配你的卡片样式）
 */
function renderSearchResult(data) {
    const container = document.getElementById('searchResultContainer');
    const { classes, products, keyword } = data;

    // 无结果时提示
    if (classes.length === 0 && products.length === 0) {
        container.innerHTML = `<div class="col-12 text-light">未找到「${keyword}」相关内容</div>`;
        return;
    }

    // 拼接结果 HTML（复用你的 food-card 样式）
    let html = '';

    // 渲染烹饪课程
    if (classes.length > 0) {
        html += `<div class="col-12 mb-3"><h5 class="text-light">烹饪课程</h5></div>`;
        classes.forEach(cls => {
            html += `
                <div class="col-md-4 mb-3">
                    <div class="food-card card bg-dark text-light h-100">
                        <div class="card-body">
                            <h5 class="card-title">${cls.title}</h5>
                            <p class="card-text">难度：${cls.level}</p>
                            <p class="card-text">时长：${cls.duration || '未知'} 分钟</p>
                        </div>
                    </div>
                </div>
            `;
        });
    }

    // 渲染商品
    if (products.length > 0) {
        html += `<div class="col-12 mb-3"><h5 class="text-light">商品</h5></div>`;
        products.forEach(product => {
            html += `
                <div class="col-md-4 mb-3">
                    <div class="food-card card bg-dark text-light h-100">
                        <div class="card-body">
                            <h5 class="card-title">${product.name}</h5>
                            <p class="card-text">价格：¥${product.price}</p>
                            <p class="card-text">库存：${product.stock}</p>
                        </div>
                    </div>
                </div>
            `;
        });
    }

    container.innerHTML = html;

    // 重新初始化你的卡片动画
    initCardAnimations();
}

/**
 * 新增：页面加载后绑定事件（阻止 form 同步提交）
 */
document.addEventListener('DOMContentLoaded', function() {
    const searchForm = document.getElementById('searchForm');
    const searchInput = document.getElementById('searchKeyword');

    // 阻止 form 同步提交，改为 Ajax
    searchForm.addEventListener('submit', function(e) {
        e.preventDefault(); // 阻止页面刷新
        const keyword = searchInput.value.trim();
        if (keyword) {
            ajaxSearch(keyword); // 触发 Ajax 搜索
        }
    });

    // 可选：输入框回车也触发（兼容原有体验）
    searchInput.addEventListener('keydown', function(e) {
        if (e.key === 'Enter') {
            e.preventDefault();
            const keyword = this.value.trim();
            if (keyword) ajaxSearch(keyword);
        }
    });
});

/**
 * 你的原有卡片动画函数（保留）
 */
function initCardAnimations() {
    const foodCards = document.querySelectorAll('.food-card');
    foodCards.forEach((card, index) => {
        card.style.animationDelay = `${index * 0.1}s`;
        animateElement(card, 'fadeIn');

        card.addEventListener('mouseenter', function() {
            this.style.transform = 'translateY(-8px) scale(1.02)';
            this.style.boxShadow = '0 12px 30px rgba(0, 0, 0, 0.15)';
        });

        card.addEventListener('mouseleave', function() {
            this.style.transform = 'translateY(0) scale(1)';
            this.style.boxShadow = '0 5px 20px rgba(0, 0, 0, 0.08)';
        });
    });
}

/**
 * 你的原有 animateElement 函数（补充，避免报错）
 */
function animateElement(element, animation) {
    element.style.opacity = '0';
    element.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
    setTimeout(() => {
        element.style.opacity = '1';
    }, 100);
}

/**
 * 你的原有轮播函数（保留）
 */
function goToSlide(index) {
    const carousel = document.getElementById('carousel');
    const indicators = document.querySelectorAll('.indicator');
    const totalSlides = document.querySelectorAll('.carousel-group').length;

    if (!carousel) return;

    currentSlide = index;
    carousel.style.transform = `translateX(-${index * 100}%)`;

    indicators.forEach((indicator, i) => {
        indicator.classList.toggle('active', i === currentSlide);
    });
}
// 等待页面DOM加载完成
document.addEventListener('DOMContentLoaded', function() {
    // 搜索表单提交事件
    const searchForm = document.getElementById('searchForm');
    if (searchForm) { // 确保表单存在
        searchForm.addEventListener('submit', function(e) {
            e.preventDefault(); // 阻止默认提交
            const keyword = document.getElementById('searchInput').value.trim();
            if (!keyword) return;

            // 显示加载中，隐藏其他区域
            document.getElementById('searchLoading').style.display = 'block';
            document.getElementById('searchResultContainer').style.display = 'none';
            document.getElementById('noResult').style.display = 'none';

            // 发起Ajax请求（路径根据项目实际上下文修改，例如项目上下文为/demo）
            fetch(`/demo/search?keyword=${encodeURIComponent(keyword)}&isAjax=true`, {
                method: 'GET',
                headers: { 'Accept': 'application/json' }
            })
                .then(response => {
                    if (!response.ok) throw new Error('请求失败');
                    return response.json();
                })
                .then(data => {
                    // 隐藏加载中
                    document.getElementById('searchLoading').style.display = 'none';

                    // 处理结果（根据后端返回的data结构调整）
                    const classes = data.classes || [];
                    const products = data.products || [];
                    const total = classes.length + products.length;

                    if (total === 0) {
                        // 显示无结果提示
                        document.getElementById('noResultText').textContent = `未找到「${keyword}」相关内容`;
                        document.getElementById('noResult').style.display = 'block';
                    } else {
                        // 渲染结果
                        document.getElementById('resultTitle').textContent = `找到 ${total} 条相关内容`;
                        const resultContent = document.getElementById('resultContent');
                        resultContent.innerHTML = '';

                        // 渲染课程卡片
                        classes.forEach(cls => {
                            resultContent.innerHTML += `
                            <div class="col-md-4 mb-4">
                                <div class="card food-card h-100">
                                    <img src="${cls.imageUrl}" class="card-img-top" alt="${cls.title}">
                                    <div class="card-body">
                                        <h5 class="card-title">${cls.title}</h5>
                                        <p class="card-text">${cls.description.substring(0, 50)}...</p>
                                        <p class="card-text"><small class="text-muted">难度：${cls.level} | 时长：${cls.duration}分钟</small></p>
                                    </div>
                                </div>
                            </div>
                        `;
                        });

                        // 渲染商品卡片
                        products.forEach(product => {
                            resultContent.innerHTML += `
                            <div class="col-md-4 mb-4">
                                <div class="card food-card h-100">
                                    <img src="${product.imageUrl}" class="card-img-top" alt="${product.name}">
                                    <div class="card-body">
                                        <h5 class="card-title">${product.name}</h5>
                                        <p class="card-text">${product.description.substring(0, 50)}...</p>
                                        <p class="card-text text-danger">¥${product.price}</p>
                                    </div>
                                </div>
                            </div>
                        `;
                        });

                        // 显示结果容器
                        document.getElementById('searchResultContainer').style.display = 'block';
                        // 重新初始化卡片动画（如果需要）
                        initCardAnimations();
                    }
                })
                .catch(error => {
                    console.error('搜索错误：', error);
                    document.getElementById('searchLoading').style.display = 'none';
                    document.getElementById('noResultText').textContent = '搜索失败，请稍后重试';
                    document.getElementById('noResult').style.display = 'block';
                });
        });
    }
});