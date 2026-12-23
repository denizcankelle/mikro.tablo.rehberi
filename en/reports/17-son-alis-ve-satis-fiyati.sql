-- Comparison of the last purchase price with the list sales price
-- Last purchase: unit price in TRY on the incoming delivery note or invoice (13, 3), after discounts and excluding VAT.
-- Sales price: cash price of list 1 for the first unit, valid for all warehouses. If the list includes VAT,
-- VAT_INCLUDED is 1; remove VAT before judging the margin. List prices in foreign currency are not converted to TRY.
DECLARE @LIST int = 1;

WITH PURCHASES AS (
    SELECT h.sth_stok_kod AS ITEM, h.sth_tarih AS TRX_DATE, h.sth_cari_kodu AS VENDOR,
           (h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3
            - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) * h.sth_har_doviz_kuru / h.sth_miktar AS PRICE,
           ROW_NUMBER() OVER (PARTITION BY h.sth_stok_kod
                              ORDER BY h.sth_tarih DESC, h.sth_evrakno_sira DESC, h.sth_satirno DESC) AS SEQ
    FROM dbo.STOK_HAREKETLERI h
    WHERE h.sth_iptal = 0 AND h.sth_tip = 0 AND h.sth_normal_iade = 0
      AND h.sth_evraktip IN (3, 13) AND h.sth_cins <> 9 AND h.sth_miktar > 0
)
SELECT s.sto_kod AS ITEM_CODE, s.sto_isim AS ITEM_NAME, a.TRX_DATE AS LAST_PURCHASE_DATE, a.VENDOR,
       ROUND(a.PRICE, 4) AS LAST_PURCHASE, f.sfiyat_fiyati AS SALES_PRICE, f.sfiyat_doviz AS SALES_CURRENCY,
       t.sfl_kdvdahil AS VAT_INCLUDED,
       CASE WHEN f.sfiyat_doviz = 0 AND a.PRICE > 0
            THEN ROUND((f.sfiyat_fiyati - a.PRICE) / a.PRICE * 100, 1) END AS DIFFERENCE_PERCENT
FROM PURCHASES a
JOIN dbo.STOKLAR s ON s.sto_kod = a.ITEM
LEFT JOIN dbo.STOK_SATIS_FIYAT_LISTELERI f
       ON f.sfiyat_stokkod = a.ITEM AND f.sfiyat_listesirano = @LIST AND f.sfiyat_deposirano = 0
      AND f.sfiyat_odemeplan = 0 AND f.sfiyat_birim_pntr = 1 AND f.sfiyat_iptal = 0
LEFT JOIN dbo.STOK_SATIS_FIYAT_LISTE_TANIMLARI t ON t.sfl_sirano = f.sfiyat_listesirano
WHERE a.SEQ = 1
ORDER BY DIFFERENCE_PERCENT, s.sto_kod;
