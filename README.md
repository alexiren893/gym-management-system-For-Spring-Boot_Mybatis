# 健身房管理系统

一个基于 **Spring Boot + Vue 3 + Element Plus** 的健身房后台管理系统，支持**管理员端**和**会员端**两种角色，覆盖会员管理、员工管理、器材管理、课程报名管理等核心业务，并集成了 **DeepSeek AI 聊天助手**为会员提供健身建议。


## 功能模块

### 管理员端

| 模块 | 功能 |
|------|------|
| 首页概览 | 会员总数、员工总数、课程总数统计 |
| 会员管理 | 会员列表、添加会员、编辑会员、按卡号查询、删除会员 |
| 员工管理 | 员工列表、添加员工、编辑员工、删除员工 |
| 器材管理 | 器材列表、添加器材、编辑器材、删除器材 |
| 课程管理 | 课程列表、添加课程、删除课程 |
| 报名管理 | 查看报名信息、编辑报名信息 |

### 会员端

| 模块 | 功能 |
|------|------|
| 个人中心 | 查看个人信息、修改个人信息 |
| 课程报名 | 浏览可选课程、报名选课、退课 |
| 我的课程 | 查看已报名课程列表 |
| AI 助手 | 基于 DeepSeek 的智能聊天助手，提供个性化健身建议 |


## 技术栈

### 后端

| 技术 | 版本 | 说明 |
|------|------|------|
| Java | 17 | JDK |
| Spring Boot | 3.4.5 | 核心框架 |
| MyBatis-Plus | 3.5.16 | ORM 框架 |
| MySQL | 8.0+ | 关系型数据库 |
| Maven | 3.8+ | 构建工具 |
| Lombok | — | 简化代码 |

### 前端

| 技术 | 版本 | 说明 |
|------|------|------|
| Vue | 3.5.30 | 前端框架 |
| Vite | 8.0.1 | 构建工具 |
| TypeScript | 5.9.3 | 类型安全 |
| Vue Router | 5.0.4 | 前端路由 |
| Element Plus | 2.13.6 | UI 组件库 |
| Axios | 1.14.0 | HTTP 请求库 |

### AI 集成

| 服务 | 说明 |
|------|------|
| DeepSeek API | 提供 AI 聊天能力，自动结合会员已报名课程给出健身建议 |


## 项目结构

```
gym-management-system/
├── pom.xml                       # Maven 配置
├── sql/
│   └── gym-managemet-system.sql  # 数据库初始化脚本
├── src/main/java/com/gym/
│   ├── gymApplication.java       # Spring Boot 启动类
│   ├── config/
│   │   └── WebMvcConfig.java     # CORS + 拦截器配置
│   ├── security/
│   │   └── SessionAuthInterceptor.java  # Session 认证拦截器
│   ├── controller/               # 控制器层
│   │   ├── APIController.java           # 登录/登出/主页
│   │   ├── ApiMemberController.java     # 会员管理
│   │   ├── ApiEmployeeController.java   # 员工管理
│   │   ├── ApiEquipmentController.java  # 器材管理
│   │   ├── ApiClassOrderController.java # 课程 & 报名管理
│   │   ├── ApiUserController.java       # 会员端接口
│   │   └── ApiChatController.java       # AI 聊天
│   ├── service/                  # 服务层
│   │   └── impl/                 # 服务实现
│   ├── mapper/                   # MyBatis Mapper 接口
│   ├── pojo/                     # 实体类
│   └── resources/
│       ├── application.yml       # 应用配置
│       └── mapper/               # MyBatis XML 映射文件
└── frontend/                     # 前端项目
    ├── src/
    │   ├── api/client.ts         # Axios 封装
    │   ├── layouts/              # 布局组件
    │   ├── pages/                # 页面组件
    │   └── router/index.ts       # 路由配置
    ├── package.json
    └── vite.config.ts
```


## 数据库设计

数据库名：`gym-managemet-system`，共 6 张表：

| 表名 | 说明 |
|------|------|
| `admin` | 管理员表，预置多个管理员账号 |
| `member` | 会员表，包含个人信息及会员卡信息 |
| `employee` | 员工表，包含职务和入职信息 |
| `equipment` | 器材表，记录器材位置和状态 |
| `class_table` | 课程表，包含课程名称、时间、教练 |
| `class_order` | 课程报名表，记录会员选课信息 |


## 快速开始

### 前置要求

- JDK 17+
- Maven 3.8+
- Node.js 18+
- MySQL 8.0+

### 1. 初始化数据库

执行 SQL 脚本，创建数据库和表结构并导入预置数据：

```bash
mysql -u root -p < sql/gym-managemet-system.sql
```

### 2. 配置后端

编辑 `src/main/resources/application.yml`，修改数据库连接信息：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/gym-managemet-system
    username: root
    password: 你的密码
```

如需使用 AI 聊天功能，配置 DeepSeek API Key：

```yaml
deepseek:
  api:
    key: "你的API Key"
```

### 3. 启动后端

```bash
mvn spring-boot:run
```

后端默认运行在 `http://localhost:8080`。

### 4. 启动前端

```bash
cd frontend
npm install
npm run dev
```

前端默认运行在 `http://localhost:5173`。

### 5. 访问系统

| 角色 | 地址 | 预置账号 | 密码 |
|------|------|----------|------|
| 管理员 | http://localhost:5173 | `1001` | `123456` |
| 会员 | http://localhost:5173/toUserLogin | `101100001` | `123456` |


## API 接口概览

### 通用接口

| 方法 | 路径 | 说明 |
|------|------|------|
| POST | `/api/adminLogin` | 管理员登录 |
| POST | `/api/userLogin` | 会员登录 |
| POST | `/api/logout` | 登出 |
| GET | `/api/toAdminMain` | 管理员主页数据 |
| GET | `/api/toUserMain` | 会员主页数据 |

### 管理员端接口（需登录）

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/member/selAll` | 查询全部会员 |
| POST | `/api/member/addMember` | 添加会员 |
| GET | `/api/member/selByAccount` | 按账号查询会员 |
| POST | `/api/member/updateMember` | 修改会员 |
| POST | `/api/member/delMember` | 删除会员 |
| GET | `/api/employee/selAll` | 查询全部员工 |
| POST | `/api/employee/addEmployee` | 添加员工 |
| POST | `/api/employee/updateEmployee` | 修改员工 |
| POST | `/api/employee/delEmployee` | 删除员工 |
| GET | `/api/equipment/selAll` | 查询全部器材 |
| POST | `/api/equipment/addEquipment` | 添加器材 |
| POST | `/api/equipment/updateEquipment` | 修改器材 |
| POST | `/api/equipment/delEquipment` | 删除器材 |
| GET | `/api/class/selClass` | 查询课程列表 |
| POST | `/api/class/addClass` | 添加课程 |
| POST | `/api/class/delClass` | 删除课程 |
| GET | `/api/class/selClassOrder` | 查询报名列表 |

### 会员端接口（需登录）

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/user/selClass` | 查看可报名课程 |
| GET | `/api/user/selUserClass` | 查看已报名课程 |
| POST | `/api/user/addClass` | 报名选课 |
| POST | `/api/user/delClass` | 退课 |
| GET | `/api/user/toUserInfo` | 查看个人信息 |
| POST | `/api/user/toUpdate` | 修改个人信息 |
| POST | `/api/chat/send` | AI 聊天 |


## 安全说明

- 系统使用 **HttpSession** 进行认证管理
- 管理员接口需要 `admin` 角色，会员接口需要 `user` 角色
- 前后端分离，跨域配置默认允许 `localhost:5173`
- 生产环境部署前建议将密码进行哈希加密处理
