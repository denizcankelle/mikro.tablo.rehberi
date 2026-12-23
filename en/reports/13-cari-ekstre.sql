-- Account statement: opening balance, transactions of the period and running balance of one account (in TRY)
-- Enter the account code in @ACCOUNT. The opening balance is the total of all transactions before the start date.
DECLARE @ACCOUNT nvarchar(25) = N'120.001', @START date = '20260101', @END date = '20261231';

WITH TRANSACTIONS AS (
    SELECT cha_tarihi AS TRX_DATE, cha_evrak_tip AS DOCUMENT_TYPE, cha_evrakno_seri AS SERIES, cha_evrakno_sira AS SEQ,
           cha_satir_no AS LINE, cha_belge_no AS DOCUMENT_NO, cha_aciklama AS DESCRIPTION,
           CASE WHEN cha_tip = 0 THEN 1 ELSE -1 END * cha_meblag * cha_d_kur AS AMOUNT
    FROM dbo.CARI_HESAP_HAREKETLERI
    WHERE cha_iptal = 0 AND cha_cari_cins = 0 AND cha_tpoz = 0 AND cha_kod = @ACCOUNT
    UNION ALL
    -- Transactions where the customer/vendor is the offset account (opposite direction)
    SELECT cha_tarihi, cha_evrak_tip, cha_evrakno_seri, cha_evrakno_sira, cha_satir_no, cha_belge_no, cha_aciklama,
           CASE WHEN cha_tip = 1 THEN 1 ELSE -1 END * cha_meblag * cha_d_kur
    FROM dbo.CARI_HESAP_HAREKETLERI
    WHERE cha_iptal = 0 AND cha_kasa_hizmet = 0 AND cha_kasa_hizkod = @ACCOUNT
), LINE AS (
    SELECT 0 AS GROUP_NO, CAST(@START AS datetime) AS TRX_DATE, NULL AS DOCUMENT_TYPE, '' AS SERIES, 0 AS SEQ, 0 AS LINE,
           '' AS DOCUMENT_NO, 'Opening balance' AS DESCRIPTION, COALESCE(SUM(AMOUNT), 0) AS AMOUNT
    FROM TRANSACTIONS
    WHERE TRX_DATE < @START
    UNION ALL
    SELECT 1, TRX_DATE, DOCUMENT_TYPE, SERIES, SEQ, LINE, DOCUMENT_NO, DESCRIPTION, AMOUNT
    FROM TRANSACTIONS
    WHERE TRX_DATE >= @START AND TRX_DATE < DATEADD(day, 1, @END)
)
SELECT TRX_DATE, DOCUMENT_TYPE, SERIES, SEQ, DOCUMENT_NO, DESCRIPTION,
       CASE WHEN AMOUNT > 0 THEN AMOUNT ELSE 0 END AS DEBIT,
       CASE WHEN AMOUNT < 0 THEN -AMOUNT ELSE 0 END AS CREDIT,
       SUM(AMOUNT) OVER (ORDER BY GROUP_NO, TRX_DATE, DOCUMENT_TYPE, SERIES, SEQ, LINE ROWS UNBOUNDED PRECEDING) AS BALANCE
FROM LINE
ORDER BY GROUP_NO, TRX_DATE, DOCUMENT_TYPE, SERIES, SEQ, LINE;
