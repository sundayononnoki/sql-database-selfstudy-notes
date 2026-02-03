# 06｜约束（Constraints）与索引（Index）

> 本章目标：你能用约束保证数据质量，并用索引理解“为什么查询会更快”。

---

## 1. 生活化直觉
**中文**：
- 约束 = 表格的“规则”，防止你填错。
- 索引 = 书的“目录”，让你更快翻到想看的页。

**English**:
- Constraints = rules to prevent bad data.
- Index = a book’s index/table of contents for faster lookup.

👉 现在你已经知道：约束管正确，索引管速度。

---

## 2. 约束：NOT NULL / UNIQUE / PRIMARY KEY

### 2.1 NOT NULL：不允许空
在我们的 schema 里：`name TEXT NOT NULL`。

尝试插入空 name（应该失败）：
```sql
INSERT INTO products (id, name, category, price_cents)
VALUES (999, NULL, 'Food', 100);
```

👉 现在你已经可以用 NOT NULL 理解“不能为空”。

### 2.2 UNIQUE：不允许重复
SQLite 里可以这样做（示例：要求 name 唯一）：
```sql
CREATE UNIQUE INDEX IF NOT EXISTS ux_products_name ON products(name);
```

然后尝试插入重复 name（应失败）：
```sql
INSERT INTO products (id, name, category, price_cents)
VALUES (1000, 'Apple', 'Food', 100);
```

👉 现在你已经可以用 UNIQUE 防止重复数据。

### 2.3 PRIMARY KEY：每行的身份证
`id INTEGER PRIMARY KEY` 表示：每行都有一个唯一 id。

👉 现在你已经可以解释主键的作用。

---

## 3. 索引：Index
我们在脚本里已经创建了：
- `idx_products_name`（普通索引）

你可以用 `.schema` 看它：
```sql
.schema products
```

**为什么索引能加速？**
- 中文：没有索引时，数据库像“从头到尾逐行找”。
- 有索引时，数据库像“先看目录定位，再跳过去”。

**English**: Without an index, DB scans row by row. With an index, it can jump directly.

👉 现在你已经可以用“目录”类比解释索引。

---

## 常见误区
1) 误以为“有索引就一定快”
- 如果表很小，差别可能不明显。

2) 误以为索引能修复写得很烂的查询
- 查询逻辑不对，索引也救不了。

👉 现在你已经知道索引不是万能药。

---

## 自测题
1) 创建一个 UNIQUE 规则（使用 UNIQUE INDEX）让 products.name 不可重复。
2) 试着插入重复 name，确认失败。

👉 现在你已经可以用约束保证数据不被写坏。
