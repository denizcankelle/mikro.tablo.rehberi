-- Stok devir hızı: dönem çıkışının ortalama stoka oranı ve stokta kalma günü
-- Ortalama stok = (dönem başı + dönem sonu) / 2. Miktar bazındadır. GUN, seçilen dönemin gün sayısıdır.
-- Çıkış: bütün çıkış hareketleri eksi müşteri iadeleri; satıcıya iadeler sayılmaz. Depo transferleri (sth_tip 2) stoku değiştirmez.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT, 365 AS GUN
), STOK_OZET AS (
    SELECT h.sth_stok_kod AS STOK,
           SUM(CASE WHEN h.sth_tarih < P.BAS THEN CASE WHEN h.sth_tip = 0 THEN h.sth_miktar ELSE -h.sth_miktar END ELSE 0 END) AS DONEM_BASI,
           SUM(CASE WHEN h.sth_tip = 0 THEN h.sth_miktar ELSE -h.sth_miktar END) AS DONEM_SONU,
           SUM(CASE WHEN h.sth_tarih < P.BAS THEN 0
                    WHEN h.sth_tip = 1 AND h.sth_normal_iade = 0 THEN h.sth_miktar
                    WHEN h.sth_tip = 0 AND h.sth_normal_iade = 1 AND h.sth_evraktip IN (3, 13) THEN -h.sth_miktar
                    ELSE 0 END) AS CIKIS
    FROM dbo.STOK_HAREKETLERI h
    CROSS JOIN P
    WHERE h.sth_iptal = 0 AND h.sth_tip IN (0, 1) AND h.sth_tarih < DATEADD(day, 1, P.BIT)
    GROUP BY h.sth_stok_kod
)
SELECT k.STOK AS STOK_KODU, i.sto_isim AS STOK_ADI,
       k.DONEM_BASI AS DONEM_BASI, k.DONEM_SONU AS DONEM_SONU, k.CIKIS AS CIKIS,
       ROUND(k.CIKIS / NULLIF((k.DONEM_BASI + k.DONEM_SONU) / 2.0, 0), 2) AS DEVIR_HIZI,
       ROUND(P.GUN * (k.DONEM_BASI + k.DONEM_SONU) / 2.0 / NULLIF(k.CIKIS, 0), 0) AS STOKTA_KALMA_GUNU
FROM STOK_OZET k
CROSS JOIN P
JOIN dbo.STOKLAR i ON i.sto_kod = k.STOK
WHERE k.CIKIS <> 0 OR k.DONEM_BASI <> 0 OR k.DONEM_SONU <> 0
ORDER BY DEVIR_HIZI DESC, STOK_KODU;
