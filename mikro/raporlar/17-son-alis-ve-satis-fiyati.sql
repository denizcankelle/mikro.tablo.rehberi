-- Son alış fiyatı ile liste satış fiyatının karşılaştırması
-- Son alış: giriş irsaliyesi veya faturasının (13, 3) iskontolar düşülmüş, KDV hariç TL birim fiyatı.
-- Satış fiyatı 1 numaralı listenin peşin, bütün depolara açık, birinci birim fiyatıdır. Liste KDV dahilse
-- KDV_DAHIL sütunu 1 gelir; o durumda oranı düşmeden kâr yorumu yapmayın. Dövizli liste fiyatı TL'ye çevrilmez.
DECLARE @LISTE int = 1;

WITH ALIS AS (
    SELECT h.sth_stok_kod AS STOK, h.sth_tarih AS TARIH, h.sth_cari_kodu AS SATICI,
           (h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3
            - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) * h.sth_har_doviz_kuru / h.sth_miktar AS FIYAT,
           ROW_NUMBER() OVER (PARTITION BY h.sth_stok_kod
                              ORDER BY h.sth_tarih DESC, h.sth_evrakno_sira DESC, h.sth_satirno DESC) AS SIRA
    FROM dbo.STOK_HAREKETLERI h
    WHERE h.sth_iptal = 0 AND h.sth_tip = 0 AND h.sth_normal_iade = 0
      AND h.sth_evraktip IN (3, 13) AND h.sth_cins <> 9 AND h.sth_miktar > 0
)
SELECT s.sto_kod AS STOK_KODU, s.sto_isim AS STOK_ADI, a.TARIH AS SON_ALIS_TARIHI, a.SATICI,
       ROUND(a.FIYAT, 4) AS SON_ALIS, f.sfiyat_fiyati AS SATIS_FIYATI, f.sfiyat_doviz AS SATIS_DOVIZI,
       t.sfl_kdvdahil AS KDV_DAHIL,
       CASE WHEN f.sfiyat_doviz = 0 AND a.FIYAT > 0
            THEN ROUND((f.sfiyat_fiyati - a.FIYAT) / a.FIYAT * 100, 1) END AS FARK_YUZDE
FROM ALIS a
JOIN dbo.STOKLAR s ON s.sto_kod = a.STOK
LEFT JOIN dbo.STOK_SATIS_FIYAT_LISTELERI f
       ON f.sfiyat_stokkod = a.STOK AND f.sfiyat_listesirano = @LISTE AND f.sfiyat_deposirano = 0
      AND f.sfiyat_odemeplan = 0 AND f.sfiyat_birim_pntr = 1 AND f.sfiyat_iptal = 0
LEFT JOIN dbo.STOK_SATIS_FIYAT_LISTE_TANIMLARI t ON t.sfl_sirano = f.sfiyat_listesirano
WHERE a.SIRA = 1
ORDER BY FARK_YUZDE, s.sto_kod;
