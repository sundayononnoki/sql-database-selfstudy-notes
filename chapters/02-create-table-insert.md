# 02｜从 0 建表（CREATE TABLE）并插入数据（INSERT）

> 本章目标：你将创建第一张表 `products`，插入 5 行数据，并能查出来。

---

## 1. 生活化直觉：表/行/列是什么？
**中文**：把表想成 Excel 工作表：
- 列（column）= 每一列的标题（例如“商品名”“价格”）
- 行（row）= 一条记录（例如“一杯咖啡，450 分”）

**English**: Think of a table like an Excel sheet:
- Column = a field (e.g., name, price)
- Row = one record (e.g., Coffee, 450 cents)

👉 现在你已经可以把 SQL 表类比成 Excel 表格来理解。

---

## 2. 技术定义：SQL 在这里做两件事
- `CREATE TABLE`：定义“长什么样”（列名、类型、规则）
- `INSERT`：往里放数据

English:
- `CREATE TABLE`: define the schema
- `INSERT`: put data into the table

👉 现在你已经知道：先定义结构，再放数据。

---

## 3. 最小可运行示例（从零到能查出数据）

### 3.1 打开数据库
如果你在仓库根目录：
```bash
sqlite3 data/shop.db
```

👉 现在你已经可以进入 sqlite3。

### 3.2 建表（CREATE TABLE）
把下面整段复制进 `sqlite>`：

```sql
DROP TABLE IF EXISTS products;

CREATE TABLE products (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  price_cents INTEGER NOT NULL
);
```

**为什么要写 `DROP TABLE IF EXISTS`？**
- 中文：为了让你可以反复练习，不怕“表已存在”。
- English: So you can re-run the script safely.

👉 现在你已经可以创建一张新表，并理解为什么要先 drop。

### 3.3 看看表是否真的存在
```sql
.tables
```
你应该能看到：`products`

👉 现在你已经可以验证：表创建成功。

### 3.4 插入数据（INSERT）
复制粘贴：

```sql
INSERT INTO products (id, name, category, price_cents) VALUES
  (1, 'Apple',  'Food', 120),
  (2, 'Banana', 'Food', 80),
  (3, 'Notebook', 'Stationery', 350),
  (4, 'Pen', 'Stationery', 150),
  (5, 'Coffee', 'Drink', 450);
```

**为什么字符串要用单引号 `'...'`？**
- 中文：SQL 规定文本用引号包起来。
- English: SQL requires quotes for text values.

👉 现在你已经可以插入多行数据。

### 3.5 查询出来（SELECT）
```sql
SELECT id, name, category, price_cents FROM products ORDER BY id;
```
你会看到 5 行。

👉 现在你已经可以把插入的数据查出来并确认顺序。

---

## 常见错误（错误示例 + 修复）

### 错误 1：忘记逗号
错误示例：
```sql
CREATE TABLE products (
  id INTEGER PRIMARY KEY
  name TEXT NOT NULL
);
```
修复：每个列定义之间需要逗号。

### 错误 2：字符串没加引号
错误示例：
```sql
INSERT INTO products (id, name) VALUES (1, Apple);
```
修复：
```sql
INSERT INTO products (id, name) VALUES (1, 'Apple');
```

### 错误 3：列数不匹配
错误示例：
```sql
INSERT INTO products (id, name) VALUES (1, 'Apple', 'Food');
```
修复：列名和 values 的数量要一致。

👉 现在你已经知道 3 种最常见的建表/插入报错怎么修。

---

## 自测题（验证你真的会了）
1) 新增一个商品：`Water`，分类 `Drink`，价格 `200` 分。
2) 用 SELECT 把它查出来。

参考答案（不要直接抄，先自己写）：
```sql
INSERT INTO products (id, name, category, price_cents) VALUES (6, 'Water', 'Drink', 200);
SELECT * FROM products WHERE name = 'Water';
```

👉 现在你已经可以独立创建表并插入/查询数据。
