/*
D08｜各部門薪資排名，保留第 1、2 名
資料庫：sql_scenario_challenges（PostgreSQL）

列出 2025 年 1 月薪資在各自部門排第 1 或第 2 名的員工。每位員工輸出一列。
同一部門內，最高的薪資金額是第 1 名，次高的不同金額是第 2 名。領相同金額的員工並列，全部列出。
例如某部門四名員工的薪資是 90、90、80、70。結果列出三人，
兩名領 90 的員工都是第 1 名，領 80 的員工是第 2 名。
部門只有一種薪資金額時，符合條件的員工都列為第 1 名。
沒有當月薪資紀錄、薪資金額為 NULL，或沒有部門的員工，不參與排名。

輸出：dept_id、eno、amount、salary_rank。順序不限。

可用資料表（僅列相關欄位）
public.employee
  eno      text     員工編號，主鍵
  dept_id  text     所屬部門，外鍵參照 department.dept_id，可為 NULL
public.salary
  eno      text     員工編號，外鍵參照 employee.eno
  month    text     薪資月份，格式 YYYY-MM
  amount   numeric  薪資金額，可為 NULL
  主鍵為 (eno, month)，兩欄均不可為 NULL。
*/

-- 獨立作答區

with all_rank AS(
  SELECT
    e.dept_id,
    e.eno,
    s.amount,
    DENSE_RANK() OVER (PARTITION BY e.dept_id ORDER BY s.amount DESC) AS salary_rank
  FROM employee AS e
  LEFT JOIN salary AS s
    ON e.eno = s.eno
  WHERE s.month = '2025-01' AND s.eno IS NOT NULL AND e.dept_id IS NOT NULL AND s.amount IS NOT NULL
)
SELECT *
FROM all_rank
WHERE salary_rank <= 2;

