-- F01-r2｜各部門符合條件的員工人數
-- 資料庫 sql_scenario_challenges
--
-- 統計各部門自 2018-01-01 起（含當日）到職，且年齡未滿 30 歲或年齡未知的員工人數。
-- 到職日期未知者一律排除。每個部門列出一列，沒有符合者計為 0。
--
-- public.department（部門）
--   dept_id    text     部門編號，主鍵，非 NULL
--   dname      text     部門名稱，可為 NULL
-- public.employee（員工）
--   eno        text     員工編號，主鍵，非 NULL
--   ename      text     員工姓名，可為 NULL
--   gender     text     性別，可為 NULL
--   age        integer  年齡，可為 NULL
--   dept_id    text     部門編號，可為 NULL，外鍵參照 public.department.dept_id
--   hire_date  date     到職日期，可為 NULL
--
-- 輸出欄位依序為 dept_id、dname、employee_count（符合條件的員工人數）
-- 排序依序為 employee_count DESC、dept_id ASC

-- 作答區


-- 作答區
SELECT
    d.dept_id,
    d.dname,
    COALESCE(COUNT(e.eno), 0) AS employee_count
FROM department AS d
LEFT JOIN employee AS e
    ON e.dept_id = d.dept_id AND e.hire_date IS NOT NULL AND
    e.hire_date >= DATE '2018-01-01' AND
    (e.age IS NULL OR e.age < 30)
GROUP BY d.dept_id
ORDER BY  COALESCE(COUNT(e.eno), 0) DESC, d.dept_id ASC;


-- 驗證區


