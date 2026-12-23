-- Outgoing and incoming delivery notes not yet invoiced (v16 and later)
-- sth_fat_uid is all zeros on a line not linked to an invoice. In v15 use sth_fat_recid_recno = 0 instead.
DECLARE @TRX_DATE date = CAST(GETDATE() AS date);

SELECT CASE h.sth_evraktip WHEN 1 THEN 'Outgoing delivery note' ELSE 'Incoming delivery note' END AS TYPE,
       CASE h.sth_normal_iade WHEN 1 THEN 'Return' ELSE 'Normal' END AS STATUS,
       h.sth_evrakno_seri AS SERIES, h.sth_evrakno_sira AS SEQ, MIN(h.sth_tarih) AS TRX_DATE,
       DATEDIFF(day, MIN(h.sth_tarih), @TRX_DATE) AS DAYS_WAITING,
       h.sth_cari_kodu AS ACCOUNT_CODE, MAX(c.cari_unvan1) AS ACCOUNT_NAME, COUNT(*) AS LINE_COUNT,
       SUM((h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3
            - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) * h.sth_har_doviz_kuru) AS NET_AMOUNT
FROM dbo.STOK_HAREKETLERI h
LEFT JOIN dbo.CARI_HESAPLAR c ON c.cari_kod = h.sth_cari_kodu
WHERE h.sth_iptal = 0
  AND h.sth_evraktip IN (1, 13)
  AND h.sth_cari_cinsi = 0
  AND h.sth_tarih <= @TRX_DATE
  AND h.sth_fat_uid = '00000000-0000-0000-0000-000000000000'
GROUP BY h.sth_evraktip, h.sth_normal_iade, h.sth_evrakno_seri, h.sth_evrakno_sira, h.sth_cari_kodu
ORDER BY DAYS_WAITING DESC, SERIES, SEQ;
