-- Satış temsilcisi bazında satış, iade, net satış ve müşteri sayısı
-- Satış: çıkış irsaliyesi (1) ve çıkış faturası (4). Müşteri iadesi: mal geri girdiği için sth_tip = 0,
-- sth_normal_iade = 1 ve giriş belgesidir (3, 13). Satıcıya yapılan iade (sth_tip = 1, iade = 1) satış sayılmaz.
-- Tutarlar iskonto düşülmüş, KDV hariç TL karşılığıdır. Faturalanmamış irsaliyeler dahildir;
-- yalnızca faturalananlar için koşula sth_fat_uid <> '00000000-0000-0000-0000-000000000000' ekleyin.
DECLARE @BAS date = '20260101', @BIT date = '20261231';

WITH SATIS AS (
    SELECT h.sth_tarih AS TARIH, h.sth_plasiyer_kodu AS TEMSILCI, h.sth_cari_kodu AS CARI, h.sth_normal_iade AS IADE, h.sth_miktar AS MIKTAR,
           (h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3 - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) * h.sth_har_doviz_kuru AS NET
    FROM dbo.STOK_HAREKETLERI h
    WHERE h.sth_iptal = 0
      AND h.sth_cins IN (0, 1, 2, 12)
      AND ((h.sth_tip = 1 AND h.sth_normal_iade = 0 AND h.sth_evraktip IN (1, 4))
       OR (h.sth_tip = 0 AND h.sth_normal_iade = 1 AND h.sth_evraktip IN (3, 13)))
      AND h.sth_tarih >= @BAS AND h.sth_tarih < DATEADD(day, 1, @BIT)
)
SELECT x.TEMSILCI AS TEMSILCI_KODU, MAX(p.cari_per_adi) AS ADI, MAX(p.cari_per_soyadi) AS SOYADI,
       SUM(CASE WHEN x.IADE = 0 THEN x.NET ELSE 0 END) AS SATIS,
       SUM(CASE WHEN x.IADE = 1 THEN x.NET ELSE 0 END) AS IADE_TUTARI,
       SUM(CASE WHEN x.IADE = 0 THEN x.NET ELSE -x.NET END) AS NET_SATIS,
       COUNT(DISTINCT CASE WHEN x.IADE = 0 THEN x.CARI END) AS MUSTERI_SAYISI
FROM SATIS x
LEFT JOIN dbo.CARI_PERSONEL_TANIMLARI p ON p.cari_per_kod = x.TEMSILCI
GROUP BY x.TEMSILCI
ORDER BY NET_SATIS DESC, x.TEMSILCI;
