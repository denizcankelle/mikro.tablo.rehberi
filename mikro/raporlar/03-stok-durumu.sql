-- Depo bazında stok durumu
-- Transfer tek satırdır, iki depoyu da etkiler. Değer farkı satırları (sth_cins = 9) miktara katılmaz.
DECLARE @TARIH date = CAST(GETDATE() AS date);

WITH DEPO_HAREKET AS (
    -- Giriş (0) ve transfer (2) satırı giriş deposunu artırır
    SELECT sth_stok_kod AS STOK, sth_giris_depo_no AS DEPO, sth_miktar AS MIKTAR
    FROM dbo.STOK_HAREKETLERI
    WHERE sth_iptal = 0 AND sth_tip IN (0, 2) AND sth_cins <> 9 AND sth_tarih <= @TARIH
    UNION ALL
    -- Çıkış (1) ve transfer (2) satırı çıkış deposunu azaltır
    SELECT sth_stok_kod, sth_cikis_depo_no, -sth_miktar
    FROM dbo.STOK_HAREKETLERI
    WHERE sth_iptal = 0 AND sth_tip IN (1, 2) AND sth_cins <> 9 AND sth_tarih <= @TARIH
)
SELECT h.STOK AS STOK_KODU, s.sto_isim AS STOK_ADI, h.DEPO AS DEPO_NO, d.dep_adi AS DEPO_ADI,
       SUM(h.MIKTAR) AS MIKTAR, s.sto_birim1_ad AS BIRIM
FROM DEPO_HAREKET h
JOIN dbo.STOKLAR s ON s.sto_kod = h.STOK
LEFT JOIN dbo.DEPOLAR d ON d.dep_no = h.DEPO
GROUP BY h.STOK, s.sto_isim, h.DEPO, d.dep_adi, s.sto_birim1_ad
HAVING ABS(SUM(h.MIKTAR)) > 0.0001
ORDER BY h.STOK, h.DEPO;
