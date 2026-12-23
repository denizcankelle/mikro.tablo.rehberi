-- Monthly sales: gross sales, returns and net sales
-- Sales: outgoing delivery note (1) and outgoing invoice (4). Customer return: goods come back, so sth_tip = 0,
-- sth_normal_iade = 1 and it is an incoming document (3, 13). A return to a vendor (sth_tip = 1, return = 1) is not a sale.
-- Amounts are in TRY, after discounts and excluding VAT. Delivery notes not yet invoiced are included;
-- for invoiced lines only, add sth_fat_uid <> '00000000-0000-0000-0000-000000000000' to the condition.
DECLARE @START date = '20260101', @END date = '20261231';

WITH SALES AS (
    SELECT h.sth_tarih AS TRX_DATE, h.sth_stok_kod AS ITEM, h.sth_normal_iade AS IS_RETURN, h.sth_miktar AS QUANTITY,
           (h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3 - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) * h.sth_har_doviz_kuru AS NET
    FROM dbo.STOK_HAREKETLERI h
    WHERE h.sth_iptal = 0
      AND h.sth_cins IN (0, 1, 2, 12)
      AND ((h.sth_tip = 1 AND h.sth_normal_iade = 0 AND h.sth_evraktip IN (1, 4))
       OR (h.sth_tip = 0 AND h.sth_normal_iade = 1 AND h.sth_evraktip IN (3, 13)))
      AND h.sth_tarih >= @START AND h.sth_tarih < DATEADD(day, 1, @END)
)
SELECT YEAR(TRX_DATE) AS YEAR_NO, MONTH(TRX_DATE) AS MONTH_NO,
       SUM(CASE WHEN IS_RETURN = 0 THEN NET ELSE 0 END) AS SALES,
       SUM(CASE WHEN IS_RETURN = 1 THEN NET ELSE 0 END) AS RETURNS,
       SUM(CASE WHEN IS_RETURN = 0 THEN NET ELSE -NET END) AS NET_SALES
FROM SALES
GROUP BY YEAR(TRX_DATE), MONTH(TRX_DATE)
ORDER BY YEAR_NO, MONTH_NO;
