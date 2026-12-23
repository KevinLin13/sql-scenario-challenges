/*
F02｜ChatGPT 自編弱點補強題
PostgreSQL 18 / sql_scenario_challenges / public

統計所有部門負責的預算大於或等於 120000 的專案數及總投入工時。

可用資料表及欄位
department
  dept_id  部門編號  TEXT PK
  dname    部門名稱  TEXT
project
  pno      專案編號  TEXT PK
  dept_id  負責部門  TEXT FK
  budget   專案預算  NUMERIC(12,2)
assignment
  eno      員工編號  TEXT FK
  pno      專案編號  TEXT FK
  hours    投入工時  INTEGER
  複合主鍵為 (eno, pno)。

主鍵欄位不可為 NULL，其餘欄位允許 NULL。

輸出欄位依序為 dept_id、dname、project_count、total_hours。
排序依 total_hours 遞減，dept_id 遞增。
所有部門每部門一列，目前種子資料預期輸出 4 列。
無符合專案時兩項指標為 0。無員工參與的合格專案仍須計數。
未知預算排除，未知工時視為 0。工時依專案負責部門歸屬。
*/

-- 作答區
-- 1. 資料粒度是各部們
-- 2. 先計算總投入時間以及總預算後，篩選出>=120000的高預算專案。

WITH cal_budget AS(
  SELECT
    d.dept_id,
    d.dname,
    COUNT(p.pno) AS project_count,
    COALESCE(SUM(p.budget), 0) AS total_budget
  FROM department AS d
  LEFT JOIN project AS p
    ON d.dept_id = p.dept_id
  GROUP BY d.dept_id
),
cal_hours AS(
  SELECT
      d.dept_id,
      d.dname,
      COALESCE(SUM(a.hours), 0) AS total_hours
  FROM department AS d
  LEFT JOIN project AS p
    ON d.dept_id = p.dept_id
  LEFT JOIN assignment as a
  ON p.pno = a.pno
  GROUP BY d.dept_id
)
SELECT
  b.dept_id,
  b.dname,
  b.project_count,
  h.total_hours
FROM cal_budget as b
LEFT JOIN cal_hours as h
  ON b.dept_id = h.dept_id
WHERE b.total_budget >= 120000
ORDER BY h.total_hours DESC, b.dept_id ASC;

-- 驗證區

