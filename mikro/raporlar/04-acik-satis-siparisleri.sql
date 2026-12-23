-- Açık satış siparişleri: teslim edilmemiş miktar, gecikme ve kalan tutar
-- sip_tip = 0: talep, yani müşteriden alınan sipariş
-- sip_tutar iskontosuz satır tutarıdır; kalan tutar iskontolar düşülerek miktar oranında hesaplanır, KDV hariçtir.
DECLARE @TARIH date = CAST(GETDATE() AS date);

SELECT p.sip_evrakno_seri AS SERI, p.sip_evrakno_sira AS SIRA, p.sip_satirno AS SATIR,
       p.sip_tarih AS SIPARIS_TARIHI, p.sip_teslim_tarih AS TESLIM_TARIHI,
       CASE WHEN CAST(p.sip_teslim_tarih AS date) < @TARIH
            THEN DATEDIFF(day, p.sip_teslim_tarih, @TARIH) ELSE 0 END AS GECIKME_GUN,
       p.sip_musteri_kod AS MUSTERI_KODU, c.cari_unvan1 AS MUSTERI,
       p.sip_stok_kod AS STOK_KODU, s.sto_isim AS STOK_ADI,
       p.sip_miktar AS SIPARIS, p.sip_teslim_miktar AS TESLIM,
       p.sip_miktar - p.sip_teslim_miktar AS KALAN,
       ROUND((p.sip_tutar - p.sip_iskonto_1 - p.sip_iskonto_2 - p.sip_iskonto_3
              - p.sip_iskonto_4 - p.sip_iskonto_5 - p.sip_iskonto_6)
             * (p.sip_miktar - p.sip_teslim_miktar) / p.sip_miktar, 2) AS KALAN_TUTAR,
       p.sip_doviz_cinsi AS DOVIZ
FROM dbo.SIPARISLER p
LEFT JOIN dbo.CARI_HESAPLAR c ON c.cari_kod = p.sip_musteri_kod
LEFT JOIN dbo.STOKLAR s ON s.sto_kod = p.sip_stok_kod
WHERE p.sip_iptal = 0
  AND p.sip_tip = 0
  AND p.sip_cins = 0
  AND p.sip_kapat_fl = 0
  AND p.sip_miktar > p.sip_teslim_miktar
ORDER BY p.sip_teslim_tarih, p.sip_evrakno_seri, p.sip_evrakno_sira, p.sip_satirno;
