# 03｜查询基础：SELECT / WHERE / ORDER BY / LIMIT

> 本章目标：你能像“筛选 Excel”一样写查询：筛选、排序、取前 N 条。

---

## 1. 生活化直觉
**中文**：
- WHERE = 过滤条件（只看符合的行）
- ORDER BY = 排序（按价格从高到低）
- LIMIT = 只取前几条（前 2 条）

**English**:
- WHERE = filter
- ORDER BY = sort
- LIMIT = take top N

👉 现在你已经可以把三件事对应到“筛选/排序/取前几条”。

---

## 2. 最小可运行示例（复制就能跑）

先确保你有数据（如果不确定，运行）：
```bash
bash scripts/run_all.sh
```

进入 sqlite：
```bash
sqlite3 data/shop.db
```

### 2.1 SELECT：选出你想看的列
```sql
SELECT name, price_cents FROM products;
```
为什么：只看需要的列，结果更清晰。

👉 现在你已经可以选出指定列。

### 2.2 WHERE：只看 Stationery
```sql
SELECT name, price_cents
FROM products
WHERE category = 'Stationery';
```
为什么：先过滤，再考虑排序。

👉 现在你已经可以用 WHERE 做筛选。

### 2.3 ORDER BY：按价格从贵到便宜
```sql
SELECT name, price_cents
FROM products
WHERE category = 'Stationery'
ORDER BY price_cents DESC;
```
为什么：DESC = 降序（大→小）。ASC = 升序（小→大）。默认是 ASC。

👉 现在你已经可以按数值排序。

### 2.4 LIMIT：只取前 2 个
```sql
SELECT name, price_cents
FROM products
WHERE category = 'Stationery'
ORDER BY price_cents DESC
LIMIT 2;
```
为什么：现实里你经常只需要“最贵的前 2 个”“最新的前 10 条”。

👉 现在你已经可以组合筛选 + 排序 + 限制条数。

---

## 常见错误
1) 把字符串当数字 / 把数字当字符串
- 错误示例：`WHERE price_cents = '450'`（有时能工作，但容易让你误会类型）
- 建议：数字不加引号：`WHERE price_cents = 450`

2) 忘记 DESC
- 你以为是“从贵到便宜”，结果是“从便宜到贵”。

👉 现在你已经知道最常见的两种查询误区。

---

## 自测题
写出下面 3 条查询，并运行验证：
1) 找出 `Food` 分类的所有商品
2) 找出价格 >= 200 的商品，按价格从高到低
3) 找出最便宜的 2 个商品

👉 现在你已经可以写出基础查询并验证结果。
