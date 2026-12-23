/*
D07｜專案名單、筆數與 View
資料庫：sql_scenario_challenges（PostgreSQL）
資料表：public.project，每列代表一個專案。

pno      text     專案編號，主鍵，不可為 NULL
pname    text     專案名稱，可為 NULL
budget   numeric  專案預算，可為 NULL

使用 CTE 完成兩個查詢。
1. 列出預算嚴格高於全公司專案平均預算的專案，輸出 pno、pname、budget，
   依 pno 遞增。平均值依資料計算，忽略未知預算。
2. 計算這份名單上的專案數，輸出一列、一欄 project_count。
   若沒有符合條件的專案，回傳 0。

SQL 寫完後，口頭說明另一位同事明天若要按名稱查詢這份名單，
你會如何用一般 View 提供，以及本題 CTE 的有效範圍。
本題只執行唯讀查詢。View 口頭說明即可。
*/

-- 獨立作答區
WITH avg_budget AS (
   SELECT AVG(budget)
   FROM project
)
SELECT
   pno,
   pname,
   budget
FROM project
WHERE budget > (
   SELECT * FROM avg_budget
)
ORDER BY pno ASC;



WITH avg_budget AS (
   SELECT AVG(budget)
   FROM project
)
SELECT
   COUNT(pno) AS project_count
FROM project
WHERE budget > (
   SELECT * FROM avg_budget
);
