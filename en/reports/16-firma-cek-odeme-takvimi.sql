-- Payment schedule of our own checks and promissory notes: amount payable by month
-- sck_tip: 2 company check, 3 company promissory note. Paid ones (sck_sonpoz = 10) are excluded; overdue amounts are in a separate column.
DECLARE @TRX_DATE date = CAST(GETDATE() AS date);

SELECT YEAR(e.sck_vade) AS YEAR_NO, MONTH(e.sck_vade) AS MONTH_NO, e.sck_doviz AS CURRENCY,
       COUNT(*) AS ITEM_COUNT,
       SUM(CASE WHEN e.sck_tip = 2 THEN e.sck_tutar - e.sck_odenen ELSE 0 END) AS CHECKS,
       SUM(CASE WHEN e.sck_tip = 3 THEN e.sck_tutar - e.sck_odenen ELSE 0 END) AS NOTES,
       SUM(e.sck_tutar - e.sck_odenen) AS TOTAL,
       SUM(CASE WHEN e.sck_vade < @TRX_DATE THEN e.sck_tutar - e.sck_odenen ELSE 0 END) AS PAST_DUE
FROM dbo.ODEME_EMIRLERI e
WHERE e.sck_iptal = 0
  AND e.sck_tip IN (2, 3)
  AND e.sck_sonpoz <> 10
  AND e.sck_tutar > e.sck_odenen
GROUP BY YEAR(e.sck_vade), MONTH(e.sck_vade), e.sck_doviz
ORDER BY YEAR_NO, MONTH_NO, CURRENCY;
