/*
D02｜專案投入時數
資料庫：sql_scenario_challenges（PostgreSQL）
資料表：public.assignment，每列記錄一名員工在一個專案的投入時數。

eno    text     員工編號，不可為 NULL，外鍵參照 employee.eno
pno    text     專案編號，不可為 NULL，外鍵參照 project.pno
hours  integer  投入時數，允許 NULL，目前資料均有值
主鍵為 (eno, pno)，同一名員工在同一專案只會出現一次。

需求：找出總投入時數至少 400 小時的專案。
輸出：pno、total_hours（專案總投入時數）。
排序：總時數遞減，總時數相同時依 pno 遞增。
核對：總時數恰好 400 小時的專案應如何處理？請說明理由。
*/

-- 結果每一列代表什麼？


-- 獨立作答區
SELECT
    pno,
    SUM(hours) AS total_hours
FROM public.assignment
GROUP BY pno
HAVING SUM(hours) >= 400
ORDER BY SUM(hours) DESC, pno ASC;

-- 如何驗證結果？
-- 同第一題阿，我不懂為什麼要問，簡單說就是確認結果是否都有符合條件，符合條件的資料是否都有被納入，是否依照題目的條件呈現。恰好400小時就是有包含呀，因為題目是至少400，這是在考我國文嗎?

-- 結束
