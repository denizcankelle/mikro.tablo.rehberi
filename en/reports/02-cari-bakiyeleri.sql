-- Customer/vendor balances: debit, credit and balance (in TRY, at the rate on the transaction)
-- A positive balance means the account owes us, a negative one means we owe the account.
DECLARE @TRX_DATE date = CAST(GETDATE() AS date);

WITH TRANSACTIONS AS (
    -- Transactions posted directly to the customer/vendor account
    SELECT cha_kod AS ACCOUNT, cha_tarihi AS TRX_DATE, cha_vade AS DUE, cha_tip AS SIDE,
           cha_meblag * cha_d_kur AS AMOUNT
    FROM dbo.CARI_HESAP_HAREKETLERI
    WHERE cha_iptal = 0 AND cha_cari_cins = 0 AND cha_tpoz = 0 AND cha_tarihi <= @TRX_DATE
    UNION ALL
    -- Transactions where the customer/vendor is the offset account (opposite direction)
    SELECT cha_kasa_hizkod, cha_tarihi, cha_vade, 1 - cha_tip,
           cha_meblag * cha_d_kur
    FROM dbo.CARI_HESAP_HAREKETLERI
    WHERE cha_iptal = 0 AND cha_kasa_hizmet = 0 AND cha_kasa_hizkod <> '' AND cha_tarihi <= @TRX_DATE
)
SELECT h.ACCOUNT AS ACCOUNT_CODE, c.cari_unvan1 AS ACCOUNT_NAME, c.cari_temsilci_kodu AS SALESPERSON,
       SUM(CASE WHEN h.SIDE = 0 THEN h.AMOUNT ELSE 0 END) AS DEBIT,
       SUM(CASE WHEN h.SIDE = 1 THEN h.AMOUNT ELSE 0 END) AS CREDIT,
       SUM(CASE WHEN h.SIDE = 0 THEN h.AMOUNT ELSE -h.AMOUNT END) AS BALANCE,
       MAX(h.TRX_DATE) AS LAST_TRANSACTION
FROM TRANSACTIONS h
JOIN dbo.CARI_HESAPLAR c ON c.cari_kod = h.ACCOUNT
GROUP BY h.ACCOUNT, c.cari_unvan1, c.cari_temsilci_kodu
HAVING ABS(SUM(CASE WHEN h.SIDE = 0 THEN h.AMOUNT ELSE -h.AMOUNT END)) >= 0.01
ORDER BY BALANCE DESC, h.ACCOUNT;
