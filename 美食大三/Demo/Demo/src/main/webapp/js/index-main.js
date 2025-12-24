/**
 * 原有index.jsp的JavaScript功能
 * 从内联<script>标签中提取出来
 */

// 全局变量
let currentSlide = 0;
let autoPlayInterval;

/**
 * 初始化页面功能
 */
function initIndexPage() {
    // 初始化轮播图（如果需要的话）
    initCarousel();

    // 初始化卡片动画效果
    initCardAnimations();

    // 初始化交互效果
    initInteractiveEffects();
}

/**
 * 轮播图功能
 */
function initCarousel() {
    const carousel = document.getElementById('carousel');
    const indicators = document.getElementById('indicators');
    const totalSlides = document.querySelectorAll('.carousel-group').length;

    if (!carousel) return;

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
        // 添加延迟动画
        card.style.animationDelay = `${index * 0.1}s`;
        card.classList.add('animate__animated', 'animate__fadeIn');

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
 * 初始化交互效果
 */
function initInteractiveEffects() {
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

    // 导航栏滚动效果
    window.addEventListener('scroll', () => {
        const header = document.querySelector('.header');
        if (header) {
            if (window.scrollY > 50) {
                header.style.boxShadow = '0 2px 10px rgba(0, 0, 0, 0.2)';
                header.style.padding = '15px 0';
            } else {
                header.style.boxShadow = '0 4px 15px rgba(0, 0, 0, 0.1)';
                header.style.padding = '25px 0';
            }
        }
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

    messageContainer.appendChild(messageElement);

    // 3秒后自动消失
    setTimeout(() => {
        messageElement.style.opacity = '0';
        messageElement.style.transform = 'translateY(-20px)';
        setTimeout(() => {
            messageElement.remove();
        }, 300);
    }, 3000);
}

/**
 * 创建消息容器
 */
function createMessageContainer() {
    const container = document.createElement('div');
    container.id = 'message-container';
    container.style.position = 'fixed';
    container.style.top = '20px';
    container.style.right = '20px';
    container.style.zIndex = '1000';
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
                    img.removeAttribute('data-src');
                    imageObserver.unobserve(img);
                }
            });
        });

        images.forEach(img => imageObserver.observe(img));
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

// 页面加载完成后初始化
document.addEventListener('DOMContentLoaded', function() {
    initIndexPage();
    initLazyLoading();

    // 重载页面时滚动到顶部
    window.scrollTo(0, 0);

    // 窗口调整大小时重新初始化
    window.addEventListener('resize', debounce(() => {
        // 重新计算一些响应式布局
    }, 250));
});