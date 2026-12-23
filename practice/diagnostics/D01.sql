/*
D01｜日期與 NULL
資料庫：sql_scenario_challenges（PostgreSQL）
資料表：public.employee，每列一名員工。

eno        text     員工編號，主鍵，不可為 NULL
ename      text     員工姓名
gender     text     性別
age        integer  年齡，可能未知
dept_id    text     部門編號，外鍵參照 department.dept_id
hire_date  date     到職日期
除主鍵外，以上欄位均可為 NULL。

需求：列出 2020 年 1 月 1 日起到職且年齡未滿 30 歲或年齡未知的員工。
兩種年齡情況都必須符合到職日條件。
輸出：eno、ename、hire_date、age，依到職日、員工編號遞增。
核對：若有一位 2019 年到職且年齡未知的員工，應納入嗎？
*/

-- 結果每一列代表什麼？ 一名員工

-- 獨立作答區
SELECT
    eno,
    ename,
    hire_date,
    age
FROM public.employee
WHERE DATE(hire_date) >= DATE("20200101") AND (age < 30 OR age IS NULL)
ORDER BY hire_date DESC, eno DESC

-- 如何驗證結果？
-- 檢查到職日期是否有包含20200101之前的員工，年齡是否有30歲以上，若出現以上兩種其中之一，程式碼則存在錯誤。


-- 結束
