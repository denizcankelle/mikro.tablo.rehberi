-- Best-selling items: quantity and amount net of returns
-- Sales: outgoing delivery note (1) and outgoing invoice (4). Customer return: goods come back, so sth_tip = 0,
-- sth_normal_iade = 1 and it is an incoming document (3, 13). A return to a vendor (sth_tip = 1, return = 1) is not a sale.
-- Amounts are in TRY, after discounts and excluding VAT. Delivery notes not yet invoiced are included;
-- for invoiced lines only, add sth_fat_uid <> '00000000-0000-0000-0000-000000000000' to the condition.
DECLARE @START date = '20260101', @END date = '20261231';

WITH SALES AS (
    SELECT h.sth_tarih AS TRX_DATE, h.sth_stok_kod AS ITEM, h.sth_normal_iade AS IS_RETURN, h.sth_miktar AS QUANTITY,
           (h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3 - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) * h.sth_har_doviz_kuru AS NET
    FROM dbo.STOK_HAREKETLERI h
    WHERE h.sth_iptal = 0
      AND h.sth_cins IN (0, 1, 2, 12)
      AND ((h.sth_tip = 1 AND h.sth_normal_iade = 0 AND h.sth_evraktip IN (1, 4))
       OR (h.sth_tip = 0 AND h.sth_normal_iade = 1 AND h.sth_evraktip IN (3, 13)))
      AND h.sth_tarih >= @START AND h.sth_tarih < DATEADD(day, 1, @END)
)
SELECT TOP 50 x.ITEM AS ITEM_CODE, s.sto_isim AS ITEM_NAME, s.sto_marka_kodu AS BRAND,
       SUM(CASE WHEN x.IS_RETURN = 0 THEN x.QUANTITY ELSE -x.QUANTITY END) AS NET_QUANTITY,
       SUM(CASE WHEN x.IS_RETURN = 0 THEN x.NET ELSE -x.NET END) AS NET_AMOUNT
FROM SALES x
JOIN dbo.STOKLAR s ON s.sto_kod = x.ITEM
GROUP BY x.ITEM, s.sto_isim, s.sto_marka_kodu
ORDER BY NET_AMOUNT DESC, x.ITEM;
