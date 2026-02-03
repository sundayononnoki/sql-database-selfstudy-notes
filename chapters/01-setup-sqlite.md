# 01｜把 SQLite 跑起来，并创建第一个数据库文件

> 本章目标：你将从 0 安装 `sqlite3`，并创建/打开一个真正的数据库文件 `data/shop.db`。

---

## 1. 先用一句话理解我们在干什么（生活化直觉）
**中文**：SQLite 就像一个“超级记事本文件”，你把结构化的数据写进去（表、行、列），以后随时能查。

**English**: SQLite is like a “super notebook file” that stores structured data (tables/rows/columns) and lets you query it anytime.

👉 现在你已经可以用一句话说清楚：SQLite 是一个本地数据库文件。

---

## 2. 技术定义（你不需要背，但要看懂）
**中文**：SQLite 是一个嵌入式（embedded）数据库。数据库就是一个文件（通常是 `.db`）。我们通过 `sqlite3` 命令行工具，用 SQL 对这个文件读写。

**English**: SQLite is an embedded database. The “database” is a file (often `.db`). We use the `sqlite3` CLI tool to read/write it via SQL.

👉 现在你已经可以分清楚：sqlite3（工具） vs shop.db（数据库文件）。

---

## 3. 安装 sqlite3（复制粘贴）

### macOS（Homebrew）
```bash
brew install sqlite
sqlite3 --version
```

### Ubuntu/Debian
```bash
sudo apt-get update
sudo apt-get install -y sqlite3
sqlite3 --version
```

### Fedora
```bash
sudo dnf install -y sqlite
sqlite3 --version
```

### Windows（两种推荐方式）
- 方式 A：官方工具（zip）
  1) 打开 https://www.sqlite.org/download.html
  2) 下载：`sqlite-tools-win-x64-*.zip`
  3) 解压，把里面的 `sqlite3.exe` 放到一个文件夹
  4) 用 PowerShell 进入该文件夹，执行：
     ```powershell
     .\sqlite3.exe --version
     ```
- 方式 B：WSL（更接近 Linux）
  1) 安装 WSL
  2) 进入 WSL 后按 Ubuntu 的方式安装

👉 现在你已经可以在终端里跑出 `sqlite3 --version` 并看到版本号。

---

## 4. 创建第一个数据库文件（最小可运行示例）

### 4.1 创建目录（为什么？）
**中文**：我们把数据库文件放进 `data/`，是为了把“数据”和“教材代码/脚本”分开，避免误删。

**English**: We keep the DB file in `data/` to separate “data” from scripts/docs.

```bash
# 在仓库根目录
mkdir -p data
```

👉 现在你已经可以创建一个专门放数据库的目录。

### 4.2 打开数据库（第一次打开会自动创建文件）
```bash
sqlite3 data/shop.db
```
你会看到类似：
```
SQLite version ...
Enter ".help" for usage hints.
sqlite>
```

👉 现在你已经可以进入 sqlite3 的交互模式（看到 sqlite>）。

---

## 5. 运行 3 条“确认你真的跑起来了”的命令

在 `sqlite>` 里依次输入：

### 5.1 查看版本（SQL）
```sql
select sqlite_version();
```
你会看到一个版本号（例如 `3.45.1`）。

### 5.2 看看现在有哪些表（sqlite3 内置命令，不是 SQL）
```sql
.tables
```
第一次会是空的（没有输出），这是正常的。

### 5.3 看看数据库结构（同样是内置命令）
```sql
.schema
```
第一次也可能没有输出，因为你还没建表。

👉 现在你已经可以验证：数据库能执行 SQL，并能查看表/结构。

---

## 6. 退出与重新进入（验证数据库文件真的存在）

退出：
```sql
.quit
```
再次进入：
```bash
sqlite3 data/shop.db
```

**你现在在做的验证是什么？**
- 如果 `shop.db` 是真实文件：你退出再进入，数据会保留。
- 如果它只是“临时内存”：退出就会丢。

👉 现在你已经可以确认：`data/shop.db` 是一个真实可保存的数据库文件。

---

## 常见错误（带错误示例）
1) `sqlite3: command not found`
- 说明：没安装或没加入 PATH。
- 解决：重新安装；Windows 用 `.\sqlite3.exe`；macOS 用 `brew install sqlite`。

2) 路径里有空格导致打不开
- 错误示例：`sqlite3 data/my db/shop.db`
- 正确：给路径加引号：`sqlite3 "data/my db/shop.db"`

👉 现在你已经知道遇到“找不到命令/路径问题”该怎么处理。

---

## 自测题（不用看后续章节也能做）
1) 你能运行 `sqlite3 --version` 并看到版本号吗？
2) 你能进入 `sqlite3 data/shop.db` 并运行 `select sqlite_version();` 吗？
3) 你能 `.quit` 再次进入，并确认文件还在吗？

👉 现在你已经可以独立完成 SQLite 安装与创建数据库文件。
