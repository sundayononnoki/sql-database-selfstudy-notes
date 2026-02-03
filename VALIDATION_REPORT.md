# VALIDATION_REPORT.md

> Validator 视角：假设读者零基础、只看单章，是否能完全自学并复现。

## 总结 / Summary
- 01 ✅ PASS
- 02 ✅ PASS
- 03 ✅ PASS
- 04 ✅ PASS
- 05 ✅ PASS
- 06 ⚠️ PASS（建议补强：UNIQUE vs UNIQUE INDEX 的解释与差异）
- 07 ✅ PASS

---

## 01-setup-sqlite.md
- 结果：✅ PASS
- 可能卡住：Windows 用户 PATH/解压步骤
- 建议：后续可补一段“如何把 sqlite3.exe 加入 PATH”截图式说明。

## 02-create-table-insert.md
- 结果：✅ PASS
- 可能卡住：交互模式里粘贴多行 SQL
- 建议：可补一句：粘贴后按回车两次结束语句（或确保以分号结尾）。

## 03-select-where-order-limit.md
- 结果：✅ PASS
- 可能卡住：不知道自己是否在仓库根目录
- 建议：可在开头加一句：`pwd` 应该显示仓库目录。

## 04-aggregate-groupby.md
- 结果：✅ PASS
- 可能卡住：GROUP BY 规则（SELECT 列必须在 GROUP BY 或聚合）
- 建议：已说明，OK。

## 05-joins-orders.md
- 结果：✅ PASS
- 可能卡住：alias / 列名歧义
- 建议：可以在 SQL 里多加一行注释解释 alias。

## 06-constraints-indexes.md
- 结果：⚠️ PASS
- 可能卡住：为什么用 UNIQUE INDEX 实现 UNIQUE，而不是表级 UNIQUE 约束
- 建议：补一段“SQLite 里 UNIQUE INDEX 也是约束的一种实现方式”，并给出表级 UNIQUE 的替代写法示例。

## 07-transactions.md
- 结果：✅ PASS
- 可能卡住：错误发生后是否还能继续输入
- 建议：补一句：报错不影响继续输入下一条 SQL。
