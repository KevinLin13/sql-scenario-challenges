/*
D04｜部門薪資與專案工時
資料庫：sql_scenario_challenges（PostgreSQL）

需求：為部門名冊中的每個部門列出 2025 年 1 月薪資總額與所有專案的投入總時數。
兩項數字都按員工所屬部門計算，即使專案由其他部門負責也一樣。
月份限制只適用於薪資。薪資或工時缺少紀錄或數值為 NULL 時，該項計零。
沒有員工的部門也要列出。

輸出：dept_id、薪資總額、投入總時數。後兩欄名稱自訂，列的順序不限。

可用資料表（僅列相關欄位，主鍵各欄均不可為 NULL）
public.department  部門名冊
  dept_id  text     部門編號，主鍵

public.employee    員工名冊
  eno      text     員工編號，主鍵
  dept_id  text     所屬部門，外鍵參照 department.dept_id，可為 NULL

public.salary      每位員工每月一筆薪資，主鍵 (eno, month)
  eno      text     員工編號，外鍵參照 employee.eno
  month    text     薪資月份，格式 YYYY-MM
  amount   numeric  薪資金額，可為 NULL

public.assignment  每位員工在每個參與的專案各一筆紀錄，主鍵 (eno, pno)
  eno      text     員工編號，外鍵參照 employee.eno
  pno      text     專案編號，外鍵參照 project.pno
  hours    integer  投入時數，可為 NULL

核對：請用一名參與兩個專案的員工為例，說明如何確認這名員工的月薪只算一次。
*/

-- 獨立作答區

WITH MonthAmount AS (
  SELECT
    d.dept_id,
    COALESCE(SUM(s.amount), 0) AS month_amount
  FROM department AS d
  LEFT JOIN employee AS e
    ON d.dept_id = e.dept_id
  LEFT JOIN salary AS s
    ON e.eno = s.eno AND s.month = '2025-01'
  GROUP BY d.dept_id, s.month
),
TotalHours AS (
  SELECT
    d.dept_id,
    COALESCE(SUM(a.hours), 0) AS total_hours
  FROM department AS d
  LEFT JOIN employee AS e
    ON d.dept_id = e.dept_id
  LEFT JOIN assignment AS a
    ON e.eno = a.eno
  GROUP BY d.dept_id
)
SELECT
  m.dept_id,
  m.month_amount,
  t.total_hours
FROM MonthAmount AS m
LEFT JOIN TotalHours AS t
  ON m.dept_id = t.dept_id;

-- 核對
-- 分開使用CTE計算後再合併成一張表就沒有重複計算的問題。
