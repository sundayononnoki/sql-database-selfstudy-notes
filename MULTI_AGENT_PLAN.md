# MULTI_AGENT_PLAN.md — SQL Database Self-Study Material (SQLite runnable)

> 目标：产出“照着做就会”的自学型学习笔记。读者零基础，单章脱离上下文也能跑通。

---

## Task 1：把 SQLite 跑起来，并创建第一个数据库文件
- 学完你必须能做到什么（可操作）
  - 在你的电脑上安装 sqlite3
  - 在一个空文件夹里创建 `shop.db`
  - 进入 sqlite3 交互模式，运行 3 条命令并看到输出
- 本章节必须包含：
  - 背景解释（为什么要学）
    - “数据库文件”是什么、为什么我们选 SQLite
  - 最小可运行示例（从零到跑起来）
    - macOS/Linux/Windows 三套安装方式
    - `sqlite3 data/shop.db` + `.tables` + `.schema` + `select sqlite_version();`
  - 每一步的“为什么”
    - 为什么要用 `data/` 目录，为什么要用 `.schema`
  - 常见错误 + 错误示例
    - command not found / 权限 / 路径含空格
  - 自测题（读者能验证自己是否学会）
    - 让读者确认：能否看到版本号、能否退出并再次进入
  - 本章结束时你已经具备的能力
    - 能在本地创建并打开一个 SQLite 数据库文件
  - 输出文件：chapters/01-setup-sqlite.md（中英双语）

## Task 2：从 0 建表（tables）并插入数据（INSERT）
- 学完你必须能做到什么（可操作）
  - 写出 `CREATE TABLE`
  - 插入 5 行数据并查询出来
- 本章节必须包含：
  - 背景解释：表/行/列的生活化直觉
  - 最小可运行示例：创建 `products` 表 + INSERT + SELECT
  - 每一步的“为什么”：为什么要有 `id`、为什么要给列类型
  - 常见错误：漏逗号、字符串引号、列数不匹配
  - 自测题：让读者新增一个商品并查出来
  - 本章结束能力：能独立建表并填数据
  - 输出文件：chapters/02-create-table-insert.md（中英双语）

## Task 3：查询基础（SELECT / WHERE / ORDER BY / LIMIT）
- 学完你必须能做到什么（可操作）
  - 用 WHERE 做筛选
  - 用 ORDER BY 排序
  - 用 LIMIT 取前 N 条
- 本章节必须包含：
  - 背景解释：像“筛选 Excel 表格”一样查询
  - 最小可运行示例：价格筛选 + 排序 + 限制条数
  - 常见错误：把字符串当数字、条件写错、忘记 ORDER BY 默认升序
  - 自测题：写 3 条查询并对照预期输出
  - 输出文件：chapters/03-select-where-order-limit.md（中英双语）

## Task 4：聚合（COUNT/SUM/AVG）与分组（GROUP BY）
- 学完你必须能做到什么（可操作）
  - 统计行数、求和、平均
  - 按分类分组统计
- 本章节必须包含：
  - 背景解释：为什么“汇总”很重要
  - 最小可运行示例：为 products 增加 category 并分组统计
  - 常见错误：忘记 GROUP BY、混用聚合与非聚合列
  - 自测题：统计每个分类的商品数量
  - 输出文件：chapters/04-aggregate-groupby.md（中英双语）

## Task 5：多表与 JOIN（把“订单”系统跑起来）
- 学完你必须能做到什么（可操作）
  - 创建 orders / order_items 两张表
  - 用 JOIN 查出“订单明细”（订单 + 商品 + 数量）
- 本章节必须包含：
  - 生活化直觉：为什么要拆表（避免重复）
  - 最小可运行示例：创建三表 + 插入样例订单 + JOIN 查询
  - 每一步为什么：外键（foreign key）的意义
  - 常见错误：JOIN 条件写错、列名歧义
  - 自测题：新增一笔订单并查出明细
  - 输出文件：chapters/05-joins-orders.md（中英双语）

## Task 6：约束（constraints）与索引（index）
- 学完你必须能做到什么（可操作）
  - 用 PRIMARY KEY / UNIQUE / NOT NULL
  - 创建索引并理解它解决什么问题
- 本章节必须包含：
  - 背景解释：数据“质量”如何保证
  - 最小示例：演示插入重复值失败、NULL 失败
  - 索引直觉：像书的目录
  - 常见错误：误以为索引会自动修复慢查询
  - 自测题：为 products(name) 添加 UNIQUE 并验证
  - 输出文件：chapters/06-constraints-indexes.md（中英双语）

## Task 7：事务（Transaction）与“要么全成功要么全失败”
- 学完你必须能做到什么（可操作）
  - 用 BEGIN/COMMIT/ROLLBACK
  - 能解释为什么需要事务
- 本章节必须包含：
  - 生活化直觉：转账/库存扣减
  - 最小示例：故意制造中途失败，观察回滚
  - 常见错误：忘记 COMMIT 导致看不到数据
  - 自测题：写一段事务脚本并验证结果
  - 输出文件：chapters/07-transactions.md（中英双语）

## Task 8：验证与返工
- 学完你必须能做到什么（可操作）
  - 读者按章独立复现，每章都有“能否自学”的验证结论
- 本章节必须包含：
  - Validator 的逐章检查清单
  - PASS/FAIL + 卡点 + 修改建议
  - 输出文件：VALIDATION_REPORT.md

---

## Builder 写作指令（强制）
- 每个概念：生活化直觉 → 技术定义 → 可运行示例（输入→输出）
- 每小节结尾必须写：👉 现在你已经可以……
- 中英双语：先中文后英文（或相反），但必须对应一致。

## Repo 结构约定
- `chapters/`：章节（md）
- `scripts/`：可一键跑的脚本（shell + sql）
- `data/`：生成的数据库（默认脚本会创建）
