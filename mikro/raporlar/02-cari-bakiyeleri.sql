-- Cari bakiyeleri: borç, alacak ve bakiye (TL karşılığı, hareket günündeki kurla)
-- Bakiye artıysa cari bize borçludur, eksiyse biz cariye borçluyuz.
DECLARE @TARIH date = CAST(GETDATE() AS date);

WITH HAREKET AS (
    -- Hareketin doğrudan cariye yazılan tarafı
    SELECT cha_kod AS CARI, cha_tarihi AS TARIH, cha_vade AS VADE, cha_tip AS TIP,
           cha_meblag * cha_d_kur AS TUTAR
    FROM dbo.CARI_HESAP_HAREKETLERI
    WHERE cha_iptal = 0 AND cha_cari_cins = 0 AND cha_tpoz = 0 AND cha_tarihi <= @TARIH
    UNION ALL
    -- Carinin karşı hesap olduğu hareketler (yönü terstir)
    SELECT cha_kasa_hizkod, cha_tarihi, cha_vade, 1 - cha_tip,
           cha_meblag * cha_d_kur
    FROM dbo.CARI_HESAP_HAREKETLERI
    WHERE cha_iptal = 0 AND cha_kasa_hizmet = 0 AND cha_kasa_hizkod <> '' AND cha_tarihi <= @TARIH
)
SELECT h.CARI AS CARI_KODU, c.cari_unvan1 AS UNVAN, c.cari_temsilci_kodu AS TEMSILCI,
       SUM(CASE WHEN h.TIP = 0 THEN h.TUTAR ELSE 0 END) AS BORC,
       SUM(CASE WHEN h.TIP = 1 THEN h.TUTAR ELSE 0 END) AS ALACAK,
       SUM(CASE WHEN h.TIP = 0 THEN h.TUTAR ELSE -h.TUTAR END) AS BAKIYE,
       MAX(h.TARIH) AS SON_HAREKET
FROM HAREKET h
JOIN dbo.CARI_HESAPLAR c ON c.cari_kod = h.CARI
GROUP BY h.CARI, c.cari_unvan1, c.cari_temsilci_kodu
HAVING ABS(SUM(CASE WHEN h.TIP = 0 THEN h.TUTAR ELSE -h.TUTAR END)) >= 0.01
ORDER BY BAKIYE DESC, h.CARI;
