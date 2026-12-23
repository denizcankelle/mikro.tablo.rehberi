-- VAT check: stock lines that match no known VAT rate
-- Mikro stores a sequence number instead of the rate on the line. The rate is therefore calculated as VAT divided by the base and compared with the RATES list.
-- On small amounts rounding shifts the rate; TOLERANCE is in percentage points.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS PERIOD_START, CAST('2026-12-31' AS date) AS PERIOD_END, 0.1 AS TOLERANCE
), RATES AS (
    SELECT 0 AS RATE UNION ALL SELECT 1 UNION ALL SELECT 10 UNION ALL SELECT 20
), LINES AS (
    SELECT h.sth_tarih, h.sth_belge_no, h.sth_cari_kodu, h.sth_stok_kod, h.sth_vergi,
           (h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3 - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) AS TAX_BASE_AMT
    FROM dbo.STOK_HAREKETLERI h
    JOIN P ON h.sth_tarih BETWEEN P.PERIOD_START AND P.PERIOD_END
    WHERE h.sth_iptal = 0 AND h.sth_cins IN (0, 1, 2) AND h.sth_evraktip IN (1, 3, 4, 13)
)
SELECT s.sth_belge_no AS DOCUMENT_NO, s.sth_tarih AS DOCUMENT_DATE, s.sth_cari_kodu AS PARTNER_CODE,
       s.sth_stok_kod AS ITEM_CODE, s.TAX_BASE_AMT AS TAX_BASE, s.sth_vergi AS RECORDED_VAT,
       ROUND(100.0 * s.sth_vergi / s.TAX_BASE_AMT, 2) AS CALCULATED_RATE
FROM LINES s
CROSS JOIN P
WHERE s.TAX_BASE_AMT <> 0
  AND NOT EXISTS (SELECT 1 FROM RATES o WHERE ABS(100.0 * s.sth_vergi / s.TAX_BASE_AMT - o.RATE) <= P.TOLERANCE)
ORDER BY DOCUMENT_DATE, DOCUMENT_NO, ITEM_CODE;
