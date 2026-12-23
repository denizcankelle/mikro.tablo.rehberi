# Account Transactions and Payments

[← Home](../README.md) · [Türkçe](../../moduller/02-cari-hareketler.md) · 7 tables

| Table | Description |
|---|---|
| [`CARI_HESAP_HAREKETLERI`](#cari_hesap_hareketleri) | All transactions of customer/vendor, cash, bank, service and expense accounts: invoice headers, receipts, payments, debit/credit memos, checks and promissory notes |
| [`CARI_HESAP_HAREKETLERI_OZET`](#cari_hesap_hareketleri_ozet) | Account transaction totals summarized by period |
| [`CARI_HESAP_HAREKETLERI_EK`](#cari_hesap_hareketleri_ek) | Additional information for account transactions; linked to the main record by key |
| [`CARI_HAREKET_BORC_ALACAK_ESLEME`](#cari_hareket_borc_alacak_esleme) | Matching of debit transactions with the credit transactions that settle them |
| [`ODEME_EMIRLERI`](#odeme_emirleri) | Checks, promissory notes, bank transfers, payment orders and credit card records |
| [`ODEME_PLANLARI`](#odeme_planlari) | Payment plan definitions (due dates and installments) |
| [`CARI_HAREKET_ODEME_VADELERI`](#cari_hareket_odeme_vadeleri) | Due dates of a document split into installments by its payment plan |

## CARI_HESAP_HAREKETLERI

All transactions of customer/vendor, cash, bank, service and expense accounts: invoice headers, receipts, payments, debit/credit memos, checks and promissory notes

> On a closed (paid at once) invoice `cha_kod` is a cash or bank code and the customer is in `cha_ciro_cari_kodu`. Do not forget the `cha_cari_cins = 0` condition when calculating a customer/vendor balance.

> Item lines of a stock invoice are in `STOK_HAREKETLERI`; header and line are linked by `sth_fat_uid = cha_Guid`.

> When summing a balance, leave out the main currency amount of rows with `cha_meblag_ana_doviz_icin_gecersiz_fl = 1` and the transaction currency amount of rows with `cha_meblag_orj_doviz_icin_gecersiz_fl = 1`.

**Primary key:** `cha_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cha_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `cha_RECno` instead |
| `cha_firmano` | int |  | Company number |
| `cha_subeno` | int |  | Branch number |
| `cha_evrak_tip` | tinyint |  | Document type: 0 purchase invoice, 1 collection receipt, 63 sales invoice, 64 payment receipt, etc. |
| `cha_evrakno_seri` | nvarchar |  | Document series |
| `cha_evrakno_sira` | int |  | Document sequence number |
| `cha_satir_no` | int |  | Line number within the document; starts at 0 |
| `cha_tarihi` | datetime |  | Transaction date |
| `cha_tip` | tinyint |  | 0 debit, 1 credit |
| `cha_cinsi` | tinyint |  | Transaction kind: 0 cash, 1 customer check, 5 debit/credit memo, 6 wholesale invoice, etc. |
| `cha_normal_Iade` | tinyint |  | 0 normal, 1 return |
| `cha_tpoz` | tinyint |  | 0 open (posted to the customer/vendor account), 1 closed (paid at once, posted to the offset account) |
| `cha_ticaret_turu` | tinyint |  | Domestic, export-registered or foreign trade |
| `cha_belge_no` | nvarchar |  | Number of the paper document or e-document |
| `cha_belge_tarih` | datetime |  | Document date |
| `cha_aciklama` | nvarchar |  | Description |
| `cha_satici_kodu` | nvarchar |  | Salesperson (representative) code |
| `cha_EXIMkodu` | nvarchar |  | Import or export file code |
| `cha_projekodu` | nvarchar |  | Project code |
| `cha_yat_tes_kodu` | nvarchar |  | Investment incentive certificate code |
| `cha_cari_cins` | tinyint |  | What kind of code cha_kod holds: 0 customer/vendor, 2 bank, 3 service, 4 cash, 5 expense, etc. |
| `cha_kod` | nvarchar |  | Code of the account the transaction is posted to; cha_cari_cins determines its kind |
| `cha_ciro_cari_kodu` | nvarchar |  | Code of the actual customer/vendor on a closed invoice or an endorsed check |
| `cha_d_cins` | tinyint |  | Transaction currency |
| `cha_d_kur` | float |  | Exchange rate from the transaction currency to the main currency |
| `cha_altd_kur` | float |  | Alternative currency exchange rate |
| `cha_grupno` | tinyint |  | Which currency account of the customer/vendor is posted to |
| `cha_srmrkkodu` | nvarchar |  | Responsibility center code |
| `cha_kasa_hizmet` | tinyint |  | Kind of the offset account; same codes as cha_cari_cins |
| `cha_kasa_hizkod` | nvarchar |  | Code of the offset account (cash, bank, service, expense) |
| `cha_karsidcinsi` | tinyint |  | Currency of the offset account |
| `cha_karsid_kur` | float |  | Exchange rate of the offset account |
| `cha_karsidgrupno` | tinyint |  | Currency group number of the offset account |
| `cha_karsisrmrkkodu` | nvarchar |  | Responsibility center of the offset account |
| `cha_miktari` | float |  | Quantity on a service invoice |
| `cha_meblag` | float |  | Total amount of the transaction, in the transaction currency |
| `cha_aratoplam` | float |  | Subtotal before discounts and taxes |
| `cha_vade` | int |  | Due date: a date in YYYYMMDD format or a negative number of days |
| `cha_Vade_Farki_Yuz` | float |  | Late payment charge percentage |
| `cha_ft_iskonto1` | float |  | Amount of invoice discount 1 |
| `cha_ft_iskonto2` | float |  | Amount of invoice discount 2 |
| `cha_ft_iskonto3` | float |  | Amount of invoice discount 3 |
| `cha_ft_iskonto4` | float |  | Amount of invoice discount 4 |
| `cha_ft_iskonto5` | float |  | Amount of invoice discount 5 |
| `cha_ft_iskonto6` | float |  | Amount of invoice discount 6 |
| `cha_ft_masraf1` | float |  | Amount of invoice expense 1 |
| `cha_ft_masraf2` | float |  | Amount of invoice expense 2 |
| `cha_ft_masraf3` | float |  | Amount of invoice expense 3 |
| `cha_ft_masraf4` | float |  | Amount of invoice expense 4 |
| `cha_yuvarlama` | float |  | Rounding amount |
| `cha_stopaj` | float |  | Income tax withholding (stopaj) amount |
| `cha_savsandesfonu` | float |  | Defense industry support fund amount |
| `cha_avansmak_damgapul` | float |  | Stamp duty amount on an advance receipt |
| `cha_vergipntr` | tinyint |  | Tax index on a service transaction |
| `cha_vergi1` | float |  | VAT amount for tax index 1 |
| `cha_vergi2` | float |  | VAT amount for tax index 2 |
| `cha_vergi3` | float |  | VAT amount for tax index 3 |
| `cha_vergi4` | float |  | VAT amount for tax index 4 |
| `cha_vergi5` | float |  | VAT amount for tax index 5 |
| `cha_vergi6` | float |  | VAT amount for tax index 6 |
| `cha_vergi7` | float |  | VAT amount for tax index 7 |
| `cha_vergi8` | float |  | VAT amount for tax index 8 |
| `cha_vergi9` | float |  | VAT amount for tax index 9 |
| `cha_vergi10` | float |  | VAT amount for tax index 10 |
| `cha_vergisiz_fl` | bit |  | 1 if VAT is not applied |
| `cha_otvtutari` | float |  | Special consumption tax (OTV) amount |
| `cha_oivtutari` | float |  | Special communication tax (OIV) amount |
| `cha_fis_tarih` | datetime |  | Date of the accounting slip it was posted to |
| `cha_fis_sirano` | int |  | Sequence number of the accounting slip it was posted to; 0 means not posted |
| `cha_trefno` | nvarchar |  | Reference number of the check, promissory note, transfer or card transaction |
| `cha_sntck_poz` | tinyint |  | Status of the check or promissory note after the transaction |
| `cha_reftarihi` | datetime |  | Reference date |
| `cha_istisnakodu` | tinyint |  | VAT exemption code |
| `cha_pos_hareketi` | tinyint |  | Whether the transaction came from a point of sale |
| `cha_e_islem_turu` | tinyint |  | E-document transaction type |
| `cha_fatura_belge_turu` | tinyint |  | Type of the invoice document |
| `cha_tevkifat_toplam` | float |  | Total VAT withholding amount |
| `cha_ebelge_cinsi` | tinyint |  | Kind of e-document |
| `cha_uuid` | nvarchar |  | Unique ID of the e-document (ETTN) |
| `cha_sip_uid` | uniqueidentifier |  | Key of the related order (v16 and later) |
| `cha_sip_recid_recno` | int |  | Number of the related order (v15 only) |
| `cha_RECno` | int |  | Row number of the record (v15 only) |
| `cha_RECid_DBCno` | smallint |  | Number of the database where the record was created (v15 only) |
| `cha_RECid_RECno` | int |  | Row number in the database where the record was created (v15 only) |
| `cha_sip_recid_dbcno` | smallint |  | Database number of the related order (v15 only) |
| `cha_special1` | nvarchar |  | First custom field; integrations use it to leave a marker |
| `cha_special2` | nvarchar |  | Second custom field |
| `cha_special3` | nvarchar |  | Third custom field |
| `cha_adres_no` | int |  | Sequence number of the account's address |
| `cha_isk_mas1` | tinyint |  | Calculation method of discount or expense 1 |
| `cha_isk_mas2` | tinyint |  | Calculation method of discount or expense 2 |
| `cha_isk_mas3` | tinyint |  | Calculation method of discount or expense 3 |
| `cha_isk_mas4` | tinyint |  | Calculation method of discount or expense 4 |
| `cha_isk_mas5` | tinyint |  | Calculation method of discount or expense 5 |
| `cha_isk_mas6` | tinyint |  | Calculation method of discount or expense 6 |
| `cha_isk_mas7` | tinyint |  | Calculation method of discount or expense 7 |
| `cha_isk_mas8` | tinyint |  | Calculation method of discount or expense 8 |
| `cha_isk_mas9` | tinyint |  | Calculation method of discount or expense 9 |
| `cha_isk_mas10` | tinyint |  | Calculation method of discount or expense 10 |
| `cha_sat_iskmas1` | bit |  | Whether discount or expense 1 was entered on the line or at document level * |
| `cha_sat_iskmas2` | bit |  | Whether discount or expense 2 was entered on the line or at document level * |
| `cha_sat_iskmas3` | bit |  | Whether discount or expense 3 was entered on the line or at document level * |
| `cha_sat_iskmas4` | bit |  | Whether discount or expense 4 was entered on the line or at document level * |
| `cha_sat_iskmas5` | bit |  | Whether discount or expense 5 was entered on the line or at document level * |
| `cha_sat_iskmas6` | bit |  | Whether discount or expense 6 was entered on the line or at document level * |
| `cha_sat_iskmas7` | bit |  | Whether discount or expense 7 was entered on the line or at document level * |
| `cha_sat_iskmas8` | bit |  | Whether discount or expense 8 was entered on the line or at document level * |
| `cha_sat_iskmas9` | bit |  | Whether discount or expense 9 was entered on the line or at document level * |
| `cha_sat_iskmas10` | bit |  | Whether discount or expense 10 was entered on the line or at document level * |
| `cha_StFonPntr` | tinyint |  | Index of the withholding tax and fund rate |
| `cha_otvvergisiz_fl` | bit |  | 1 if special consumption tax (OTV) is not applied |
| `cha_oiv_pntr` | tinyint |  | Index of the special communication tax (OIV) |
| `cha_oiv_vergi` | float |  | VAT on the special communication tax (OIV) |
| `cha_oivergisiz_fl` | bit |  | 1 if special communication tax (OIV) is not applied |
| `cha_ilave_edilecek_kdv1` | float |  | Additional VAT for tax index 1 |
| `cha_ilave_edilecek_kdv2` | float |  | Additional VAT for tax index 2 |
| `cha_ilave_edilecek_kdv3` | float |  | Additional VAT for tax index 3 |
| `cha_ilave_edilecek_kdv4` | float |  | Additional VAT for tax index 4 |
| `cha_ilave_edilecek_kdv5` | float |  | Additional VAT for tax index 5 |
| `cha_ilave_edilecek_kdv6` | float |  | Additional VAT for tax index 6 |
| `cha_ilave_edilecek_kdv7` | float |  | Additional VAT for tax index 7 |
| `cha_ilave_edilecek_kdv8` | float |  | Additional VAT for tax index 8 |
| `cha_ilave_edilecek_kdv9` | float |  | Additional VAT for tax index 9 |
| `cha_ilave_edilecek_kdv10` | float |  | Additional VAT for tax index 10 |
| `cha_vergifon_toplam` | float |  | Total of taxes and funds |
| `cha_meblag_ana_doviz_icin_gecersiz_fl` | tinyint |  | 1 if the amount is excluded from the main currency balance (such as exchange difference entries) |
| `cha_meblag_alt_doviz_icin_gecersiz_fl` | tinyint |  | 1 if the amount is excluded from the alternative currency balance |
| `cha_meblag_orj_doviz_icin_gecersiz_fl` | tinyint |  | 1 if the amount is excluded from the transaction currency balance |
| `cha_kirahar_uid` | uniqueidentifier |  | Key of the related rental transaction (v16 and later) |
| `cha_kirahar_recid_dbcno` | smallint |  | Database number of the related rental transaction (v15 only) |
| `cha_kirahar_recid_recno` | int |  | Number of the related rental transaction (v15 only) |
| `cha_vardiya_tarihi` | datetime |  | Date of the shift the transaction belongs to |
| `cha_vardiya_no` | tinyint |  | Shift number |
| `cha_vardiya_evrak_ti` | tinyint |  | Type of the shift document |
| `cha_diger_belge_adi` | nvarchar |  | Name of the document if its type is "other" |
| `cha_ebelge_turu` | tinyint |  | Type of e-document |
| `cha_ebelgeno_seri` | nvarchar |  | Series part of the e-document number |
| `cha_ebelgeno_sira` | int |  | Sequence part of the e-document number |
| `cha_bsba_e_belge_mi` | tinyint |  | Whether it counts as an e-document in the BA and BS purchase/sales declarations |
| `cha_ilk_belge_tarihi` | datetime |  | Date of the first document |
| `cha_ilk_belge_doviz_kuru` | float |  | Exchange rate of the first document |
| `cha_eticaret_kanal_kodu` | nvarchar |  | E-commerce channel the sale came from |
| `cha_HareketGrupKodu1` | nvarchar |  | Transaction group code 1 |
| `cha_HareketGrupKodu2` | nvarchar |  | Transaction group code 2 |
| `cha_HareketGrupKodu3` | nvarchar |  | Transaction group code 3 |
| `cha_iptal` | bit |  | 1 if the record is canceled |
| `cha_create_user` | smallint |  | Number of the user who created the record |
| `cha_create_date` | datetime |  | Date and time the record was created |
| `cha_lastup_user` | smallint |  | Number of the user who last changed the record |
| `cha_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cha_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = cha_kod and cha_cari_cins = 0 |
| `cha_kod` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | ban_kod = cha_kod and cha_cari_cins = 2 |
| `cha_kod` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | hiz_kod = cha_kod and cha_cari_cins = 3 |
| `cha_kod` | [`KASALAR`](07-kasa-ve-banka.md#kasalar) | kas_kod = cha_kod and cha_cari_cins = 4 |
| `cha_kasa_hizkod` | [`KASALAR`](07-kasa-ve-banka.md#kasalar) | kas_kod = cha_kasa_hizkod and cha_kasa_hizmet = 4 |
| `cha_kasa_hizkod` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | ban_kod = cha_kasa_hizkod and cha_kasa_hizmet = 2 |
| `cha_satici_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = cha_satici_kodu |
| `cha_trefno` | [`ODEME_EMIRLERI`](#odeme_emirleri) | sck_refno = cha_trefno |
| `cha_srmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = cha_srmrkkodu |
| `cha_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = cha_projekodu |
| `cha_ciro_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = cha_ciro_cari_kodu |

## CARI_HESAP_HAREKETLERI_OZET

Account transaction totals summarized by period

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cho_Cinsi` | tinyint |  | Kind of account; same codes as cha_cari_cins |
| `cho_CariKodu` | nvarchar |  | Account code |
| `cho_MaliYil` | int |  | Fiscal year |
| `cho_Donem` | smallint |  | Period (month) |
| `cho_GrupNo` | tinyint |  | Currency group number |
| `cho_HareketCins` | tinyint |  | Transaction kind |
| `cho_Ana_Borc` | float |  | Total debit in the main currency |
| `cho_Ana_Alacak` | float |  | Total credit in the main currency |
| `cho_Alt_Borc` | float |  | Total debit in the alternative currency |
| `cho_Orj_Borc` | float |  | Total debit in the account currency |
| `cho_Orj_Alacak` | float |  | Total credit in the account currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cho_CariKodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = cho_CariKodu and cho_Cinsi = 0 |

## CARI_HESAP_HAREKETLERI_EK

Additional information for account transactions; linked to the main record by key

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `chaek_related_uid` | uniqueidentifier |  | Key of the account transaction it belongs to |
| `chaek_related_DBCno` | smallint |  | Database number of the account transaction it belongs to (v15 only) |
| `chaek_related_RECno` | int |  | Number of the account transaction it belongs to (v15 only) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `chaek_related_uid` | [`CARI_HESAP_HAREKETLERI`](#cari_hesap_hareketleri) | cha_Guid = chaek_related_uid |

## CARI_HAREKET_BORC_ALACAK_ESLEME

Matching of debit transactions with the credit transactions that settle them

**Primary key:** `chk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `chk_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `chk_RECno` instead |
| `chk_Borc_uid` | uniqueidentifier |  | Key of the matched debit transaction |
| `chk_Alc_uid` | uniqueidentifier |  | Key of the matched credit transaction |
| `chk_Tutar` | float |  | Matched amount |
| `chk_OrjBorcTutar` | float |  | Amount in the currency of the debit transaction |
| `chk_OrjAlacakTutar` | float |  | Amount in the currency of the credit transaction |
| `chk_BorcVade` | - |  | Due date of the debit transaction |
| `chk_Alacakvade` | - |  | Due date of the credit transaction |
| `chk_iptal` | bit |  | 1 if the record is canceled |
| `chk_create_user` | smallint |  | Number of the user who created the record |
| `chk_create_date` | datetime |  | Date and time the record was created |
| `chk_lastup_user` | smallint |  | Number of the user who last changed the record |
| `chk_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `chk_Borc_uid` | [`CARI_HESAP_HAREKETLERI`](#cari_hesap_hareketleri) | cha_Guid = chk_Borc_uid |
| `chk_Alc_uid` | [`CARI_HESAP_HAREKETLERI`](#cari_hesap_hareketleri) | cha_Guid = chk_Alc_uid |

## ODEME_EMIRLERI

Checks, promissory notes, bank transfers, payment orders and credit card records

> Receipt, endorsement and collection of a check or promissory note can be followed in `CARI_HESAP_HAREKETLERI` with the same reference number (`cha_trefno`).

**Primary key:** `sck_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sck_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `sck_RECno` instead |
| `sck_firmano` | int |  | Company number |
| `sck_subeno` | int |  | Branch number |
| `sck_tip` | tinyint |  | Type of instrument: 0 customer check, 1 customer promissory note, 2 company check, 3 company promissory note, 6 customer credit card, etc. |
| `sck_refno` | nvarchar |  | Reference number assigned by the program; identifies the record together with its type |
| `sck_bankano` | nvarchar |  | Bank code |
| `sck_borclu` | nvarchar |  | Name of the debtor |
| `sck_vdaire_no` | nvarchar |  | Tax office and number of the debtor |
| `sck_vade` | datetime |  | Due date |
| `sck_tutar` | float |  | Amount |
| `sck_doviz` | tinyint |  | Currency |
| `sck_odenen` | float |  | Amount paid |
| `sck_degerleme_islendi` | tinyint |  | Whether it has been revalued |
| `sck_banka_adres1` | nvarchar |  | Bank name |
| `sck_sube_adres2` | nvarchar |  | Bank branch |
| `sck_borclu_tel` | nvarchar |  | Telephone of the debtor |
| `sck_hesapno_sehir` | nvarchar |  | Account number or city |
| `sck_no` | nvarchar |  | Number printed on the check or promissory note |
| `sck_duzen_tarih` | datetime |  | Issue date |
| `sck_sahip_cari_cins` | tinyint |  | Kind of the account that gave the instrument |
| `sck_sahip_cari_kodu` | nvarchar |  | Code of the customer/vendor that gave the instrument |
| `sck_sahip_cari_grupno` | tinyint |  | Currency group of the customer/vendor that gave the instrument |
| `sck_nerede_cari_cins` | tinyint |  | Kind of the account where the instrument is now |
| `sck_nerede_cari_kodu` | nvarchar |  | Code of the account where the instrument is now (cash, bank or the account it was endorsed to) |
| `sck_nerede_cari_grupno` | tinyint |  | Currency group of the account where it is held |
| `sck_ilk_hareket_tarihi` | datetime |  | Date of its first transaction |
| `sck_ilk_evrak_seri` | nvarchar |  | Series of its first document |
| `sck_ilk_evrak_sira_no` | int |  | Sequence number of its first document |
| `sck_ilk_evrak_satir_no` | int |  | Line number in its first document |
| `sck_son_hareket_tarihi` | datetime |  | Date of its last transaction |
| `sck_doviz_kur` | float |  | Exchange rate |
| `sck_sonpoz` | tinyint |  | Latest status: 0 in portfolio, 1 endorsed, 2 sent for collection, 3 given as collateral, 10 paid, etc. |
| `sck_imza` | tinyint |  | Whether it is the customer's own check or a check of the customer's customer * |
| `sck_srmmrk` | nvarchar |  | Responsibility center code |
| `sck_kesideyeri` | nvarchar |  | Place of issue |
| `Sck_TCMB_Banka_kodu` | nvarchar |  | Central bank code of the bank |
| `Sck_TCMB_Sube_kodu` | nvarchar |  | Central bank code of the branch |
| `Sck_TCMB_il_kodu` | nvarchar |  | Province code of the branch |
| `sck_projekodu` | nvarchar |  | Project code |
| `sck_masraf1` | float |  | Amount of the first expense |
| `sck_masraf2` | float |  | Amount of the second expense |
| `sck_odul_katkisi_tutari` | float |  | Reward contribution amount on a card transaction |
| `sck_servis_komisyon_tutari` | float |  | Commission amount on a card transaction |
| `sck_kredi_karti_tipi` | tinyint |  | Type of credit card |
| `sck_taksit_sayisi` | smallint |  | Total number of installments |
| `sck_kacinci_taksit` | smallint |  | Installment number |
| `sck_uye_isyeri_no` | nvarchar |  | Merchant number |
| `sck_kredi_karti_no` | nvarchar |  | Card number; must not be included in reports |
| `sck_provizyon_kodu` | nvarchar |  | Authorization code |
| `sck_RECno` | int |  | Row number of the record (v15 only) |
| `sck_special1` | nvarchar |  | First custom field; integrations use it to leave a marker |
| `sck_special2` | nvarchar |  | Second custom field |
| `sck_special3` | nvarchar |  | Third custom field |
| `sck_masraf1_isleme` | tinyint |  | Whether the first expense was posted |
| `sck_masraf2_isleme` | tinyint |  | Whether the second expense was posted |
| `sck_erken_odeme_faiz_tutari` | float |  | Early payment interest amount on a card transaction |
| `sck_odul_katkisi_tutari_islendi_fl` | bit |  | 1 if the reward contribution was posted |
| `sck_servis_komisyon_tutari_islendi_fl` | bit |  | 1 if the commission was posted |
| `sck_erken_odeme_faiz_tutari_islendi_fl` | bit |  | 1 if the early payment interest was posted |
| `sck_iptal` | bit |  | 1 if the record is canceled |
| `sck_create_user` | smallint |  | Number of the user who created the record |
| `sck_create_date` | datetime |  | Date and time the record was created |
| `sck_lastup_user` | smallint |  | Number of the user who last changed the record |
| `sck_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sck_sahip_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sck_sahip_cari_kodu and sck_sahip_cari_cins = 0 |
| `sck_nerede_cari_kodu` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | ban_kod = sck_nerede_cari_kodu and sck_nerede_cari_cins = 2 |
| `sck_nerede_cari_kodu` | [`KASALAR`](07-kasa-ve-banka.md#kasalar) | kas_kod = sck_nerede_cari_kodu and sck_nerede_cari_cins = 4 |

## ODEME_PLANLARI

Payment plan definitions (due dates and installments)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `odp_no` | int |  | Plan number; payment plan fields on accounts, orders and transactions refer to it |
| `odp_adi` | nvarchar |  | Plan name |

## CARI_HAREKET_ODEME_VADELERI

Due dates of a document split into installments by its payment plan

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cop_evrak_tip` | tinyint |  | Document type; same as cha_evrak_tip |
| `cop_evrakno_seri` | nvarchar |  | Document series |
| `cop_evrakno_sira` | int |  | Document sequence number |
| `cop_vade` | - |  | Installment due date |
| `cop_tutar` | float |  | Installment amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cop_evrakno_sira` | [`CARI_HESAP_HAREKETLERI`](#cari_hesap_hareketleri) | cha_evrak_tip = cop_evrak_tip, cha_evrakno_seri = cop_evrakno_seri, cha_evrakno_sira = cop_evrakno_sira |
