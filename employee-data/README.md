# Employee Data｜PostgreSQL 員工資料篇

[回到學習進度](../doc/LEARNING_STATE.md) · [VS Code 使用說明](../README.md) · [診斷題](../doc/LEARNING_ROADMAP.md)

歷史作答已涵蓋基礎、中等、進階各十題。原檔保留於 solutions 下的 basic、intermediate、advanced。請先獨立作答再回顧。實際驗收及目前能力另見進度與矩陣。

## 資料庫核對基準

以下來自 [schema](database/01_schema.sql) 和 [seed](database/02_seed.sql)，不是實庫查詢值。僅供核對，既有庫不可重跑初始化。目標為 sql_scenario_challenges，腳本未限定 schema，連線時需核實搜尋路徑。

| 表 | 主鍵 | 其他欄位 | Seed 筆數 |
|---|---|---|---:|
| department | dept_id text | dname text | 4 |
| employee | eno text | ename text、gender text、age integer、dept_id text、hire_date date | 12 |
| project | pno text | pname text、dept_id text、budget numeric(12,2) | 6 |
| assignment | eno text、pno text | hours integer | 16 |
| salary | eno text、month text | amount numeric(10,2) | 12 |

主鍵不可空，其餘欄位允許 NULL。employee 和 project 的 dept_id 參照 department。assignment 的 eno、pno 分別參照 employee、project，salary 的 eno 參照 employee。月份為 YYYY-MM 文字。

## 診斷適用性

依檔案定義，D01–D08、D10 所需欄位齊備，D07 不必建立物件。D09 使用題內獨立資料。實際執行仍需確認連線。

- D01、D02、D05 補測未知值、日期與數值臨界點，包含專案總時數恰好達門檻。
- D03、D04、D06、D10 需測未配對、空部門、跨部門及並列。種子中每位員工都有分派，所有專案也都有員工。
- D08 補同部門並列與未知薪資。原始薪資僅一個月，D09 不依賴原表。
- 反例用隔離資料或口頭推演，標記證據種類。保留既有庫與作答。

## Topics

- SELECT / WHERE / ORDER BY
- Aggregate functions
- GROUP BY / HAVING
- INNER JOIN / LEFT JOIN
- Subqueries
- EXISTS / NOT EXISTS
- Common Table Expressions (CTEs)
- Window functions
- Views

## Source

Exercises adapted from:

[SQL 練習 30 題：員工資料篇](https://www.bonnie-chou.com/posts/sql-challenges-30-employee-data)

The original exercises use SQLite. This repository implements the exercises using PostgreSQL.
