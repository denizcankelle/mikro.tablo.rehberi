-- Trial balance: debit, credit and balance by account (main currency)
-- fis_meblag0 is debit when positive and credit when negative. Closing slips (fis_tur = 4) are excluded; including them zeroes the balances.
-- To total by main account set @LEVEL to 3: 120 is summed instead of 120.01.001.
DECLARE @START date = '20260101', @END date = '20261231', @LEVEL int = 40;

SELECT LEFT(f.fis_hesap_kod, @LEVEL) AS GL_ACCOUNT, MAX(p.muh_hesap_isim1) AS GL_ACCOUNT_NAME,
       SUM(CASE WHEN f.fis_meblag0 > 0 THEN f.fis_meblag0 ELSE 0 END) AS DEBIT,
       SUM(CASE WHEN f.fis_meblag0 < 0 THEN -f.fis_meblag0 ELSE 0 END) AS CREDIT,
       CASE WHEN SUM(f.fis_meblag0) > 0 THEN SUM(f.fis_meblag0) ELSE 0 END AS DEBIT_BALANCE,
       CASE WHEN SUM(f.fis_meblag0) < 0 THEN -SUM(f.fis_meblag0) ELSE 0 END AS CREDIT_BALANCE
FROM dbo.MUHASEBE_FISLERI f
LEFT JOIN dbo.MUHASEBE_HESAP_PLANI p ON p.muh_hesap_kod = LEFT(f.fis_hesap_kod, @LEVEL)
WHERE f.fis_iptal = 0
  AND f.fis_tur <> 4
  AND f.fis_tarih >= @START AND f.fis_tarih < DATEADD(day, 1, @END)
GROUP BY LEFT(f.fis_hesap_kod, @LEVEL)
ORDER BY GL_ACCOUNT;
