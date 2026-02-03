# 04｜汇总：COUNT / SUM / AVG + GROUP BY

> 本章目标：你能统计数量、平均值，并按分类汇总。

---

## 1. 生活化直觉
**中文**：聚合就像“把一堆数字算个总和/平均/数量”。

**English**: Aggregation is summarizing many rows into a single number (count/sum/avg).

👉 现在你已经知道：聚合 = 汇总。

---

## 2. 最小可运行示例

### 2.1 COUNT：一共有多少商品？
```sql
SELECT COUNT(*) AS product_count FROM products;
```
为什么：`COUNT(*)` 数行数。

👉 现在你已经可以统计行数。

### 2.2 AVG：平均价格是多少？
```sql
SELECT AVG(price_cents) AS avg_price_cents FROM products;
```
为什么：AVG 会把所有 price_cents 平均。

👉 现在你已经可以计算平均值。

### 2.3 GROUP BY：每个分类各有多少商品？
```sql
SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category
ORDER BY product_count DESC;
```
为什么：GROUP BY 会把同一 category 的行放在同一组里，再对每组做 COUNT。

👉 现在你已经可以按分类做汇总统计。

---

## 常见错误
1) 忘记 GROUP BY
- 错误：`SELECT category, COUNT(*) FROM products;`（多数数据库会报错或给你意料外结果）
- 正确：有非聚合列（category）就要 GROUP BY。

2) 混用聚合与明细列
- 规则：SELECT 里出现的列，要么是聚合函数，要么出现在 GROUP BY。

👉 现在你已经知道 GROUP BY 的硬规则。

---

## 自测题
1) 统计每个分类的平均价格
2) 统计 `Stationery` 分类一共有多少个

👉 现在你已经可以写出最常见的统计类 SQL。
