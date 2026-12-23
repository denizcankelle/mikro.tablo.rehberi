-- Cari ekstre: bir carinin devir bakiyesi, dönem hareketleri ve yürüyen bakiyesi (TL karşılığı)
-- @CARI alanına cari kodunu yazın. Devir, başlangıç tarihinden önceki bütün hareketlerin toplamıdır.
DECLARE @CARI nvarchar(25) = N'120.001', @BAS date = '20260101', @BIT date = '20261231';

WITH HAREKET AS (
    SELECT cha_tarihi AS TARIH, cha_evrak_tip AS EVRAK_TIP, cha_evrakno_seri AS SERI, cha_evrakno_sira AS SIRA,
           cha_satir_no AS SATIR, cha_belge_no AS BELGE_NO, cha_aciklama AS ACIKLAMA,
           CASE WHEN cha_tip = 0 THEN 1 ELSE -1 END * cha_meblag * cha_d_kur AS TUTAR
    FROM dbo.CARI_HESAP_HAREKETLERI
    WHERE cha_iptal = 0 AND cha_cari_cins = 0 AND cha_tpoz = 0 AND cha_kod = @CARI
    UNION ALL
    -- Carinin karşı hesap olduğu hareketler (yönü terstir)
    SELECT cha_tarihi, cha_evrak_tip, cha_evrakno_seri, cha_evrakno_sira, cha_satir_no, cha_belge_no, cha_aciklama,
           CASE WHEN cha_tip = 1 THEN 1 ELSE -1 END * cha_meblag * cha_d_kur
    FROM dbo.CARI_HESAP_HAREKETLERI
    WHERE cha_iptal = 0 AND cha_kasa_hizmet = 0 AND cha_kasa_hizkod = @CARI
), SATIR AS (
    SELECT 0 AS GRUP, CAST(@BAS AS datetime) AS TARIH, NULL AS EVRAK_TIP, '' AS SERI, 0 AS SIRA, 0 AS SATIR,
           '' AS BELGE_NO, 'Devir' AS ACIKLAMA, COALESCE(SUM(TUTAR), 0) AS TUTAR
    FROM HAREKET
    WHERE TARIH < @BAS
    UNION ALL
    SELECT 1, TARIH, EVRAK_TIP, SERI, SIRA, SATIR, BELGE_NO, ACIKLAMA, TUTAR
    FROM HAREKET
    WHERE TARIH >= @BAS AND TARIH < DATEADD(day, 1, @BIT)
)
SELECT TARIH, EVRAK_TIP, SERI, SIRA, BELGE_NO, ACIKLAMA,
       CASE WHEN TUTAR > 0 THEN TUTAR ELSE 0 END AS BORC,
       CASE WHEN TUTAR < 0 THEN -TUTAR ELSE 0 END AS ALACAK,
       SUM(TUTAR) OVER (ORDER BY GRUP, TARIH, EVRAK_TIP, SERI, SIRA, SATIR ROWS UNBOUNDED PRECEDING) AS BAKIYE
FROM SATIR
ORDER BY GRUP, TARIH, EVRAK_TIP, SERI, SIRA, SATIR;
