-- Customer checks and promissory notes: open instruments, where they are held and days to maturity
-- sck_sonpoz: 0 in portfolio, 2 sent for collection, 3 given as collateral, 6 unpaid in portfolio, 8 in legal collection, 9 partly paid.
-- The meaning of codes 6, 8 and 9 could not be verified in open sources; check them in the program.
DECLARE @TRX_DATE date = CAST(GETDATE() AS date);

SELECT CASE e.sck_tip WHEN 0 THEN 'Customer check' ELSE 'Customer promissory note' END AS TYPE,
       e.sck_refno AS REFERENCE_NO, e.sck_no AS DOCUMENT_NO,
       e.sck_sahip_cari_kodu AS ACCOUNT_CODE, c.cari_unvan1 AS ACCOUNT_NAME, e.sck_borclu AS DEBTOR,
       e.sck_banka_adres1 AS BANK, e.sck_vade AS DUE,
       DATEDIFF(day, @TRX_DATE, e.sck_vade) AS DAYS_LEFT,
       e.sck_tutar - e.sck_odenen AS REMAINING_AMOUNT, e.sck_doviz AS CURRENCY,
       CASE e.sck_sonpoz WHEN 0 THEN 'In portfolio' WHEN 2 THEN 'Sent for collection' WHEN 3 THEN 'Given as collateral'
            WHEN 6 THEN 'Unpaid, in portfolio' WHEN 8 THEN 'In legal collection' ELSE 'Partly paid' END AS POSITION_STATUS,
       e.sck_nerede_cari_kodu AS HELD_AT
FROM dbo.ODEME_EMIRLERI e
LEFT JOIN dbo.CARI_HESAPLAR c ON c.cari_kod = e.sck_sahip_cari_kodu AND e.sck_sahip_cari_cins = 0
WHERE e.sck_iptal = 0
  AND e.sck_tip IN (0, 1)
  AND e.sck_sonpoz IN (0, 2, 3, 6, 8, 9)
ORDER BY e.sck_vade, e.sck_refno;
