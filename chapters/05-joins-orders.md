# 05｜多表与 JOIN：把“订单明细”查出来

> 本章目标：你能理解为什么要拆表，并写出 JOIN 查订单明细。

---

## 1. 生活化直觉：为什么要拆表？
**中文**：如果每条订单都把商品名/价格重复写一遍，会非常浪费，也容易写错。
所以我们把“商品信息”放在 products，把“订单”放在 orders，把“订单里买了什么”放在 order_items。

**English**: Repeating product info in every order is wasteful and error-prone. We separate into products, orders, and order_items.

👉 现在你已经可以解释：拆表是为了避免重复与错误。

---

## 2. 最小可运行示例（先一键准备数据）
先运行：
```bash
bash scripts/run_all.sh
```
然后进入：
```bash
sqlite3 data/shop.db
```

👉 现在你已经可以得到包含 3 张表的示例数据库。

---

## 3. JOIN 是什么（技术定义）
**中文**：JOIN = “把两张表按某个条件对齐，拼到一起看”。

**English**: JOIN aligns rows from two tables based on a condition.

👉 现在你已经知道 JOIN 的一句话定义。

---

## 4. 查订单明细（订单 + 商品 + 数量）
复制执行：

```sql
SELECT
  o.id AS order_id,
  o.customer_name,
  p.name AS product_name,
  oi.quantity,
  (oi.quantity * p.price_cents) AS line_total_cents
FROM orders o
JOIN order_items oi ON oi.order_id = o.id
JOIN products p ON p.id = oi.product_id
ORDER BY o.id, p.id;
```

**每一步为什么这么写？**
- `orders o`：给表起短名字（alias），写起来更短。
- `oi ON oi.order_id = o.id`：把同一个订单的明细对齐。
- `p ON p.id = oi.product_id`：把明细里的 product_id 对应到商品。
- `AS ...`：给输出列起一个更好读的名字。

👉 现在你已经可以写出一个完整的多表 JOIN 查询。

---

## 常见错误
1) JOIN 条件写错
- 错误：`JOIN products p ON p.id = o.id`（订单 id 不是商品 id）
- 正确：`p.id = oi.product_id`

2) 列名歧义（ambiguous column）
- 当两张表都有 `id` 时，写 `SELECT id` 会报错。
- 解决：明确写 `o.id` 或 `p.id`。

👉 现在你已经知道 JOIN 最容易错的两个点。

---

## 自测题
1) 新增一个订单（customer_name=YourName）
2) 给订单加两条 order_items
3) 用上面的 JOIN 查询查出你的订单明细

👉 现在你已经可以自己造数据并用 JOIN 验证。
