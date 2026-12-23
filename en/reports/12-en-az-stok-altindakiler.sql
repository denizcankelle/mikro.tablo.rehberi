-- Items below their minimum stock and purchase orders on the way
-- The measure is sto_min_stok on the stock card; warehouse-level settings are in STOK_DEPO_DETAYLARI.
WITH ITEM AS (
    SELECT sth_stok_kod AS CODE,
           SUM(CASE WHEN sth_tip = 0 THEN sth_miktar WHEN sth_tip = 1 THEN -sth_miktar ELSE 0 END) AS QUANTITY
    FROM dbo.STOK_HAREKETLERI
    WHERE sth_iptal = 0 AND sth_cins <> 9
    GROUP BY sth_stok_kod
), ON_ORDER AS (
    SELECT sip_stok_kod AS CODE, SUM(sip_miktar - sip_teslim_miktar) AS QUANTITY
    FROM dbo.SIPARISLER
    WHERE sip_iptal = 0 AND sip_tip = 1 AND sip_cins = 0 AND sip_kapat_fl = 0
      AND sip_miktar > sip_teslim_miktar
    GROUP BY sip_stok_kod
)
SELECT s.sto_kod AS ITEM_CODE, s.sto_isim AS ITEM_NAME, s.sto_min_stok AS MINIMUM,
       COALESCE(k.QUANTITY, 0) AS ON_HAND, COALESCE(y.QUANTITY, 0) AS ON_ORDER,
       s.sto_min_stok - COALESCE(k.QUANTITY, 0) AS SHORTAGE
FROM dbo.STOKLAR s
LEFT JOIN ITEM k ON k.CODE = s.sto_kod
LEFT JOIN ON_ORDER y ON y.CODE = s.sto_kod
WHERE s.sto_iptal = 0
  AND s.sto_pasif_fl = 0
  AND s.sto_min_stok > 0
  AND COALESCE(k.QUANTITY, 0) < s.sto_min_stok
ORDER BY SHORTAGE DESC, s.sto_kod;
