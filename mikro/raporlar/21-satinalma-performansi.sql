-- Satınalma performansı: satıcı bazında zamanında teslim ve karşılama oranı
-- Teslim tarihi seçilen aralıkta olan sipariş satırları alınır. Miktarın tamamı tarihinde veya önce geldiyse satır zamanında sayılır.
-- Verilen siparişler (sip_tip 1). Teslim, siparişe bağlı giriş hareketleridir. v16 ve sonrası içindir; v15'te bağ sth_sip_recid_recno ile sip_RECno arasındadır.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST(GETDATE() AS date) AS BIT
), SIPARIS AS (
    SELECT s.sip_musteri_kod AS SATICI, s.sip_Guid AS ID, s.sip_teslim_tarih AS VADE, s.sip_miktar AS MIKTAR
    FROM dbo.SIPARISLER s
    JOIN P ON s.sip_teslim_tarih BETWEEN P.BAS AND P.BIT
    WHERE s.sip_tip = 1 AND s.sip_cins = 0 AND s.sip_iptal = 0
), GIRIS AS (
    SELECT h.sth_sip_uid AS ID, h.sth_tarih AS TARIH, h.sth_miktar AS MIKTAR
    FROM dbo.STOK_HAREKETLERI h
    WHERE h.sth_iptal = 0 AND h.sth_tip = 0 AND h.sth_normal_iade = 0
), OZET AS (
    SELECT s.SATICI, s.ID, s.VADE, s.MIKTAR,
           COALESCE(SUM(t.MIKTAR), 0) AS TESLIM,
           COALESCE(SUM(CASE WHEN t.TARIH <= s.VADE THEN t.MIKTAR END), 0) AS ZAMANINDA,
           MAX(t.TARIH) AS SON
    FROM SIPARIS s
    LEFT JOIN GIRIS t ON t.ID = s.ID
    GROUP BY s.SATICI, s.ID, s.VADE, s.MIKTAR
)
SELECT o.SATICI AS SATICI_KODU, c.cari_unvan1 AS SATICI_ADI,
       COUNT(*) AS SIPARIS_SATIRI,
       ROUND(100.0 * SUM(CASE WHEN o.ZAMANINDA >= o.MIKTAR THEN 1 ELSE 0 END) / COUNT(*), 1) AS ZAMANINDA_YUZDE,
       SUM(CASE WHEN o.ZAMANINDA < o.MIKTAR THEN 1 ELSE 0 END) AS GECIKEN_SATIR,
       ROUND(AVG(CASE WHEN o.ZAMANINDA < o.MIKTAR AND o.SON > o.VADE THEN 1.0 * DATEDIFF(day, o.VADE, o.SON) END), 1) AS ORT_GECIKME_GUN,
       SUM(o.MIKTAR) AS SIPARIS_MIKTARI, SUM(o.TESLIM) AS TESLIM_MIKTARI,
       ROUND(100.0 * SUM(o.TESLIM) / NULLIF(SUM(o.MIKTAR), 0), 1) AS KARSILAMA_YUZDE
FROM OZET o
JOIN dbo.CARI_HESAPLAR c ON c.cari_kod = o.SATICI
GROUP BY o.SATICI, c.cari_unvan1
ORDER BY ZAMANINDA_YUZDE, SATICI_KODU;
