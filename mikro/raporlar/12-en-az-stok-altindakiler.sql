-- En az stok düzeyinin altına düşen ürünler ve yoldaki satınalma siparişleri
-- Ölçü stok kartındaki sto_min_stok alanıdır; depo bazında ayar STOK_DEPO_DETAYLARI tablosundadır.
WITH STOK AS (
    SELECT sth_stok_kod AS KOD,
           SUM(CASE WHEN sth_tip = 0 THEN sth_miktar WHEN sth_tip = 1 THEN -sth_miktar ELSE 0 END) AS MIKTAR
    FROM dbo.STOK_HAREKETLERI
    WHERE sth_iptal = 0 AND sth_cins <> 9
    GROUP BY sth_stok_kod
), YOLDA AS (
    SELECT sip_stok_kod AS KOD, SUM(sip_miktar - sip_teslim_miktar) AS MIKTAR
    FROM dbo.SIPARISLER
    WHERE sip_iptal = 0 AND sip_tip = 1 AND sip_cins = 0 AND sip_kapat_fl = 0
      AND sip_miktar > sip_teslim_miktar
    GROUP BY sip_stok_kod
)
SELECT s.sto_kod AS STOK_KODU, s.sto_isim AS STOK_ADI, s.sto_min_stok AS EN_AZ,
       COALESCE(k.MIKTAR, 0) AS ELDEKI, COALESCE(y.MIKTAR, 0) AS YOLDA,
       s.sto_min_stok - COALESCE(k.MIKTAR, 0) AS EKSIK
FROM dbo.STOKLAR s
LEFT JOIN STOK k ON k.KOD = s.sto_kod
LEFT JOIN YOLDA y ON y.KOD = s.sto_kod
WHERE s.sto_iptal = 0
  AND s.sto_pasif_fl = 0
  AND s.sto_min_stok > 0
  AND COALESCE(k.MIKTAR, 0) < s.sto_min_stok
ORDER BY EKSIK DESC, s.sto_kod;
