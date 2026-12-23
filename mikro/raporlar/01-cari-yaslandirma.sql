-- Cari yaşlandırma: kapanmamış alacağın vadeye göre dağılımı (TL karşılığı)
-- Mikro ödemeyi faturaya bağlamak zorunda değildir. Bu yüzden toplam alacak en eski vadeli borçtan başlanarak düşülür (FIFO).
-- cha_vade: 19000101 ve üstü YYYYMMDD tarihtir, eksi değer gün sayısıdır, kalanında hareket tarihi vade sayılır.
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
), BORC AS (
    SELECT CARI, TUTAR,
           CASE WHEN VADE >= 19000101 THEN CONVERT(date, CAST(VADE AS varchar(8)), 112)
                WHEN VADE < 0 THEN CAST(DATEADD(day, -VADE, TARIH) AS date)
                ELSE CAST(TARIH AS date) END AS VADE_TARIHI
    FROM HAREKET
    WHERE TIP = 0
), SIRALI AS (
    SELECT CARI, VADE_TARIHI, SUM(TUTAR) AS TUTAR,
           SUM(SUM(TUTAR)) OVER (PARTITION BY CARI ORDER BY VADE_TARIHI ROWS UNBOUNDED PRECEDING) AS YURUYEN
    FROM BORC
    GROUP BY CARI, VADE_TARIHI
), ODEME AS (
    SELECT CARI, SUM(TUTAR) AS ODENEN FROM HAREKET WHERE TIP = 1 GROUP BY CARI
), ACIK AS (
    SELECT s.CARI, DATEDIFF(day, s.VADE_TARIHI, @TARIH) AS GECIKME,
           CASE WHEN s.YURUYEN - COALESCE(o.ODENEN, 0) >= s.TUTAR THEN s.TUTAR
                ELSE s.YURUYEN - COALESCE(o.ODENEN, 0) END AS KALAN
    FROM SIRALI s
    LEFT JOIN ODEME o ON o.CARI = s.CARI
    WHERE s.YURUYEN > COALESCE(o.ODENEN, 0)
)
SELECT a.CARI AS CARI_KODU, c.cari_unvan1 AS UNVAN,
       SUM(a.KALAN) AS TOPLAM,
       SUM(CASE WHEN a.GECIKME <= 0 THEN a.KALAN ELSE 0 END) AS VADESI_GELMEMIS,
       SUM(CASE WHEN a.GECIKME BETWEEN 1 AND 30 THEN a.KALAN ELSE 0 END) AS GUN_1_30,
       SUM(CASE WHEN a.GECIKME BETWEEN 31 AND 60 THEN a.KALAN ELSE 0 END) AS GUN_31_60,
       SUM(CASE WHEN a.GECIKME BETWEEN 61 AND 90 THEN a.KALAN ELSE 0 END) AS GUN_61_90,
       SUM(CASE WHEN a.GECIKME > 90 THEN a.KALAN ELSE 0 END) AS GUN_90_USTU
FROM ACIK a
JOIN dbo.CARI_HESAPLAR c ON c.cari_kod = a.CARI
GROUP BY a.CARI, c.cari_unvan1
ORDER BY TOPLAM DESC, a.CARI;
