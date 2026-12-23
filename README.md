# SQL Scenario Challenges

在 Chat 輸入 **接續 SQL**。Chat 核對[學習進度](doc/LEARNING_STATE.md)與[複習表](doc/REVIEW_SCHEDULE.md)，負責選題和批改。Codex 依指令備檔、驗證與保存紀錄。較新的本機作答須保留，與 GitHub 按嘗試編號核對。

**求職主線固定 46 題，額外複習最多 16 次。** 主線每題最多修正兩次，未通過仍保留弱點並前進。可同步投遞履歷，兩回模擬面試後結束集中訓練。

[協作規範](AGENTS.md) · [路線圖](doc/LEARNING_ROADMAP.md) · [能力矩陣](doc/SKILL_MATRIX.md) · [資料庫實驗](doc/DATABASE_FUNDAMENTALS.md)

## 在 VS Code 作答

1. 使用 Microsoft PostgreSQL（ms-ossdata.vscode-pgsql）。開啟 Codex 準備的 .sql 檔，確認右下角語言為 SQL，選「連線到 PostgreSQL」或 PGSQL 狀態列。若同時裝有 SQL Server 或 SQLite，請從 PostgreSQL 選單操作，避免使用錯誤的連線。
2. 選已核對的本機伺服器及 sql_scenario_challenges，從 PostgreSQL 總管展開資料庫、結構描述、資料表和欄位，比對[員工篇定義](employee-data/README.md)。登入資訊只在本機介面輸入。若找不到目標庫，先查明執行個體，不向其他庫灌入資料。
3. 在空白區自行作答。輸入部分名稱即可自動提示，若沒有反應，用 F1 搜尋「觸發建議」並選一般建議。傳統清單可用，避免接受會產生核心邏輯的 AI 內嵌建議。若需停用 AI，優先採工作區範圍，先確認再調整。
4. 選取要執行的唯讀語句，使用 PostgreSQL 的 Run Query，在結果格核對欄位與筆數。儲存後說「檢查實作成果」，結束說「收工」。不需在聊天重打 SQL 或手動維護紀錄。

## 連線驗收與排除問題

2026-12-22 已從 VS Code 在本機 PostgreSQL 18 確認同名庫不存在後建立專用庫。public 五表的欄位、型別、可空性、主外鍵與腳本相符，50 筆資料逐表比對通過。日常不需重跑建表或載入腳本。

- 重開練習檔先看編輯器上方的資料庫名稱。若顯示中斷，優先選預設資料庫為 `sql_scenario_challenges` 的專用設定檔。連線設定留在 VS Code 使用者層級，不寫入專案。若顯示 postgres，按 F1 執行「PGSQL: 變更資料庫 (PostgreSQL)」，選 sql_scenario_challenges。各編輯器分別確認。可用 Shift+Enter 執行選取的唯讀查詢，從結果格核對。
- 總管路徑為 Databases → sql_scenario_challenges → Schemas → public → Tables。新建表未出現提示時，按 F1 執行「PGSQL: 重新整理 IntelliSense 快取」。
- 本機實測 Ctrl+Space 會切換中文輸入狀態。切到英文後直接鍵入部分名稱或別名加句點，用方向鍵與 Tab 選取。手動叫出清單可用 F1 →「觸發建議」。已驗證一般關鍵字、schema、表、欄位、別名提示及語法高亮，無須啟用 AI 內嵌建議。

## 三個情境

[員工資料](employee-data/README.md)保留原始作答。咖啡廳涵蓋會員、商品、訂單明細與排班。叫車涵蓋司機、乘客、車輛、行程、付款、評價與促銷。三組題庫各有 30 題，員工篇歷史作答另計，咖啡廳與叫車主線各精選 10 題。後兩組在進入該階段時才準備環境。

查詢主題包括篩選、排序、分組、JOIN、子查詢、集合運算、CTE、視窗函數與 View。

## 題庫來源

The exercises in this repository are adapted from Bonnie Chou's SQL challenge series.

- [SQL 練習 30 題：員工資料篇](https://www.bonnie-chou.com/posts/sql-challenges-30-employee-data)
- [SQL 練習 30 題：咖啡廳篇](https://www.bonnie-chou.com/posts/sql-challenges-30-coffee-shop)
- [SQL 練習 30 題：叫車服務篇](https://www.bonnie-chou.com/posts/sql-challenges-30-ride-hailing-service)

The original exercises use SQLite. This repository implements the exercises using PostgreSQL for practice and portfolio purposes.
