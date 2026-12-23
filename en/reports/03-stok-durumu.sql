-- Stock on hand by warehouse
-- A transfer is a single line that affects both warehouses. Value difference lines (sth_cins = 9) are not counted as quantity.
DECLARE @TRX_DATE date = CAST(GETDATE() AS date);

WITH WAREHOUSE_MOVES AS (
    -- Receipt (0) and transfer (2) lines increase the receiving warehouse
    SELECT sth_stok_kod AS ITEM, sth_giris_depo_no AS WAREHOUSE, sth_miktar AS QUANTITY
    FROM dbo.STOK_HAREKETLERI
    WHERE sth_iptal = 0 AND sth_tip IN (0, 2) AND sth_cins <> 9 AND sth_tarih <= @TRX_DATE
    UNION ALL
    -- Issue (1) and transfer (2) lines decrease the issuing warehouse
    SELECT sth_stok_kod, sth_cikis_depo_no, -sth_miktar
    FROM dbo.STOK_HAREKETLERI
    WHERE sth_iptal = 0 AND sth_tip IN (1, 2) AND sth_cins <> 9 AND sth_tarih <= @TRX_DATE
)
SELECT h.ITEM AS ITEM_CODE, s.sto_isim AS ITEM_NAME, h.WAREHOUSE AS WAREHOUSE_NO, d.dep_adi AS WAREHOUSE_NAME,
       SUM(h.QUANTITY) AS QUANTITY, s.sto_birim1_ad AS UNIT
FROM WAREHOUSE_MOVES h
JOIN dbo.STOKLAR s ON s.sto_kod = h.ITEM
LEFT JOIN dbo.DEPOLAR d ON d.dep_no = h.WAREHOUSE
GROUP BY h.ITEM, s.sto_isim, h.WAREHOUSE, d.dep_adi, s.sto_birim1_ad
HAVING ABS(SUM(h.QUANTITY)) > 0.0001
ORDER BY h.ITEM, h.WAREHOUSE;
