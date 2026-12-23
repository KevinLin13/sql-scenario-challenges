/*
D03｜員工參與的專案數
資料庫：sql_scenario_challenges（PostgreSQL）

需求：列出所有員工各自參與的專案數，包含沒有參與任何專案的員工。
輸出：eno、ename、project_count（參與的專案數），依 eno 遞增。

可用資料表與欄位
public.employee（員工名冊）
  eno    text     員工編號，主鍵，不可為 NULL
  ename  text     員工姓名，可為 NULL，不保證唯一

public.assignment（專案參與紀錄）
  eno    text     員工編號，外鍵參照 employee.eno，不可為 NULL
  pno    text     專案編號，外鍵參照 project.pno，不可為 NULL
  hours  integer  投入時數，可為 NULL
  主鍵為 (eno, pno)，同一名員工在同一專案只會出現一次。

核對：現有員工都有參與紀錄。假設名冊新增一位員工，尚未參與任何專案，
請說明你的查詢會為這位員工回傳什麼數字，以及原因。不必修改資料庫。
*/

-- 結果每一列代表什麼？一位員工。

-- 獨立作答區
SELECT
  e.eno,
  e.ename,
  COUNT(a.eno) AS project_count
FROM employee AS e
LEFT JOIN assignment as a
ON e.eno = a.eno
GROUP BY e.eno
ORDER BY e.eno ASC;

-- 核對
-- 我的查詢中的count會為這位員工回傳為0，因為其不會納入assignment的table中，與employee合併後會得出null值，而count()計算null值會得出0。
