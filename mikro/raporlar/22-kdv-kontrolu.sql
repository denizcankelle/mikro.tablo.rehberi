-- KDV kontrolü: bilinen KDV oranlarına uymayan stok satırları
-- Mikro satırda oranı değil sıra numarasını tutar. Bu yüzden oran, KDV tutarının matraha bölünmesiyle bulunur ve ORANLAR listesiyle karşılaştırılır.
-- Matrahı küçük satırlarda kuruş yuvarlaması oranı oynatır; TOLERANS yüzde puanıdır.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT, 0.1 AS TOLERANS
), ORANLAR AS (
    SELECT 0 AS ORAN UNION ALL SELECT 1 UNION ALL SELECT 10 UNION ALL SELECT 20
), SATIR AS (
    SELECT h.sth_tarih, h.sth_belge_no, h.sth_cari_kodu, h.sth_stok_kod, h.sth_vergi,
           (h.sth_tutar - h.sth_iskonto1 - h.sth_iskonto2 - h.sth_iskonto3 - h.sth_iskonto4 - h.sth_iskonto5 - h.sth_iskonto6) AS MATRAH
    FROM dbo.STOK_HAREKETLERI h
    JOIN P ON h.sth_tarih BETWEEN P.BAS AND P.BIT
    WHERE h.sth_iptal = 0 AND h.sth_cins IN (0, 1, 2) AND h.sth_evraktip IN (1, 3, 4, 13)
)
SELECT s.sth_belge_no AS BELGE_NO, s.sth_tarih AS BELGE_TARIHI, s.sth_cari_kodu AS CARI_KODU,
       s.sth_stok_kod AS STOK_KODU, s.MATRAH AS MATRAH, s.sth_vergi AS KAYITLI_KDV,
       ROUND(100.0 * s.sth_vergi / s.MATRAH, 2) AS BULUNAN_ORAN
FROM SATIR s
CROSS JOIN P
WHERE s.MATRAH <> 0
  AND NOT EXISTS (SELECT 1 FROM ORANLAR o WHERE ABS(100.0 * s.sth_vergi / s.MATRAH - o.ORAN) <= P.TOLERANS)
ORDER BY BELGE_TARIHI, BELGE_NO, STOK_KODU;
