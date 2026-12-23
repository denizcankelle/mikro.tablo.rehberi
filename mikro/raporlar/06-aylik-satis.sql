-- Aylık satış: brüt satış, iade ve net satış
-- Satış: çıkış irsaliyesi (1) ve çıkış faturası (4). Müşteri iadesi: mal geri girdiği için sth_tip = 0,
-- sth_normal_iade = 1 ve giriş belgesidir (3, 13). Satıcıya yapılan iade (sth_tip = 1, iade = 1) satış sayılmaz.
-- Tutarlar iskonto düşülmüş, KDV hariç TL karşılığıdır. Faturalanmamış irsaliyeler dahildir;
-- yalnızca faturalananlar için koşula sth_fat_uid <> '00000000-0000-0000-0000-000000000000' ekleyin.
DECLARE @BAS date = '20260101', @BIT date = '20261231';

WITH SATIS AS (
    SELECT h.sth_tarih AS TARIH, h.sth_stok_kod AS STOK, h.sth_normal_iade AS IADE, h.sth_miktar AS MIKTAR,
           (h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3 - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) * h.sth_har_doviz_kuru AS NET
    FROM dbo.STOK_HAREKETLERI h
    WHERE h.sth_iptal = 0
      AND h.sth_cins IN (0, 1, 2, 12)
      AND ((h.sth_tip = 1 AND h.sth_normal_iade = 0 AND h.sth_evraktip IN (1, 4))
       OR (h.sth_tip = 0 AND h.sth_normal_iade = 1 AND h.sth_evraktip IN (3, 13)))
      AND h.sth_tarih >= @BAS AND h.sth_tarih < DATEADD(day, 1, @BIT)
)
SELECT YEAR(TARIH) AS YIL, MONTH(TARIH) AS AY,
       SUM(CASE WHEN IADE = 0 THEN NET ELSE 0 END) AS SATIS,
       SUM(CASE WHEN IADE = 1 THEN NET ELSE 0 END) AS IADE_TUTARI,
       SUM(CASE WHEN IADE = 0 THEN NET ELSE -NET END) AS NET_SATIS
FROM SATIS
GROUP BY YEAR(TARIH), MONTH(TARIH)
ORDER BY YIL, AY;
