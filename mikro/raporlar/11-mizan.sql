-- Mizan: hesap bazında borç, alacak ve bakiye (ana döviz)
-- fis_meblag0 artıysa borç, eksiyse alacaktır. Kapanış fişleri (fis_tur = 4) alınmaz; alınırsa bakiyeler sıfırlanır.
-- Üst hesapların toplamı için @SEVIYE'ye 3 yazın: 120.01.001 yerine 120 toplanır.
DECLARE @BAS date = '20260101', @BIT date = '20261231', @SEVIYE int = 40;

SELECT LEFT(f.fis_hesap_kod, @SEVIYE) AS HESAP, MAX(p.muh_hesap_isim1) AS HESAP_ADI,
       SUM(CASE WHEN f.fis_meblag0 > 0 THEN f.fis_meblag0 ELSE 0 END) AS BORC,
       SUM(CASE WHEN f.fis_meblag0 < 0 THEN -f.fis_meblag0 ELSE 0 END) AS ALACAK,
       CASE WHEN SUM(f.fis_meblag0) > 0 THEN SUM(f.fis_meblag0) ELSE 0 END AS BORC_BAKIYE,
       CASE WHEN SUM(f.fis_meblag0) < 0 THEN -SUM(f.fis_meblag0) ELSE 0 END AS ALACAK_BAKIYE
FROM dbo.MUHASEBE_FISLERI f
LEFT JOIN dbo.MUHASEBE_HESAP_PLANI p ON p.muh_hesap_kod = LEFT(f.fis_hesap_kod, @SEVIYE)
WHERE f.fis_iptal = 0
  AND f.fis_tur <> 4
  AND f.fis_tarih >= @BAS AND f.fis_tarih < DATEADD(day, 1, @BIT)
GROUP BY LEFT(f.fis_hesap_kod, @SEVIYE)
ORDER BY HESAP;
