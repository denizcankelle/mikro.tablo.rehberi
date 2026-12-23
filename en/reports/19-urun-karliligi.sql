-- Item profitability: net sales, cost, profit and margin
-- Cost is the weighted average net price of purchases up to the end of the period; it does not replace the program's cost report.
-- Customer returns are deducted. Amounts are after discounts, excluding VAT, in local currency.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS PERIOD_START, CAST('2026-12-31' AS date) AS PERIOD_END
), PURCHASES AS (
    SELECT h.sth_stok_kod AS ITEM, SUM((h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3 - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) * h.sth_har_doviz_kuru) / NULLIF(SUM(h.sth_miktar), 0) AS UNIT_COST
    FROM dbo.STOK_HAREKETLERI h
    JOIN P ON h.sth_tarih < DATEADD(day, 1, P.PERIOD_END)
    WHERE h.sth_iptal = 0 AND h.sth_tip = 0 AND h.sth_normal_iade = 0 AND h.sth_cins IN (0, 1, 2, 12) AND h.sth_evraktip IN (3, 13)
    GROUP BY h.sth_stok_kod
), SALES AS (
    SELECT h.sth_stok_kod AS ITEM,
           SUM(CASE WHEN h.sth_tip = 1 THEN 1 ELSE -1 END * h.sth_miktar) AS QTY,
           SUM(CASE WHEN h.sth_tip = 1 THEN 1 ELSE -1 END * (h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3 - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) * h.sth_har_doviz_kuru) AS AMOUNT
    FROM dbo.STOK_HAREKETLERI h
    JOIN P ON h.sth_tarih >= P.PERIOD_START AND h.sth_tarih < DATEADD(day, 1, P.PERIOD_END)
    WHERE h.sth_iptal = 0 AND h.sth_cins IN (0, 1, 2, 12)
      AND ((h.sth_tip = 1 AND h.sth_normal_iade = 0 AND h.sth_evraktip IN (1, 4))
        OR (h.sth_tip = 0 AND h.sth_normal_iade = 1 AND h.sth_evraktip IN (3, 13)))
    GROUP BY h.sth_stok_kod
), PROFITABILITY AS (
    SELECT s.ITEM, s.QTY, s.AMOUNT AS SALES, s.QTY * a.UNIT_COST AS COST
    FROM SALES s
    LEFT JOIN PURCHASES a ON a.ITEM = s.ITEM
)
SELECT k.ITEM AS ITEM_CODE, i.sto_isim AS ITEM_NAME,
       k.QTY AS NET_QUANTITY, k.SALES AS NET_SALES, k.COST AS COST,
       k.SALES - k.COST AS PROFIT,
       ROUND(100.0 * (k.SALES - k.COST) / NULLIF(k.SALES, 0), 1) AS MARGIN_PCT
FROM PROFITABILITY k
JOIN dbo.STOKLAR i ON i.sto_kod = k.ITEM
ORDER BY PROFIT DESC, ITEM_CODE;
