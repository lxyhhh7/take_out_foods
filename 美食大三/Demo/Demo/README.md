# 图书管理系统 Demo

这是一个基于 Spring + MyBatis + JSP 的图书管理系统示例项目。

## 技术栈

- **后端框架**: Spring 5.3.21
- **持久层框架**: MyBatis 3.5.10
- **前端技术**: JSP + JSTL
- **数据库**: MySQL 8.0
- **连接池**: Druid 1.2.16
- **构建工具**: Maven

## 项目结构

```
Demo/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/niit/demo/
│   │   │       ├── controller/     # 控制器层
│   │   │       ├── service/         # 服务层
│   │   │       ├── mapper/          # Mapper接口
│   │   │       └── pojo/            # 实体类
│   │   ├── resources/
│   │   │   ├── mapper/              # MyBatis映射文件
│   │   │   ├── applicationContext.xml  # Spring配置
│   │   │   ├── spring-mvc.xml       # SpringMVC配置
│   │   │   ├── mybatis-config.xml   # MyBatis配置
│   │   │   ├── db.properties        # 数据库配置
│   │   │   └── db.sql               # 数据库脚本
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       │   ├── web.xml          # Web配置
│   │       │   └── views/           # JSP页面
│   │       └── index.html           # 首页重定向
│   └── test/
└── pom.xml                          # Maven配置
```

## 功能说明

1. **登录功能**: 用户可以通过用户名和密码登录系统
2. **首页展示**: 登录成功后跳转到首页，展示所有图书信息
3. **个人详情**: 从首页可以跳转到个人详情页面，查看用户信息

## 数据库配置

1. 执行 `src/main/resources/db.sql` 脚本创建数据库和表
2. 修改 `src/main/resources/db.properties` 中的数据库连接信息：
   ```properties
   jdbc.driver=com.mysql.cj.jdbc.Driver
   jdbc.url=jdbc:mysql://localhost:3306/book_demo?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai
   jdbc.username=root
   jdbc.password=root
   ```

## 测试账号

- 用户名: `admin`
- 密码: `123456`

## 部署说明

1. 确保已安装 JDK 8 和 Maven
2. 配置 MySQL 数据库并执行 SQL 脚本
3. 修改数据库连接配置
4. 使用 Maven 打包项目: `mvn clean package`
5. 将生成的 war 包部署到 Tomcat 服务器
6. 访问: `http://localhost:8080/demo/login`

## 页面说明

- **登录页**: `/login` - 用户登录界面
- **首页**: `/index` - 展示图书列表
- **个人详情**: `/user/detail` - 显示当前登录用户信息

