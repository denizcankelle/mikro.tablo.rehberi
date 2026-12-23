-- Inventory turnover: issues divided by average stock, and days on hand
-- Average stock = (opening + closing) / 2, in quantity. DAYS is the number of days in the period.
-- Issues: all outgoing movements minus customer returns; returns to vendors are left out. Warehouse transfers (sth_tip 2) do not change stock.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS PERIOD_START, CAST('2026-12-31' AS date) AS PERIOD_END, 365 AS DAYS
), STOCK_SUMMARY AS (
    SELECT h.sth_stok_kod AS ITEM,
           SUM(CASE WHEN h.sth_tarih < P.PERIOD_START THEN CASE WHEN h.sth_tip = 0 THEN h.sth_miktar ELSE -h.sth_miktar END ELSE 0 END) AS OPENING_QTY,
           SUM(CASE WHEN h.sth_tip = 0 THEN h.sth_miktar ELSE -h.sth_miktar END) AS CLOSING_QTY,
           SUM(CASE WHEN h.sth_tarih < P.PERIOD_START THEN 0
                    WHEN h.sth_tip = 1 AND h.sth_normal_iade = 0 THEN h.sth_miktar
                    WHEN h.sth_tip = 0 AND h.sth_normal_iade = 1 AND h.sth_evraktip IN (3, 13) THEN -h.sth_miktar
                    ELSE 0 END) AS ISSUED_QTY
    FROM dbo.STOK_HAREKETLERI h
    CROSS JOIN P
    WHERE h.sth_iptal = 0 AND h.sth_tip IN (0, 1) AND h.sth_tarih < DATEADD(day, 1, P.PERIOD_END)
    GROUP BY h.sth_stok_kod
)
SELECT k.ITEM AS ITEM_CODE, i.sto_isim AS ITEM_NAME,
       k.OPENING_QTY AS OPENING, k.CLOSING_QTY AS CLOSING, k.ISSUED_QTY AS ISSUED,
       ROUND(k.ISSUED_QTY / NULLIF((k.OPENING_QTY + k.CLOSING_QTY) / 2.0, 0), 2) AS TURNOVER,
       ROUND(P.DAYS * (k.OPENING_QTY + k.CLOSING_QTY) / 2.0 / NULLIF(k.ISSUED_QTY, 0), 0) AS DAYS_ON_HAND
FROM STOCK_SUMMARY k
CROSS JOIN P
JOIN dbo.STOKLAR i ON i.sto_kod = k.ITEM
WHERE k.ISSUED_QTY <> 0 OR k.OPENING_QTY <> 0 OR k.CLOSING_QTY <> 0
ORDER BY TURNOVER DESC, ITEM_CODE;
