-- Kendi çek ve senetlerimizin ödeme takvimi: ay bazında ödenecek tutar
-- sck_tip: 2 firma çeki, 3 firma senedi. Ödenmiş olanlar (sck_sonpoz = 10) alınmaz; geciken varsa ayrı sütunda görünür.
DECLARE @TARIH date = CAST(GETDATE() AS date);

SELECT YEAR(e.sck_vade) AS YIL, MONTH(e.sck_vade) AS AY, e.sck_doviz AS DOVIZ,
       COUNT(*) AS ADET,
       SUM(CASE WHEN e.sck_tip = 2 THEN e.sck_tutar - e.sck_odenen ELSE 0 END) AS CEK,
       SUM(CASE WHEN e.sck_tip = 3 THEN e.sck_tutar - e.sck_odenen ELSE 0 END) AS SENET,
       SUM(e.sck_tutar - e.sck_odenen) AS TOPLAM,
       SUM(CASE WHEN e.sck_vade < @TARIH THEN e.sck_tutar - e.sck_odenen ELSE 0 END) AS VADESI_GECEN
FROM dbo.ODEME_EMIRLERI e
WHERE e.sck_iptal = 0
  AND e.sck_tip IN (2, 3)
  AND e.sck_sonpoz <> 10
  AND e.sck_tutar > e.sck_odenen
GROUP BY YEAR(e.sck_vade), MONTH(e.sck_vade), e.sck_doviz
ORDER BY YIL, AY, DOVIZ;
