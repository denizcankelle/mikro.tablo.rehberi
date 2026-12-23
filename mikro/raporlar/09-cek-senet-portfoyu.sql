-- Müşteri çek ve senetleri: henüz kapanmamış kıymetler, bulundukları yer ve vadeye kalan gün
-- sck_sonpoz: 0 portföyde, 2 tahsilde, 3 teminatta, 6 ödenmedi portföyde, 8 icrada, 9 kısmen ödendi.
-- 6, 8 ve 9 kodlarının anlamı açık kaynaklarda doğrulanamadı; programdaki karşılığını denetleyin.
DECLARE @TARIH date = CAST(GETDATE() AS date);

SELECT CASE e.sck_tip WHEN 0 THEN 'Müşteri çeki' ELSE 'Müşteri senedi' END AS TUR,
       e.sck_refno AS REFERANS, e.sck_no AS BELGE_NO,
       e.sck_sahip_cari_kodu AS CARI_KODU, c.cari_unvan1 AS UNVAN, e.sck_borclu AS BORCLU,
       e.sck_banka_adres1 AS BANKA, e.sck_vade AS VADE,
       DATEDIFF(day, @TARIH, e.sck_vade) AS KALAN_GUN,
       e.sck_tutar - e.sck_odenen AS KALAN_TUTAR, e.sck_doviz AS DOVIZ,
       CASE e.sck_sonpoz WHEN 0 THEN 'Portföyde' WHEN 2 THEN 'Tahsilde' WHEN 3 THEN 'Teminatta'
            WHEN 6 THEN 'Ödenmedi, portföyde' WHEN 8 THEN 'İcrada' ELSE 'Kısmen ödendi' END AS POZISYON,
       e.sck_nerede_cari_kodu AS BULUNDUGU_YER
FROM dbo.ODEME_EMIRLERI e
LEFT JOIN dbo.CARI_HESAPLAR c ON c.cari_kod = e.sck_sahip_cari_kodu AND e.sck_sahip_cari_cins = 0
WHERE e.sck_iptal = 0
  AND e.sck_tip IN (0, 1)
  AND e.sck_sonpoz IN (0, 2, 3, 6, 8, 9)
ORDER BY e.sck_vade, e.sck_refno;
