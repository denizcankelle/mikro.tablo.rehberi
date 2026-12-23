-- Purchasing performance: on-time delivery and fill rate by vendor
-- Uses order lines whose due date is in the selected range. A line is on time if the full quantity arrived on or before the due date.
-- Purchase orders (sip_tip 1). Receipts are the incoming movements linked to the order. For v16 and later; in v15 the link is sth_sip_recid_recno to sip_RECno.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS PERIOD_START, CAST(GETDATE() AS date) AS PERIOD_END
), ORDER_LINE AS (
    SELECT s.sip_musteri_kod AS VENDOR, s.sip_Guid AS ID, s.sip_teslim_tarih AS DUE, s.sip_miktar AS QTY
    FROM dbo.SIPARISLER s
    JOIN P ON s.sip_teslim_tarih BETWEEN P.PERIOD_START AND P.PERIOD_END
    WHERE s.sip_tip = 1 AND s.sip_cins = 0 AND s.sip_iptal = 0
), RECEIPTS AS (
    SELECT h.sth_sip_uid AS ID, h.sth_tarih AS DOC_DATE, h.sth_miktar AS QTY
    FROM dbo.STOK_HAREKETLERI h
    WHERE h.sth_iptal = 0 AND h.sth_tip = 0 AND h.sth_normal_iade = 0
), SUMMARY AS (
    SELECT s.VENDOR, s.ID, s.DUE, s.QTY,
           COALESCE(SUM(t.QTY), 0) AS RECEIVED_QTY,
           COALESCE(SUM(CASE WHEN t.DOC_DATE <= s.DUE THEN t.QTY END), 0) AS ON_TIME,
           MAX(t.DOC_DATE) AS LAST_RECEIPT
    FROM ORDER_LINE s
    LEFT JOIN RECEIPTS t ON t.ID = s.ID
    GROUP BY s.VENDOR, s.ID, s.DUE, s.QTY
)
SELECT o.VENDOR AS VENDOR_CODE, c.cari_unvan1 AS VENDOR_NAME,
       COUNT(*) AS ORDER_LINES,
       ROUND(100.0 * SUM(CASE WHEN o.ON_TIME >= o.QTY THEN 1 ELSE 0 END) / COUNT(*), 1) AS ON_TIME_PCT,
       SUM(CASE WHEN o.ON_TIME < o.QTY THEN 1 ELSE 0 END) AS LATE_LINES,
       ROUND(AVG(CASE WHEN o.ON_TIME < o.QTY AND o.LAST_RECEIPT > o.DUE THEN 1.0 * DATEDIFF(day, o.DUE, o.LAST_RECEIPT) END), 1) AS AVG_DELAY_DAYS,
       SUM(o.QTY) AS ORDERED, SUM(o.RECEIVED_QTY) AS RECEIVED,
       ROUND(100.0 * SUM(o.RECEIVED_QTY) / NULLIF(SUM(o.QTY), 0), 1) AS FILL_RATE_PCT
FROM SUMMARY o
JOIN dbo.CARI_HESAPLAR c ON c.cari_kod = o.VENDOR
GROUP BY o.VENDOR, c.cari_unvan1
ORDER BY ON_TIME_PCT, VENDOR_CODE;
