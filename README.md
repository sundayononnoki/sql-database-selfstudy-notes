# SQL Database 零基础自学笔记（SQLite 可复现） / Self-Study SQL Database Notes (Runnable with SQLite)

这是一套“照着做就会”的 SQL Database 自学教材：你不需要老师、不需要背景知识，只要按步骤复制粘贴运行，就能 100% 复现。

This is a follow-along, runnable SQL self-study book. No prior knowledge required—copy/paste and you can reproduce everything.

## 你将学会什么 / What you will learn
- 用 SQLite 在本地创建数据库文件、建表、写 SQL、看到结果。
- 从 0 写出可验证的查询：筛选、排序、聚合、分组。
- 设计表结构：主键/外键/约束/索引。
- 使用 JOIN 连接多张表。
- 理解事务（transaction）与并发的直觉。

## 目录 / Contents
- [MULTI_AGENT_PLAN.md](./MULTI_AGENT_PLAN.md) — 任务拆解（原子级）/ atomic tasks
- [chapters/](./chapters) — 教材章节 / chapters
- [scripts/](./scripts) — 一键运行脚本与 SQL 文件 / runnable scripts

## 环境准备（必须）/ Prerequisites
你只需要一个命令行 + `sqlite3`。

You only need a terminal and `sqlite3`.

### 安装 sqlite3 / Install sqlite3
- macOS（Homebrew）
  - `brew install sqlite`
- Ubuntu/Debian
  - `sudo apt-get update && sudo apt-get install -y sqlite3`
- Fedora
  - `sudo dnf install -y sqlite`
- Windows
  - 推荐：安装 **SQLite Tools** 或使用 **WSL**。
  - 方案 A（官方 zip）：https://www.sqlite.org/download.html （下载 sqlite-tools-win-x64）
  - 方案 B（WSL）：在 WSL 里按 Ubuntu 的安装命令安装。

## 立即开始 / Quick start
在仓库根目录执行：

```bash
bash scripts/run_all.sh
```

你会看到每一步的输出，并在 `data/shop.db` 得到一个可反复练习的数据库。

You will see outputs for each step and get a reusable database at `data/shop.db`.

## 学习方式（强烈建议）/ How to study
- 每章都有“最小可运行示例”。先跑起来，再看解释。
- 遇到报错：先看“常见错误”小节，再对照命令。
- 每个小节末尾都有：👉 现在你已经可以……（用来确认你学会了什么）。

## License
MIT
