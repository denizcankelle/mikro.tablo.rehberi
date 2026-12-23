-- Slow-moving stock: items on hand that have not been sold or used for a given period
-- Counted as issues: sales, consumption, production and subcontracting (0, 1, 2, 5, 7, 8, 12). Transfers, counts, scrap and vendor returns are not.
-- The meaning of codes 8 (subcontracting) and 12 (import and export) could not be verified in open sources.
-- If there has been no issue, the first receipt date is used, so newly received items are not listed.
DECLARE @TRX_DATE date = CAST(GETDATE() AS date), @DAYS int = 180;

WITH SUMMARY AS (
    SELECT sth_stok_kod AS ITEM,
           SUM(CASE WHEN sth_cins = 9 THEN 0 WHEN sth_tip = 0 THEN sth_miktar
                    WHEN sth_tip = 1 THEN -sth_miktar ELSE 0 END) AS QUANTITY,
           MAX(CASE WHEN sth_tip = 1 AND sth_normal_iade = 0 AND sth_cins IN (0, 1, 2, 5, 7, 8, 12)
                    THEN sth_tarih END) AS LAST_ISSUE,
           MIN(CASE WHEN sth_tip = 0 THEN sth_tarih END) AS FIRST_RECEIPT
    FROM dbo.STOK_HAREKETLERI
    WHERE sth_iptal = 0 AND sth_tarih <= @TRX_DATE
    GROUP BY sth_stok_kod
)
SELECT o.ITEM AS ITEM_CODE, s.sto_isim AS ITEM_NAME, o.QUANTITY, s.sto_birim1_ad AS UNIT,
       o.LAST_ISSUE, o.FIRST_RECEIPT,
       DATEDIFF(day, COALESCE(o.LAST_ISSUE, o.FIRST_RECEIPT), @TRX_DATE) AS DAYS_IDLE
FROM SUMMARY o
JOIN dbo.STOKLAR s ON s.sto_kod = o.ITEM
WHERE o.QUANTITY > 0.0001
  AND DATEDIFF(day, COALESCE(o.LAST_ISSUE, o.FIRST_RECEIPT), @TRX_DATE) > @DAYS
ORDER BY DAYS_IDLE DESC, o.ITEM;
