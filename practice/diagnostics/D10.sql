/*
D10｜各部門總工時最高的員工
資料庫 sql_scenario_challenges（PostgreSQL）

把每位員工在所有專案中的投入時數加起來。接著找出各部門總工時
最高的員工。同一部門有多人並列最高時，每人各列一筆。

依員工所屬部門比較。沒有部門的員工不參與比較，沒有員工的部門
不出現在結果裡。缺少專案紀錄或只有 NULL 工時的員工，總工時算 0，
仍參與部門內的比較。個別專案的 NULL 工時也算 0。

例如某部門三名員工的總工時是 12、12、0，結果列出兩名總工時
為 12 的員工。若該部門三人的總工時都是 0，就列出三人。

輸出欄位為 dept_id、eno、total_hours，列的順序不限。

可用資料表（僅列相關欄位）
public.employee
  eno      text     員工編號，主鍵，不可為 NULL
  dept_id  text     所屬部門，外鍵參照 department.dept_id，可為 NULL
public.assignment
  eno      text     員工編號，外鍵參照 employee.eno
  pno      text     專案編號，外鍵參照 project.pno
  hours    integer  該員工在此專案的投入時數，可為 NULL
  主鍵為 (eno, pno)，兩欄均不可為 NULL。

限時 15 分鐘，從開始寫 SQL 算起。交卷後用 90 秒說明查詢各步驟
的每列代表什麼，以及如何確認並列或沒有工時的人處理正確。
*/

-- 獨立作答區

WITH temp_table AS(
  SELECT
    e.dept_id,
    e.eno,
    SUM(a.hours) AS total_hours,
    RANK() OVER(PARTITION BY e.dept_id ORDER BY SUM(a.hours)) as hours_rank
  FROM assignment AS a
  LEFT JOIN employee AS e
    ON a.eno = e.eno AND e.dept_id IS NOT NULL
  WHERE e.eno IS NOT NULL AND a.hours IS NOT NULL
  GROUP BY e.dept_id, e.eno
)
SELECT
  dept_id,
  eno,
  total_hours
FROM temp_table
WHERE hours_rank = 1;



-- 驗證區（可留白）
