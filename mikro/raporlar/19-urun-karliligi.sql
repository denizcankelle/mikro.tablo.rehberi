-- Ürün kârlılığı: net satış, maliyet, kâr ve kâr yüzdesi
-- Maliyet, dönem sonuna kadarki alışların ağırlıklı ortalama net fiyatıdır; programın maliyet raporunun yerini tutmaz.
-- Satışlardan müşteri iadeleri düşülür. Tutarlar iskontolu, KDV hariç TL karşılığıdır.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT
), ALIS AS (
    SELECT h.sth_stok_kod AS STOK, SUM((h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3 - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) * h.sth_har_doviz_kuru) / NULLIF(SUM(h.sth_miktar), 0) AS BIRIM_MALIYET
    FROM dbo.STOK_HAREKETLERI h
    JOIN P ON h.sth_tarih < DATEADD(day, 1, P.BIT)
    WHERE h.sth_iptal = 0 AND h.sth_tip = 0 AND h.sth_normal_iade = 0 AND h.sth_cins IN (0, 1, 2, 12) AND h.sth_evraktip IN (3, 13)
    GROUP BY h.sth_stok_kod
), SATIS AS (
    SELECT h.sth_stok_kod AS STOK,
           SUM(CASE WHEN h.sth_tip = 1 THEN 1 ELSE -1 END * h.sth_miktar) AS MIKTAR,
           SUM(CASE WHEN h.sth_tip = 1 THEN 1 ELSE -1 END * (h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3 - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) * h.sth_har_doviz_kuru) AS TUTAR
    FROM dbo.STOK_HAREKETLERI h
    JOIN P ON h.sth_tarih >= P.BAS AND h.sth_tarih < DATEADD(day, 1, P.BIT)
    WHERE h.sth_iptal = 0 AND h.sth_cins IN (0, 1, 2, 12)
      AND ((h.sth_tip = 1 AND h.sth_normal_iade = 0 AND h.sth_evraktip IN (1, 4))
        OR (h.sth_tip = 0 AND h.sth_normal_iade = 1 AND h.sth_evraktip IN (3, 13)))
    GROUP BY h.sth_stok_kod
), KARLILIK AS (
    SELECT s.STOK, s.MIKTAR, s.TUTAR AS SATIS, s.MIKTAR * a.BIRIM_MALIYET AS MALIYET
    FROM SATIS s
    LEFT JOIN ALIS a ON a.STOK = s.STOK
)
SELECT k.STOK AS STOK_KODU, i.sto_isim AS STOK_ADI,
       k.MIKTAR AS NET_MIKTAR, k.SATIS AS NET_SATIS, k.MALIYET AS MALIYET,
       k.SATIS - k.MALIYET AS KAR,
       ROUND(100.0 * (k.SATIS - k.MALIYET) / NULLIF(k.SATIS, 0), 1) AS KAR_YUZDESI
FROM KARLILIK k
JOIN dbo.STOKLAR i ON i.sto_kod = k.STOK
ORDER BY KAR DESC, STOK_KODU;
