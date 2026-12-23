-- Cash and bank balances (in TRY, at the rate on the transaction)
-- If the cash or bank account is the main account, the direction equals cha_tip; if it is the offset account, it is the opposite.
-- For example, a cash receipt credits the customer (cha_tip = 1) and debits cash. Check and promissory note holdings are listed too.
DECLARE @TRX_DATE date = CAST(GETDATE() AS date);

WITH TRANSACTIONS AS (
    SELECT cha_cari_cins AS KIND, cha_kod AS CODE,
           CASE WHEN cha_tip = 0 THEN 1 ELSE -1 END * cha_meblag * cha_d_kur AS AMOUNT
    FROM dbo.CARI_HESAP_HAREKETLERI
    WHERE cha_iptal = 0 AND cha_cari_cins IN (2, 4) AND cha_tarihi <= @TRX_DATE
    UNION ALL
    SELECT cha_kasa_hizmet, cha_kasa_hizkod,
           CASE WHEN cha_tip = 1 THEN 1 ELSE -1 END * cha_meblag * cha_d_kur
    FROM dbo.CARI_HESAP_HAREKETLERI
    WHERE cha_iptal = 0 AND cha_kasa_hizmet IN (2, 4) AND cha_kasa_hizkod <> '' AND cha_tarihi <= @TRX_DATE
)
SELECT CASE h.KIND WHEN 2 THEN 'Bank' ELSE 'Cash' END AS TYPE, h.CODE,
       COALESCE(b.ban_ismi, k.kas_isim) AS NAME,
       SUM(CASE WHEN h.AMOUNT > 0 THEN h.AMOUNT ELSE 0 END) AS AMOUNT_IN,
       SUM(CASE WHEN h.AMOUNT < 0 THEN -h.AMOUNT ELSE 0 END) AS AMOUNT_OUT,
       SUM(h.AMOUNT) AS BALANCE
FROM TRANSACTIONS h
LEFT JOIN dbo.BANKALAR b ON h.KIND = 2 AND b.ban_kod = h.CODE
LEFT JOIN dbo.KASALAR k ON h.KIND = 4 AND k.kas_kod = h.CODE
GROUP BY h.KIND, h.CODE, COALESCE(b.ban_ismi, k.kas_isim)
ORDER BY TYPE, h.CODE;
