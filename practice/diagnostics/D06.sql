/*
D06｜未參與 Research 部門專案的員工
資料庫：sql_scenario_challenges（PostgreSQL）

需求：找出沒有參與任何 Research 部門所屬專案的員工，包含完全沒有參與專案的員工。
專案所屬部門以 project.dept_id 為準。用部門名稱 Research 辨識該部門。
輸出：eno、ename，每位符合條件的員工一列，順序不限。

可用資料表（僅列相關欄位）
public.employee
  eno      text  員工編號，主鍵
  ename    text  員工姓名，可為 NULL
public.assignment
  eno      text  員工編號，外鍵參照 employee.eno
  pno      text  專案編號，外鍵參照 project.pno
  主鍵為 (eno, pno)，兩欄均不可為 NULL。
public.project
  pno      text  專案編號，主鍵
  dept_id  text  專案所屬部門，外鍵參照 department.dept_id，可為 NULL
public.department
  dept_id  text  部門編號，主鍵
  dname    text  部門名稱，可為 NULL
*/

-- 獨立作答區
WITH reserch_dep_id AS(
  SELECT dept_id
  FROM department
  WHERE dname = 'Research'
),
reserch_pno AS(
  SELECT pno
  FROM project
  WHERE dept_id = reserch_dep_id
)
non_project_eno AS(
  SELECT e.eno
  FROM employee AS e
  LEFT JOIN assignment as a
    ON e.eno = a.eno
  WHERE a.eno IS NULL OR (
    a.pno IS IN (
        SELECT * FROM reserch_pno
      )
  )
)
SELECT
  e.eno,
  e.ename
FROM employee AS e
LEFT JOIN non_project_eno AS np
  ON e.eno = np.eno
WHERE np.eno is NULL;