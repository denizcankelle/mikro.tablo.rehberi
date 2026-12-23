-- Faturalanmamış çıkış ve giriş irsaliyeleri (v16 ve sonrası)
-- Faturaya bağlanmamış satırda sth_fat_uid sıfırlardan oluşur. v15'te yerine sth_fat_recid_recno = 0 kullanılır.
DECLARE @TARIH date = CAST(GETDATE() AS date);

SELECT CASE h.sth_evraktip WHEN 1 THEN 'Çıkış irsaliyesi' ELSE 'Giriş irsaliyesi' END AS TUR,
       CASE h.sth_normal_iade WHEN 1 THEN 'İade' ELSE 'Normal' END AS DURUM,
       h.sth_evrakno_seri AS SERI, h.sth_evrakno_sira AS SIRA, MIN(h.sth_tarih) AS TARIH,
       DATEDIFF(day, MIN(h.sth_tarih), @TARIH) AS BEKLEYEN_GUN,
       h.sth_cari_kodu AS CARI_KODU, MAX(c.cari_unvan1) AS UNVAN, COUNT(*) AS SATIR_SAYISI,
       SUM((h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3
            - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) * h.sth_har_doviz_kuru) AS NET_TUTAR
FROM dbo.STOK_HAREKETLERI h
LEFT JOIN dbo.CARI_HESAPLAR c ON c.cari_kod = h.sth_cari_kodu
WHERE h.sth_iptal = 0
  AND h.sth_evraktip IN (1, 13)
  AND h.sth_cari_cinsi = 0
  AND h.sth_tarih <= @TARIH
  AND h.sth_fat_uid = '00000000-0000-0000-0000-000000000000'
GROUP BY h.sth_evraktip, h.sth_normal_iade, h.sth_evrakno_seri, h.sth_evrakno_sira, h.sth_cari_kodu
ORDER BY BEKLEYEN_GUN DESC, SERI, SIRA;
