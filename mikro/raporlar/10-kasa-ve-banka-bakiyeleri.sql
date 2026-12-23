-- Kasa ve banka bakiyeleri (TL karşılığı, hareket günündeki kurla)
-- Kasa veya banka hareketin ana hesabıysa yönü cha_tip ile aynıdır, karşı hesapsa terstir.
-- Örneğin nakit tahsilatta cari alacaklanır (cha_tip = 1), kasa borçlanır. Çek ve senet kasaları da listelenir.
DECLARE @TARIH date = CAST(GETDATE() AS date);

WITH HAREKET AS (
    SELECT cha_cari_cins AS CINS, cha_kod AS KOD,
           CASE WHEN cha_tip = 0 THEN 1 ELSE -1 END * cha_meblag * cha_d_kur AS TUTAR
    FROM dbo.CARI_HESAP_HAREKETLERI
    WHERE cha_iptal = 0 AND cha_cari_cins IN (2, 4) AND cha_tarihi <= @TARIH
    UNION ALL
    SELECT cha_kasa_hizmet, cha_kasa_hizkod,
           CASE WHEN cha_tip = 1 THEN 1 ELSE -1 END * cha_meblag * cha_d_kur
    FROM dbo.CARI_HESAP_HAREKETLERI
    WHERE cha_iptal = 0 AND cha_kasa_hizmet IN (2, 4) AND cha_kasa_hizkod <> '' AND cha_tarihi <= @TARIH
)
SELECT CASE h.CINS WHEN 2 THEN 'Banka' ELSE 'Kasa' END AS TUR, h.KOD,
       COALESCE(b.ban_ismi, k.kas_isim) AS AD,
       SUM(CASE WHEN h.TUTAR > 0 THEN h.TUTAR ELSE 0 END) AS GIREN,
       SUM(CASE WHEN h.TUTAR < 0 THEN -h.TUTAR ELSE 0 END) AS CIKAN,
       SUM(h.TUTAR) AS BAKIYE
FROM HAREKET h
LEFT JOIN dbo.BANKALAR b ON h.CINS = 2 AND b.ban_kod = h.KOD
LEFT JOIN dbo.KASALAR k ON h.CINS = 4 AND k.kas_kod = h.KOD
GROUP BY h.CINS, h.KOD, COALESCE(b.ban_ismi, k.kas_isim)
ORDER BY TUR, h.KOD;
