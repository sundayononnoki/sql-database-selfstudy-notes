# 07｜事务（Transaction）：要么全成功，要么全失败

> 本章目标：你能用 BEGIN/COMMIT/ROLLBACK 做一次可复现的“中途失败就回滚”。

---

## 1. 生活化直觉
**中文**：事务像“转账”。你不希望出现：钱扣了但对方没收到。
所以必须：要么两步都成功，要么全部撤销。

**English**: A transaction is like a bank transfer—you don’t want money deducted without the receiver getting it.

👉 现在你已经理解事务解决的问题：避免“半成功”。

---

## 2. 最小可运行示例（制造失败，然后回滚）

进入 sqlite：
```bash
sqlite3 data/shop.db
```

### 2.1 先看当前产品数量
```sql
SELECT COUNT(*) AS before_count FROM products;
```

👉 现在你已经知道如何在操作前做“对照检查”。

### 2.2 开始事务
```sql
BEGIN;
```

### 2.3 在事务里做两件事
第一件：插入一个新商品（OK）
```sql
INSERT INTO products (id, name, category, price_cents)
VALUES (2000, 'TxDemo', 'Food', 999);
```

第二件：故意制造失败（违反 NOT NULL）
```sql
INSERT INTO products (id, name, category, price_cents)
VALUES (2001, NULL, 'Food', 999);
```

此时你会看到报错。

👉 现在你已经亲眼看到：事务中途会发生错误。

### 2.4 回滚（ROLLBACK）
```sql
ROLLBACK;
```

### 2.5 再次检查产品数量（应该不变）
```sql
SELECT COUNT(*) AS after_count FROM products;
SELECT * FROM products WHERE id = 2000;
```
你应该查不到 id=2000 的那行（因为回滚了）。

👉 现在你已经可以验证：ROLLBACK 会撤销事务内的所有变更。

---

## 3. COMMIT 是什么？
如果你想“真的保存”事务里成功的改动，要用：
```sql
COMMIT;
```

**常见错误**：忘记 COMMIT
- 中文：你以为写入了，但退出后不见了。
- English: You think it’s saved, but it’s not.

👉 现在你已经知道：BEGIN 后要么 COMMIT，要么 ROLLBACK。

---

## 自测题
1) BEGIN
2) 插入一条合法数据
3) COMMIT
4) 退出 sqlite3 再进入
5) 还能查到那条数据

👉 现在你已经可以用事务保证“要么全成功要么全失败”。
