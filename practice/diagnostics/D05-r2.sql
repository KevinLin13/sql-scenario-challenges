/*
D05｜高於平均預算的專案
資料庫：sql_scenario_challenges（PostgreSQL）
資料表：public.project，每列代表一個專案。

pno      text     專案編號，主鍵，不可為 NULL
pname    text     專案名稱，可為 NULL
dept_id  text     負責部門，外鍵參照 department.dept_id，可為 NULL
budget   numeric  專案預算，可為 NULL

需求：列出預算嚴格高於全公司專案平均預算的專案。
計算平均值時忽略未知預算。平均值須依資料計算，不可寫成固定數字。
輸出：pno、pname、budget，依 pno 遞增。
*/

-- 獨立作答區
WITH avg_budget AS(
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


-- 驗證區

