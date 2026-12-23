-- Hareketsiz stok: stokta olup belirli süredir satılmayan ya da kullanılmayan ürünler
-- Çıkış sayılanlar: satış, sarf, üretim ve fason (0, 1, 2, 5, 7, 8, 12). Transfer, sayım, fire ve satıcıya iade sayılmaz.
-- 8 (fason) ve 12 (ithalat ve ihracat) kodlarının anlamı açık kaynaklarda doğrulanamadı.
-- Hiç çıkışı yoksa ilk giriş tarihine bakılır; yeni gelen ürün listeye girmez.
DECLARE @TARIH date = CAST(GETDATE() AS date), @GUN int = 180;

WITH OZET AS (
    SELECT sth_stok_kod AS STOK,
           SUM(CASE WHEN sth_cins = 9 THEN 0 WHEN sth_tip = 0 THEN sth_miktar
                    WHEN sth_tip = 1 THEN -sth_miktar ELSE 0 END) AS MIKTAR,
           MAX(CASE WHEN sth_tip = 1 AND sth_normal_iade = 0 AND sth_cins IN (0, 1, 2, 5, 7, 8, 12)
                    THEN sth_tarih END) AS SON_CIKIS,
           MIN(CASE WHEN sth_tip = 0 THEN sth_tarih END) AS ILK_GIRIS
    FROM dbo.STOK_HAREKETLERI
    WHERE sth_iptal = 0 AND sth_tarih <= @TARIH
    GROUP BY sth_stok_kod
)
SELECT o.STOK AS STOK_KODU, s.sto_isim AS STOK_ADI, o.MIKTAR, s.sto_birim1_ad AS BIRIM,
       o.SON_CIKIS, o.ILK_GIRIS,
       DATEDIFF(day, COALESCE(o.SON_CIKIS, o.ILK_GIRIS), @TARIH) AS HAREKETSIZ_GUN
FROM OZET o
JOIN dbo.STOKLAR s ON s.sto_kod = o.STOK
WHERE o.MIKTAR > 0.0001
  AND DATEDIFF(day, COALESCE(o.SON_CIKIS, o.ILK_GIRIS), @TARIH) > @GUN
ORDER BY HAREKETSIZ_GUN DESC, o.STOK;
