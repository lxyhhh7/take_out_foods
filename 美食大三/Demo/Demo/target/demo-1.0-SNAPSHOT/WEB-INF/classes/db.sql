-- ==================== 1. 创建数据库 ====================
CREATE DATABASE IF NOT EXISTS book_demo
DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE book_demo;

-- ==================== 2. 创建数据表 ====================

-- 用户表
CREATE TABLE IF NOT EXISTS `user` (
                                      `id` INT(11) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
    `username` VARCHAR(50) NOT NULL COMMENT '用户名',
    `password` VARCHAR(100) NOT NULL COMMENT '密码',
    `real_name` VARCHAR(50) DEFAULT NULL COMMENT '真实姓名',
    `email` VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
    `phone` VARCHAR(20) DEFAULT NULL COMMENT '手机号',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_username` (`username`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 图书表（保留作为参考）
CREATE TABLE IF NOT EXISTS `book` (
                                      `id` INT(11) NOT NULL AUTO_INCREMENT COMMENT '图书ID',
    `title` VARCHAR(200) NOT NULL COMMENT '书名',
    `author` VARCHAR(100) NOT NULL COMMENT '作者',
    `isbn` VARCHAR(50) DEFAULT NULL COMMENT 'ISBN号',
    `publisher` VARCHAR(100) DEFAULT NULL COMMENT '出版社',
    `publish_date` DATE DEFAULT NULL COMMENT '出版日期',
    `price` DECIMAL(10,2) DEFAULT NULL COMMENT '价格',
    `description` TEXT COMMENT '描述',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='图书表';

-- 美食表（新增）
CREATE TABLE IF NOT EXISTS `food` (
                                      `id` INT(11) NOT NULL AUTO_INCREMENT COMMENT '美食ID',
    `title` VARCHAR(200) NOT NULL COMMENT '美食名称',
    `author` VARCHAR(100) DEFAULT NULL COMMENT '创作者/厨师',
    `isbn` VARCHAR(50) DEFAULT NULL COMMENT '食品编号',
    `publisher` VARCHAR(100) DEFAULT NULL COMMENT '餐厅/品牌',
    `publish_date` DATE DEFAULT NULL COMMENT '上市日期',
    `price` DECIMAL(10,2) DEFAULT NULL COMMENT '价格（元）',
    `description` TEXT COMMENT '美食描述',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='美食表';

-- ==================== 3. 插入测试数据 ====================

-- 测试用户数据
INSERT INTO `user` (`username`, `password`, `real_name`, `email`, `phone`) VALUES
                                                                               ('admin', '123456', '美食管理员', 'admin@foodie.com', '13800138000'),
                                                                               ('foodie1', '123456', '张三', 'zhangsan@foodie.com', '13800138001'),
                                                                               ('foodie2', '123456', '李四', 'lisi@foodie.com', '13800138002');

-- 测试图书数据（可选）
INSERT INTO `book` (`title`, `author`, `isbn`, `publisher`, `publish_date`, `price`, `description`) VALUES
                                                                                                        ('Java编程思想', 'Bruce Eckel', '978-7-111-21382-6', '机械工业出版社', '2020-01-01', 89.00, 'Java编程经典教材'),
                                                                                                        ('Spring实战', 'Craig Walls', '978-7-115-12345-7', '人民邮电出版社', '2021-03-15', 79.00, 'Spring框架实战指南'),
                                                                                                        ('MyBatis从入门到精通', '刘增辉', '978-7-121-23456-8', '电子工业出版社', '2022-05-20', 69.00, 'MyBatis框架详细教程'),
                                                                                                        ('深入理解Java虚拟机', '周志明', '978-7-111-34567-9', '机械工业出版社', '2019-12-10', 99.00, 'JVM原理与实践'),
                                                                                                        ('设计模式', 'GoF', '978-7-111-45678-0', '机械工业出版社', '2020-08-25', 89.00, '23种设计模式详解');

-- 测试美食数据
INSERT INTO `food` (`title`, `author`, `isbn`, `publisher`, `publish_date`, `price`, `description`) VALUES
                                                                                                        ('麻婆豆腐', '陈麻婆', 'FD-001', '蜀香阁', '2023-01-15', 38.00, '川菜经典，麻辣鲜香，豆腐嫩滑，肉末酥脆，是下饭神器'),
                                                                                                        ('宫保鸡丁', '丁宝桢', 'FD-002', '天府人家', '2023-02-20', 48.00, '传统名菜，鸡肉嫩滑，花生酥脆，酸甜微辣，口感层次丰富'),
                                                                                                        ('糖醋排骨', '家常主厨', 'FD-003', '妈妈的味道', '2023-03-10', 58.00, '酸甜可口，外酥里嫩，色泽红亮，老少皆宜的经典家常菜'),
                                                                                       ('蒜蓉粉丝蒸扇贝', '粤味师傅', 'FD-004', '岭南海鲜', '2023-04-05', 88.00, '粤菜精品，新鲜扇贝配粉丝，蒜蓉提香，鲜美无比'),
                                                                                                        ('提拉米苏', '意式甜品师', 'FD-005', '甜蜜时光', '2023-05-18', 32.00, '意大利经典甜品，咖啡与马斯卡彭奶酪的完美结合'),
                                                                                                        ('抹茶拿铁', '咖啡艺术家', 'FD-006', '茶语咖啡', '2023-06-22', 28.00, '日式抹茶与意大利咖啡的融合，清新浓郁，口感丝滑'),
                                                                                                        ('重庆小面', '面食大师', 'FD-007', '山城面馆', '2023-07-30', 18.00, '重庆特色，麻辣鲜香，面条劲道，是早餐和夜宵的最佳选择'),






                                                                                                        ('红烧肉', '江南厨神', 'FD-008', '江南小馆', '2023-08-12', 68.00, '色泽红亮，肥而不腻，入口即化，是江南地区的传统名菜');


CREATE TABLE recipes (
                         id INT PRIMARY KEY AUTO_INCREMENT,
                         title VARCHAR(200) NOT NULL COMMENT '菜谱标题',
                         description TEXT COMMENT '菜谱描述',
                         ingredients TEXT COMMENT '食材清单',
                         steps TEXT COMMENT '制作步骤',
                         cooking_time INT COMMENT '烹饪时间(分钟)',
                         difficulty ENUM('简单', '中等', '困难') DEFAULT '简单',
                         category_id INT COMMENT '分类ID',
                         image_url VARCHAR(500) COMMENT '图片URL',
                         author_id INT COMMENT '作者ID',
                         view_count INT DEFAULT 0 COMMENT '浏览数',
                         create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
                         update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE cooking_classes (
                                 id INT PRIMARY KEY AUTO_INCREMENT,
                                 title VARCHAR(200) NOT NULL COMMENT '教学标题',
                                 video_url VARCHAR(500) COMMENT '视频URL',
                                 description TEXT COMMENT '教学描述',
                                 chef_id INT COMMENT '厨师ID',
                                 duration INT COMMENT '视频时长(分钟)',
                                 level ENUM('初级', '中级', '高级') DEFAULT '初级',
                                 price DECIMAL(10,2) DEFAULT 0.00 COMMENT '价格',
                                 image_url VARCHAR(500) COMMENT '封面图',
                                 view_count INT DEFAULT 0 COMMENT '浏览数',
                                 create_time DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
                          id INT PRIMARY KEY AUTO_INCREMENT,
                          name VARCHAR(200) NOT NULL COMMENT '商品名称',
                          description TEXT COMMENT '商品描述',
                          price DECIMAL(10,2) NOT NULL COMMENT '价格',
                          original_price DECIMAL(10,2) COMMENT '原价',
                          stock INT DEFAULT 0 COMMENT '库存',
                          image_url VARCHAR(500) COMMENT '商品图片',
                          category ENUM('厨具', '食材', '调料', '书籍') COMMENT '商品分类',
                          sales_count INT DEFAULT 0 COMMENT '销量',
                          create_time DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
                            id INT PRIMARY KEY AUTO_INCREMENT,
                            name VARCHAR(100) NOT NULL COMMENT '分类名称',
                            type ENUM('recipe', 'product') COMMENT '分类类型',
                            parent_id INT DEFAULT 0 COMMENT '父级分类ID',
                            sort_order INT DEFAULT 0 COMMENT '排序',
                            create_time DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO recipes (title, description, ingredients, steps, cooking_time, difficulty, category_id, image_url, author_id, view_count) VALUES
                                                                                                                                          ('红烧肉', '经典家常菜，色泽红亮，肥而不腻', '五花肉500g, 生姜3片, 料酒2勺, 生抽3勺, 老抽1勺, 冰糖适量', '1. 五花肉切块焯水\n2. 炒糖色\n3. 加入调料炖煮1小时', 90, '中等', 1, '/images/recipe1.jpg', 1, 156),
                                                                                                                                          ('番茄炒蛋', '简单易学的家常菜，营养丰富', '鸡蛋3个, 番茄2个, 盐适量, 糖1勺, 葱花少许', '1. 鸡蛋打散炒熟\n2. 番茄切块炒出汁\n3. 混合翻炒', 15, '简单', 1, '/images/recipe2.jpg', 2, 289),
                                                                                                                                          ('麻婆豆腐', '川菜经典，麻辣鲜香', '豆腐300g, 牛肉末50g, 豆瓣酱2勺, 花椒粉1勺, 辣椒粉适量', '1. 豆腐切块焯水\n2. 炒香肉末和调料\n3. 加入豆腐炖煮', 30, '中等', 2, '/images/recipe3.jpg', 3, 421),
                                                                                                                                          ('清蒸鲈鱼', '鲜美嫩滑，健康营养', '鲈鱼1条, 姜丝适量, 葱丝适量, 料酒2勺, 蒸鱼豉油3勺', '1. 鱼身切花刀\n2. 姜葱垫底蒸8分钟\n3. 淋热油和豉油', 20, '简单', 3, '/images/recipe4.jpg', 1, 198),
                                                                                                                                          ('宫保鸡丁', '酸甜微辣，下饭神器', '鸡胸肉300g, 花生米50g, 干辣椒适量, 花椒少许, 酱油2勺', '1. 鸡肉切丁腌制\n2. 炒香调料\n3. 快速翻炒出锅', 25, '中等', 1, '/images/recipe5.jpg', 2, 334),
                                                                                                                                          ('鱼香肉丝', '鱼香味浓，口感丰富', '猪里脊300g, 木耳50g, 胡萝卜半根, 豆瓣酱1勺, 醋2勺', '1. 肉丝腌制\n2. 蔬菜切丝\n3. 调制鱼香汁翻炒', 30, '中等', 1, '/images/recipe6.jpg', 3, 267),
                                                                                                                                          ('糖醋排骨', '酸甜可口，色泽诱人', '猪肋排500g, 冰糖50g, 醋3勺, 生抽2勺, 料酒1勺', '1. 排骨焯水\n2. 炒糖色\n3. 加入调料炖煮', 60, '简单', 1, '/images/recipe7.jpg', 1, 189),
                                                                                                                                          ('水煮鱼', '麻辣鲜香，鱼肉嫩滑', '草鱼1条, 豆芽200g, 干辣椒适量, 花椒适量, 豆瓣酱2勺', '1. 鱼片腌制\n2. 煮配菜垫底\n3. 烫鱼片淋热油', 40, '困难', 2, '/images/recipe8.jpg', 2, 312),
                                                                                                                                          ('回锅肉', '川菜代表，肥而不腻', '五花肉300g, 青蒜100g, 豆瓣酱1勺, 甜面酱1勺, 豆豉少许', '1. 五花肉煮熟切片\n2. 煸炒出油\n3. 加入调料翻炒', 35, '中等', 1, '/images/recipe9.jpg', 3, 245),
                                                                                                                                          ('酸辣土豆丝', '酸辣开胃，爽脆可口', '土豆2个, 干辣椒适量, 醋2勺, 盐适量, 蒜末少许', '1. 土豆切丝泡水\n2. 爆香辣椒蒜末\n3. 快速翻炒出锅', 15, '简单', 4, '/images/recipe10.jpg', 1, 178);

INSERT INTO cooking_classes (title, video_url, description, chef_id, duration, level, price, image_url, view_count) VALUES
                                                                                                                        ('从零开始学烘焙', '/videos/baking101.mp4', '适合新手的烘焙入门课程，教你制作简单美味的甜点', 1, 120, '初级', 99.00, '/images/class1.jpg', 456),
                                                                                                                        ('川菜大师课', '/videos/sichuan_cuisine.mp4', '学习正宗川菜制作技巧，掌握麻辣鲜香的精髓', 2, 180, '高级', 199.00, '/images/class2.jpg', 289),
                                                                                                                        ('日式料理入门', '/videos/japanese_cooking.mp4', '学习寿司、刺身等日式料理的基本技法', 3, 90, '初级', 129.00, '/images/class3.jpg', 312),
                                                                                                                        ('法式甜点制作', '/videos/french_dessert.mp4', '学习马卡龙、泡芙等经典法式甜点的制作', 1, 150, '中级', 159.00, '/images/class4.jpg', 198),
                                                                                                                        ('家常菜快速上手', '/videos/home_cooking.mp4', '30分钟搞定三菜一汤，适合忙碌的上班族', 2, 60, '初级', 79.00, '/images/class5.jpg', 567),
                                                                                                                        ('海鲜烹饪技巧', '/videos/seafood_cooking.mp4', '学习各种海鲜的处理和烹饪方法', 3, 120, '中级', 139.00, '/images/class6.jpg', 234),
                                                                                                                        ('面点制作大全', '/videos/noodle_making.mp4', '从和面到成型，全面学习面点制作', 1, 180, '中级', 149.00, '/images/class7.jpg', 189),
                                                                                                                        ('健康减脂餐', '/videos/healthy_diet.mp4', '低卡路里美食，既美味又健康', 2, 90, '初级', 109.00, '/images/class8.jpg', 423),
                                                                                                                        ('西餐礼仪与制作', '/videos/western_cuisine.mp4', '学习西餐制作和用餐礼仪', 3, 120, '中级', 169.00, '/images/class9.jpg', 156),
                                                                                                                        ('儿童营养餐', '/videos/kids_meal.mp4', '专为孩子设计的营养美味餐点', 1, 60, '初级', 89.00, '/images/class10.jpg', 278);
INSERT INTO products (name, description, price, original_price, stock, image_url, category, sales_count) VALUES
                                                                                                             ('德国进口不粘锅', '三层复合底，均匀导热，易清洗', 299.00, 399.00, 50, '/images/product1.jpg', '厨具', 89),
                                                                                                             ('日本旬刀厨师刀', 'VG10钢材，锋利耐用，专业厨师首选', 899.00, 1299.00, 20, '/images/product2.jpg', '厨具', 45),
                                                                                                             ('特级初榨橄榄油', '意大利进口，冷压初榨，500ml装', 89.00, 119.00, 100, '/images/product3.jpg', '调料', 156),
                                                                                                             ('有机五常大米', '东北五常大米，10kg装，香糯可口', 129.00, 159.00, 200, '/images/product4.jpg', '食材', 234),
                                                                                                             ('烘焙工具套装', '包含打蛋器、刮刀、量杯等18件套', 199.00, 299.00, 80, '/images/product5.jpg', '厨具', 67),
                                                                                                             ('云南野生菌菇礼盒', '多种野生菌菇，500g装，煲汤佳品', 158.00, 198.00, 30, '/images/product6.jpg', '食材', 89),
                                                                                                             ('法国海盐研磨瓶', '含粉色喜马拉雅盐，可调节研磨粗细', 45.00, 69.00, 150, '/images/product7.jpg', '调料', 178),
                                                                                                             ('美食摄影食谱书', '《美味瞬间》，包含100道菜品摄影技巧', 88.00, 108.00, 60, '/images/product8.jpg', '书籍', 112),
                                                                                                             ('智能电饭煲', '4L容量，IH加热，多种烹饪模式', 599.00, 899.00, 40, '/images/product9.jpg', '厨具', 56),
                                                                                                             ('进口黑胡椒粒', '马达加斯加产，香气浓郁，100g装', 32.00, 45.00, 120, '/images/product10.jpg', '调料', 201);
INSERT INTO categories (name, type, parent_id, sort_order) VALUES
                                                               ('家常菜', 'recipe', 0, 1),
                                                               ('川菜', 'recipe', 1, 2),
                                                               ('海鲜', 'recipe', 0, 3),
                                                               ('素食', 'recipe', 0, 4),
                                                               ('汤羹', 'recipe', 0, 5),
                                                               ('面点', 'recipe', 0, 6),
                                                               ('甜品', 'recipe', 0, 7),
                                                               ('厨具', 'product', 0, 8),
                                                               ('食材', 'product', 0, 9),
                                                               ('调料', 'product', 0, 10);








