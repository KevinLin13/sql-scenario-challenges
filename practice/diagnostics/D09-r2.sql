/*
D09｜每位員工的薪資變動
資料庫：sql_scenario_challenges（PostgreSQL）

使用下方提供的 pay 資料。每列是某位員工一個月的薪資紀錄。
eno     text     員工編號
month   text     薪資月份，格式 YYYY-MM
amount  integer  當月薪資金額
同一位員工每個月最多一筆薪資紀錄。這份資料的金額都有值。

每筆薪資紀錄都要輸出一列，包含 eno、month、amount、amount_change。
amount_change 等於本筆金額減去同一位員工上一筆薪資紀錄的金額。
中間隔了幾個月都照樣比較。員工的第一筆紀錄保留，差額填 NULL。
依 eno、month 遞增排序。

寫完查詢後，用一句話說明 e001 的 2025-03 那筆紀錄：
如果規則改成只能跟前一個日曆月比較，而前一個月沒有紀錄時差額填 NULL，
這一筆的差額會如何改變？只需說明，不必再寫一條 SQL。
*/

WITH pay(eno, month, amount) AS (
  VALUES
    ('e001', '2025-01', 7000),
    ('e001', '2025-03', 7500),
    ('e002', '2025-01', 6000),
    ('e002', '2025-02', 5800)
),

-- 獨立作答區
LagAmount AS(
  SELECT
    *,
    LAG(amount) OVER(PARTITION BY eno ORDER BY month ASC) AS lag_amount
  FROM pay
)
SELECT
  eno,
  month,
  amount,
  (amount - lag_amount) AS amount_change
FROM LagAmount
ORDER BY eno ASC, month ASC;
-- 驗證區（可留白）