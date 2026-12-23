-- Open sales orders: undelivered quantity, delay and remaining amount
-- sip_tip = 0: demand, i.e. an order received from a customer
-- sip_tutar is the line amount before discounts; the remaining amount is calculated after discounts in proportion to quantity, excluding VAT.
DECLARE @TRX_DATE date = CAST(GETDATE() AS date);

SELECT p.sip_evrakno_seri AS SERIES, p.sip_evrakno_sira AS SEQ, p.sip_satirno AS LINE,
       p.sip_tarih AS ORDER_DATE, p.sip_teslim_tarih AS DELIVERY_DATE,
       CASE WHEN CAST(p.sip_teslim_tarih AS date) < @TRX_DATE
            THEN DATEDIFF(day, p.sip_teslim_tarih, @TRX_DATE) ELSE 0 END AS DAYS_LATE,
       p.sip_musteri_kod AS CUSTOMER_CODE, c.cari_unvan1 AS CUSTOMER,
       p.sip_stok_kod AS ITEM_CODE, s.sto_isim AS ITEM_NAME,
       p.sip_miktar AS ORDERED, p.sip_teslim_miktar AS DELIVERED,
       p.sip_miktar - p.sip_teslim_miktar AS REMAINING,
       ROUND((p.sip_tutar - p.sip_iskonto_1 - p.sip_iskonto_2 - p.sip_iskonto_3
              - p.sip_iskonto_4 - p.sip_iskonto_5 - p.sip_iskonto_6)
             * (p.sip_miktar - p.sip_teslim_miktar) / p.sip_miktar, 2) AS REMAINING_AMOUNT,
       p.sip_doviz_cinsi AS CURRENCY
FROM dbo.SIPARISLER p
LEFT JOIN dbo.CARI_HESAPLAR c ON c.cari_kod = p.sip_musteri_kod
LEFT JOIN dbo.STOKLAR s ON s.sto_kod = p.sip_stok_kod
WHERE p.sip_iptal = 0
  AND p.sip_tip = 0
  AND p.sip_cins = 0
  AND p.sip_kapat_fl = 0
  AND p.sip_miktar > p.sip_teslim_miktar
ORDER BY p.sip_teslim_tarih, p.sip_evrakno_seri, p.sip_evrakno_sira, p.sip_satirno;
