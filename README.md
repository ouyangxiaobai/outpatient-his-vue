# HIS 医院门诊信息系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/44791) · [GitHub](https://github.com/ouyangxiaobai/outpatient-his-vue) · [Gitee](https://gitee.com/asdfasdasdfe/outpatient-his-vue)

门诊业务由 Vue 前端和 Spring Boot 后端组成。系统按科室、排班、挂号、处方和费用划分模块。仓库只提供空表结构，不含患者资料或病历。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 排班设置

![排班设置](docs/1.png)

### 科室管理

![科室管理](docs/2.png)

### 费用明细查询

![费用明细查询](docs/3.png)

### 缴费操作界面

![缴费操作界面](docs/4.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 20 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE his CHARACTER SET utf8mb4;
USE his;
SOURCE schema.sql;
~~~

## 部署应用

1. 在 [数据源配置](his02/src/main/resources/application.yaml) 中填写本地数据库账号，保留 [服务端口](his02/src/main/resources/application.properties) 9000。
2. 在 his02 目录使用 JDK 8 和 Maven 运行 `mvn spring-boot:run`。
3. 另开终端进入 [前端](his01/package.json) 所在目录，执行 `npm install` 和 `npm run serve`。访问终端输出的地址，核对 [接口地址](his01/src/main.js) 与后端端口一致。

请勿将本机数据库口令提交到仓库。

## 功能检查

准备虚构科室与测试账号，新增一个班次，切换日期检查排班结果。费用查询应在空库返回空列表。请勿接入医院生产环境或填写真实患者数据。

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
