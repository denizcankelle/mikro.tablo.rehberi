-- Receivables aging: open receivables by due date (in TRY)
-- Mikro does not have to link a payment to an invoice. Total credit is therefore offset against debits starting from the oldest due date (FIFO).
-- cha_vade: 19000101 and above is a YYYYMMDD date, a negative value is a number of days, otherwise the transaction date is the due date.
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
), DEBIT AS (
    SELECT ACCOUNT, AMOUNT,
           CASE WHEN DUE >= 19000101 THEN CONVERT(date, CAST(DUE AS varchar(8)), 112)
                WHEN DUE < 0 THEN CAST(DATEADD(day, -DUE, TRX_DATE) AS date)
                ELSE CAST(TRX_DATE AS date) END AS DUE_DATE
    FROM TRANSACTIONS
    WHERE SIDE = 0
), SORTED AS (
    SELECT ACCOUNT, DUE_DATE, SUM(AMOUNT) AS AMOUNT,
           SUM(SUM(AMOUNT)) OVER (PARTITION BY ACCOUNT ORDER BY DUE_DATE ROWS UNBOUNDED PRECEDING) AS RUNNING
    FROM DEBIT
    GROUP BY ACCOUNT, DUE_DATE
), PAYMENTS AS (
    SELECT ACCOUNT, SUM(AMOUNT) AS PAID FROM TRANSACTIONS WHERE SIDE = 1 GROUP BY ACCOUNT
), OPEN_ITEMS AS (
    SELECT s.ACCOUNT, DATEDIFF(day, s.DUE_DATE, @TRX_DATE) AS OVERDUE,
           CASE WHEN s.RUNNING - COALESCE(o.PAID, 0) >= s.AMOUNT THEN s.AMOUNT
                ELSE s.RUNNING - COALESCE(o.PAID, 0) END AS REMAINING
    FROM SORTED s
    LEFT JOIN PAYMENTS o ON o.ACCOUNT = s.ACCOUNT
    WHERE s.RUNNING > COALESCE(o.PAID, 0)
)
SELECT a.ACCOUNT AS ACCOUNT_CODE, c.cari_unvan1 AS ACCOUNT_NAME,
       SUM(a.REMAINING) AS TOTAL,
       SUM(CASE WHEN a.OVERDUE <= 0 THEN a.REMAINING ELSE 0 END) AS NOT_DUE,
       SUM(CASE WHEN a.OVERDUE BETWEEN 1 AND 30 THEN a.REMAINING ELSE 0 END) AS DAYS_1_30,
       SUM(CASE WHEN a.OVERDUE BETWEEN 31 AND 60 THEN a.REMAINING ELSE 0 END) AS DAYS_31_60,
       SUM(CASE WHEN a.OVERDUE BETWEEN 61 AND 90 THEN a.REMAINING ELSE 0 END) AS DAYS_61_90,
       SUM(CASE WHEN a.OVERDUE > 90 THEN a.REMAINING ELSE 0 END) AS DAYS_OVER_90
FROM OPEN_ITEMS a
JOIN dbo.CARI_HESAPLAR c ON c.cari_kod = a.ACCOUNT
GROUP BY a.ACCOUNT, c.cari_unvan1
ORDER BY TOTAL DESC, a.ACCOUNT;
