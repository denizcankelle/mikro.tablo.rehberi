# Customer/Vendor Accounts

[← Home](../README.md) · [Türkçe](../../moduller/01-cari-hesaplar.md) · 11 tables

| Table | Description |
|---|---|
| [`CARI_HESAPLAR`](#cari_hesaplar) | Customer/vendor account cards: customers, vendors and other accounts |
| [`CARI_HESAP_ADRESLERI`](#cari_hesap_adresleri) | Invoice, shipping and other addresses of accounts; an account can have several addresses |
| [`CARI_HESAP_YETKILILERI`](#cari_hesap_yetkilileri) | Contact persons of accounts and their contact details |
| [`CARI_PERSONEL_TANIMLARI`](#cari_personel_tanimlari) | Cards of sales representatives, buyers and similar account staff |
| [`CARI_HESAP_GRUPLARI`](#cari_hesap_gruplari) | Account group definitions |
| [`CARI_HESAP_BOLGELERI`](#cari_hesap_bolgeleri) | Account region definitions |
| [`CARI_HESAP_TEMINATLARI`](#cari_hesap_teminatlari) | Collateral received from or given to accounts |
| [`ADAY_CARI_HESAPLAR`](#aday_cari_hesaplar) | Prospects that do not have an account card yet |
| [`CARI_HESAP_SOZLESMELERI`](#cari_hesap_sozlesmeleri) | Contracts made with accounts |
| [`CARI_HESAP_TASIT_PLAKALARI`](#cari_hesap_tasit_plakalari) | Vehicle license plates of accounts |
| [`CARI_MUSTAHSIL_TANIMLARI`](#cari_mustahsil_tanimlari) | Additional information for producer (müstahsil) accounts |

## CARI_HESAPLAR

Customer/vendor account cards: customers, vendors and other accounts

> The balance is not stored on the card. It is found by summing `CARI_HESAP_HAREKETLERI`.

**Primary key:** `cari_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cari_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `cari_RECno` instead |
| `cari_kod` | nvarchar |  | Account code; transaction, order and address tables link through this code |
| `cari_unvan1` | nvarchar |  | First line of the company name |
| `cari_unvan2` | nvarchar |  | Second line of the company name |
| `cari_hareket_tipi` | tinyint |  | What the account may be used for (purchases, sales or money transactions only) * |
| `cari_baglanti_tipi` | tinyint |  | Type of relationship: 0 customer, 1 vendor |
| `cari_stok_alim_cinsi` | tinyint |  | Default type of purchases from this account |
| `cari_stok_satim_cinsi` | tinyint |  | Default type of sales to this account |
| `cari_muh_kod` | nvarchar |  | G/L account code for the first currency |
| `cari_muh_kod1` | nvarchar |  | G/L account code for the second currency |
| `cari_muh_kod2` | nvarchar |  | G/L account code for the third currency |
| `cari_doviz_cinsi` | tinyint |  | First (main) currency of the account; 0 is usually TRY |
| `cari_doviz_cinsi1` | tinyint |  | Second currency of the account |
| `cari_doviz_cinsi2` | tinyint |  | Third currency of the account |
| `cari_vade_fark_yuz` | float |  | Monthly late payment charge percentage for the first currency |
| `cari_vade_fark_yuz1` | float |  | Late payment charge percentage for the second currency |
| `cari_vade_fark_yuz2` | float |  | Late payment charge percentage for the third currency |
| `cari_KurHesapSekli` | tinyint |  | Type of exchange rate used on documents (buying, selling, banknote) * |
| `cari_vdaire_adi` | nvarchar |  | Name of the tax office |
| `cari_vdaire_no` | nvarchar |  | Tax number |
| `cari_sicil_no` | nvarchar |  | Trade registry number |
| `cari_VergiKimlikNo` | nvarchar |  | Tax identification number field; many installations keep the tax number in cari_vdaire_no |
| `cari_satis_fk` | int |  | Number of the sales price list applied to the account |
| `cari_odeme_cinsi` | tinyint |  | Usual payment type of the account |
| `cari_odeme_gunu` | tinyint |  | Day on which the account makes payments |
| `cari_odemeplan_no` | int |  | Number of the default payment plan |
| `cari_opsiyon_gun` | int |  | Grace days added to the due date |
| `cari_fatura_adres_no` | int |  | Sequence number of the invoice address |
| `cari_sevk_adres_no` | int |  | Sequence number of the shipping address |
| `cari_banka_tcmb_kod1` | nvarchar |  | Code of bank 1 |
| `cari_banka_tcmb_kod2` | nvarchar |  | Code of bank 2 |
| `cari_banka_tcmb_kod3` | nvarchar |  | Code of bank 3 |
| `cari_banka_tcmb_kod4` | nvarchar |  | Code of bank 4 |
| `cari_banka_tcmb_kod5` | nvarchar |  | Code of bank 5 |
| `cari_banka_tcmb_kod6` | nvarchar |  | Code of bank 6 |
| `cari_banka_tcmb_kod7` | nvarchar |  | Code of bank 7 |
| `cari_banka_tcmb_kod8` | nvarchar |  | Code of bank 8 |
| `cari_banka_tcmb_kod9` | nvarchar |  | Code of bank 9 |
| `cari_banka_tcmb_kod10` | nvarchar |  | Code of bank 10 |
| `cari_banka_tcmb_subekod1` | nvarchar |  | Branch code of bank 1 |
| `cari_banka_tcmb_subekod2` | nvarchar |  | Branch code of bank 2 |
| `cari_banka_tcmb_subekod3` | nvarchar |  | Branch code of bank 3 |
| `cari_banka_hesapno1` | nvarchar |  | Account number or IBAN at bank 1 |
| `cari_banka_hesapno2` | nvarchar |  | Account number or IBAN at bank 2 |
| `cari_banka_hesapno3` | nvarchar |  | Account number or IBAN at bank 3 |
| `cari_banka_hesapno4` | nvarchar |  | Account number or IBAN at bank 4 |
| `cari_banka_hesapno5` | nvarchar |  | Account number or IBAN at bank 5 |
| `cari_banka_hesapno6` | nvarchar |  | Account number or IBAN at bank 6 |
| `cari_banka_hesapno7` | nvarchar |  | Account number or IBAN at bank 7 |
| `cari_banka_hesapno8` | nvarchar |  | Account number or IBAN at bank 8 |
| `cari_banka_hesapno9` | nvarchar |  | Account number or IBAN at bank 9 |
| `cari_banka_hesapno10` | nvarchar |  | Account number or IBAN at bank 10 |
| `cari_banka_swiftkodu1` | nvarchar |  | SWIFT code of bank 1 |
| `cari_banka_swiftkodu2` | nvarchar |  | SWIFT code of bank 2 |
| `cari_banka_swiftkodu3` | nvarchar |  | SWIFT code of bank 3 |
| `cari_Ana_cari_kodu` | nvarchar |  | Code of the parent account (for branch or dealer structures) |
| `cari_satis_isk_kod` | nvarchar |  | Sales discount group code of the account |
| `cari_sektor_kodu` | nvarchar |  | Sector code |
| `cari_bolge_kodu` | nvarchar |  | Region code |
| `cari_grup_kodu` | nvarchar |  | Account group code |
| `cari_temsilci_kodu` | nvarchar |  | Code of the sales representative responsible for the account |
| `cari_muhartikeli` | nvarchar |  | Accounting assignment code |
| `cari_firma_acik_kapal` | bit |  | 1 if the company has closed down |
| `cari_cari_kilitli_flg` | bit |  | 1 if the account is blocked for transactions |
| `cari_efatura_fl` | bit |  | 1 if the account is a registered e-invoice user |
| `cari_def_efatura_cinsi` | tinyint |  | Default type of e-invoices issued to the account |
| `cari_efatura_xslt_dosya` | nvarchar |  | E-invoice display file specific to the account |
| `cari_wwwadresi` | nvarchar |  | Website |
| `cari_EMail` | nvarchar |  | E-mail address |
| `cari_CepTel` | nvarchar |  | Mobile phone |
| `cari_VarsayilanGirisDepo` | int |  | Suggested receiving warehouse for purchases |
| `cari_VarsayilanCikisDepo` | int |  | Suggested issuing warehouse for sales |
| `cari_TeslimSuresi` | smallint |  | Delivery time (days) |
| `cari_kaydagiristarihi` | datetime |  | Date the account was registered |
| `cari_kampanyakodu` | nvarchar |  | Campaign the account belongs to |
| `cari_KrediRiskTakibiVar_flg` | bit |  | 1 if credit risk is monitored |
| `cari_ufrs_fark_muh_kod` | nvarchar |  | G/L account used for the IFRS difference |
| `cari_odeme_sekli` | tinyint |  | Payment method |
| `cari_RECno` | int |  | Row number of the record (v15 only) |
| `cari_special1` | nvarchar |  | First custom field; integrations use it to leave a marker |
| `cari_special2` | nvarchar |  | Second custom field |
| `cari_special3` | nvarchar |  | Third custom field |
| `cari_banka_tcmb_subekod4` | nvarchar |  | Branch code of bank 4 |
| `cari_banka_tcmb_subekod5` | nvarchar |  | Branch code of bank 5 |
| `cari_banka_tcmb_subekod6` | nvarchar |  | Branch code of bank 6 |
| `cari_banka_tcmb_subekod7` | nvarchar |  | Branch code of bank 7 |
| `cari_banka_tcmb_subekod8` | nvarchar |  | Branch code of bank 8 |
| `cari_banka_tcmb_subekod9` | nvarchar |  | Branch code of bank 9 |
| `cari_banka_tcmb_subekod10` | nvarchar |  | Branch code of bank 10 |
| `cari_banka_tcmb_ilkod1` | nvarchar |  | Province code of the branch of bank 1 |
| `cari_banka_tcmb_ilkod2` | nvarchar |  | Province code of the branch of bank 2 |
| `cari_banka_tcmb_ilkod3` | nvarchar |  | Province code of the branch of bank 3 |
| `cari_banka_tcmb_ilkod4` | nvarchar |  | Province code of the branch of bank 4 |
| `cari_banka_tcmb_ilkod5` | nvarchar |  | Province code of the branch of bank 5 |
| `cari_banka_tcmb_ilkod6` | nvarchar |  | Province code of the branch of bank 6 |
| `cari_banka_tcmb_ilkod7` | nvarchar |  | Province code of the branch of bank 7 |
| `cari_banka_tcmb_ilkod8` | nvarchar |  | Province code of the branch of bank 8 |
| `cari_banka_tcmb_ilkod9` | nvarchar |  | Province code of the branch of bank 9 |
| `cari_banka_tcmb_ilkod10` | nvarchar |  | Province code of the branch of bank 10 |
| `cari_banka_swiftkodu4` | nvarchar |  | SWIFT code of bank 4 |
| `cari_banka_swiftkodu5` | nvarchar |  | SWIFT code of bank 5 |
| `cari_banka_swiftkodu6` | nvarchar |  | SWIFT code of bank 6 |
| `cari_banka_swiftkodu7` | nvarchar |  | SWIFT code of bank 7 |
| `cari_banka_swiftkodu8` | nvarchar |  | SWIFT code of bank 8 |
| `cari_banka_swiftkodu9` | nvarchar |  | SWIFT code of bank 9 |
| `cari_banka_swiftkodu10` | nvarchar |  | SWIFT code of bank 10 |
| `cari_EftHesapNum` | tinyint |  | Position of the bank account to use for EFTs and transfers |
| `cari_cariodemetercihi` | tinyint |  | Preferred payment method of the account (cash, check, promissory note, bank transfer, etc.) * |
| `cari_BUV_tabi_fl` | bit |  | 1 if BUV is marked * |
| `cari_etiket_bas_fl` | bit |  | 1 if an address label will be printed |
| `cari_Detay_incele_flg` | bit |  | Whether the account is tracked in detail * |
| `cari_POS_ongpesyuzde` | float |  | Expected down payment percentage for installment sales |
| `cari_POS_ongtaksayi` | float |  | Expected number of installments for installment sales |
| `cari_POS_ongIskOran` | float |  | Expected discount rate at the point of sale |
| `cari_KabEdFCekTutar` | float |  | Maximum accepted amount of company checks |
| `cari_hal_caritip` | tinyint |  | Type of the account in wholesale produce market (hal) transactions |
| `cari_HalKomYuzdesi` | float |  | Wholesale produce market commission percentage |
| `cari_Portal_Enabled` | bit |  | Whether the account can use the web portal |
| `cari_Portal_PW` | nvarchar |  | Portal password; must not be included in reports |
| `cari_BagliOrtaklisa_Firma` | int |  | Number of the related company if the account is an affiliate |
| `cari_b_bakiye_degerlendirilmesin_fl` | bit |  | 1 if the debit balance is excluded from valuation |
| `cari_a_bakiye_degerlendirilmesin_fl` | bit |  | 1 if the credit balance is excluded from valuation |
| `cari_b_irsbakiye_degerlendirilmesin_fl` | bit |  | 1 if the delivery note debit balance is excluded from valuation |
| `cari_a_irsbakiye_degerlendirilmesin_fl` | bit |  | 1 if the delivery note credit balance is excluded from valuation |
| `cari_b_sipbakiye_degerlendirilmesin_fl` | bit |  | 1 if the order debit balance is excluded from valuation |
| `cari_a_sipbakiye_degerlendirilmesin_fl` | bit |  | 1 if the order credit balance is excluded from valuation |
| `cari_ufrs_fark_muh_kod1` | nvarchar |  | IFRS difference G/L account for the second currency |
| `cari_ufrs_fark_muh_kod2` | nvarchar |  | IFRS difference G/L account for the third currency |
| `cari_TeminatMekAlacakMuhKodu` | nvarchar |  | Credit G/L account for letters of guarantee |
| `cari_TeminatMekAlacakMuhKodu1` | nvarchar |  | Credit account for letters of guarantee in the second currency |
| `cari_TeminatMekAlacakMuhKodu2` | nvarchar |  | Credit account for letters of guarantee in the third currency |
| `cari_TeminatMekBorcMuhKodu` | nvarchar |  | Debit G/L account for letters of guarantee |
| `cari_TeminatMekBorcMuhKodu1` | nvarchar |  | Debit account for letters of guarantee in the second currency |
| `cari_TeminatMekBorcMuhKodu2` | nvarchar |  | Debit account for letters of guarantee in the third currency |
| `cari_VerilenDepozitoTeminatMuhKodu` | nvarchar |  | G/L account for deposits and guarantees given |
| `cari_VerilenDepozitoTeminatMuhKodu1` | nvarchar |  | Account for deposits given in the second currency |
| `cari_VerilenDepozitoTeminatMuhKodu2` | nvarchar |  | Account for deposits given in the third currency |
| `cari_AlinanDepozitoTeminatMuhKodu` | nvarchar |  | G/L account for deposits and guarantees received |
| `cari_AlinanDepozitoTeminatMuhKodu1` | nvarchar |  | Account for deposits received in the second currency |
| `cari_AlinanDepozitoTeminatMuhKodu2` | nvarchar |  | Account for deposits received in the third currency |
| `cari_otv_tevkifatina_tabii_fl` | bit |  | 1 if the account is subject to special consumption tax (OTV) withholding |
| `cari_AvmBilgileri1KiraKodu` | nvarchar |  | First rent code of the shopping mall tenant; the field repeats up to 10 |
| `cari_AvmBilgileri1TebligatSekli` | tinyint |  | First notification method for the shopping mall tenant; the field repeats up to 10 |
| `cari_iptal` | bit |  | 1 if the record is canceled |
| `cari_create_user` | smallint |  | Number of the user who created the record |
| `cari_create_date` | datetime |  | Date and time the record was created |
| `cari_lastup_user` | smallint |  | Number of the user who last changed the record |
| `cari_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cari_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = cari_muh_kod |
| `cari_odemeplan_no` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = cari_odemeplan_no |
| `cari_satis_fk` | [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](05-fiyat-ve-kosullar.md#stok_satis_fiyat_liste_tanimlari) | sfl_sirano = cari_satis_fk |
| `cari_grup_kodu` | [`CARI_HESAP_GRUPLARI`](#cari_hesap_gruplari) | crg_kod = cari_grup_kodu |
| `cari_bolge_kodu` | [`CARI_HESAP_BOLGELERI`](#cari_hesap_bolgeleri) | bol_kod = cari_bolge_kodu |
| `cari_sektor_kodu` | [`STOK_SEKTORLERI`](03-stok-kartlari.md#stok_sektorleri) | sktr_kod = cari_sektor_kodu |
| `cari_temsilci_kodu` | [`CARI_PERSONEL_TANIMLARI`](#cari_personel_tanimlari) | cari_per_kod = cari_temsilci_kodu |
| `cari_Ana_cari_kodu` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = cari_Ana_cari_kodu |

## CARI_HESAP_ADRESLERI

Invoice, shipping and other addresses of accounts; an account can have several addresses

> Use `adr_adres_no = cari_fatura_adres_no` for the invoice address and `cari_sevk_adres_no` for the shipping address.

**Primary key:** `adr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `adr_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `adr_RECno` instead |
| `adr_cari_kod` | nvarchar |  | Account the address belongs to |
| `adr_adres_no` | int |  | Sequence number of the address within the account |
| `adr_aprint_fl` | bit |  | 1 if an address label will be printed |
| `adr_cadde` | nvarchar |  | Street (cadde) |
| `adr_mahalle` | nvarchar |  | Neighborhood |
| `adr_sokak` | nvarchar |  | Side street (sokak) |
| `adr_Semt` | nvarchar |  | Quarter |
| `adr_Apt_No` | nvarchar |  | Building number |
| `adr_Daire_No` | nvarchar |  | Door number |
| `adr_posta_kodu` | nvarchar |  | Postal code |
| `adr_ilce` | nvarchar |  | District |
| `adr_il` | nvarchar |  | Province |
| `adr_ulke` | nvarchar |  | Country |
| `adr_Adres_kodu` | nvarchar |  | Address code |
| `adr_tel_ulke_kodu` | nvarchar |  | Telephone country code |
| `adr_tel_bolge_kodu` | nvarchar |  | Telephone area code |
| `adr_tel_no1` | nvarchar |  | First telephone number |
| `adr_tel_no2` | nvarchar |  | Second telephone number |
| `adr_tel_faxno` | nvarchar |  | Fax number |
| `adr_tel_modem` | nvarchar |  | Modem telephone number |
| `adr_yon_kodu` | nvarchar |  | Route or direction code for the address |
| `adr_uzaklik_kodu` | smallint |  | Distance information |
| `adr_temsilci_kodu` | nvarchar |  | Code of the representative in charge of this address |
| `adr_ziyarethaftasi` | tinyint |  | Week of the visit |
| `adr_ziyaretgunu` | float |  | Day of the visit |
| `adr_gps_enlem` | float |  | Latitude of the address |
| `adr_gps_boylam` | float |  | Longitude of the address |
| `adr_efatura_alias` | nvarchar |  | E-invoice mailbox alias of this address |
| `adr_eirsaliye_alias` | nvarchar |  | E-delivery note mailbox alias of this address |
| `adr_ozel_not` | nvarchar |  | Special note for the address |
| `adr_iptal` | bit |  | 1 if the record is canceled |
| `adr_create_user` | smallint |  | Number of the user who created the record |
| `adr_create_date` | datetime |  | Date and time the record was created |
| `adr_lastup_user` | smallint |  | Number of the user who last changed the record |
| `adr_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `adr_cari_kod` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = adr_cari_kod |
| `adr_temsilci_kodu` | [`CARI_PERSONEL_TANIMLARI`](#cari_personel_tanimlari) | cari_per_kod = adr_temsilci_kodu |

## CARI_HESAP_YETKILILERI

Contact persons of accounts and their contact details

**Primary key:** `mye_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mye_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `mye_RECno` instead |
| `mye_cari_kod` | nvarchar |  | Account the contact person belongs to |
| `mye_adres_no` | int |  | Sequence number of the contact person's address |
| `mye_isim` | nvarchar |  | First name |
| `mye_soyisim` | nvarchar |  | Last name |
| `mye_dogum_tarihi` | datetime |  | Date of birth |
| `mye_evlilik_tarihi` | datetime |  | Wedding date |
| `mye_is_telno` | nvarchar |  | Work telephone |
| `mye_dahili_telno` | nvarchar |  | Extension number |
| `mye_email_adres` | nvarchar |  | E-mail address |
| `mye_cep_telno` | nvarchar |  | Mobile phone |
| `mye_ev_telno` | nvarchar |  | Home telephone |
| `mye_KEP_adresi` | nvarchar |  | Registered e-mail (KEP) address |
| `mye_unvan` | tinyint |  | Title, stored as a code * |
| `mye_tc_kimlikno` | nvarchar |  | Turkish national ID number; personal data |
| `mye_dogum_yeri` | nvarchar |  | Place of birth |
| `mye_hitap` | tinyint |  | Form of address * |
| `mye_vergi_dairesi` | nvarchar |  | Tax office |
| `mye_vergi_kimlikno` | nvarchar |  | Tax ID number |
| `mye_mutabakat_yetkilisi_fl` | bit |  | 1 if the person handles reconciliations |
| `mye_sosyal_linkedin` | nvarchar |  | LinkedIn address |
| `mye_sosyal_webadresi` | nvarchar |  | Web address |
| `mye_iptal` | bit |  | 1 if the record is canceled |
| `mye_create_user` | smallint |  | Number of the user who created the record |
| `mye_create_date` | datetime |  | Date and time the record was created |
| `mye_lastup_user` | smallint |  | Number of the user who last changed the record |
| `mye_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mye_cari_kod` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = mye_cari_kod |

## CARI_PERSONEL_TANIMLARI

Cards of sales representatives, buyers and similar account staff

> This table is not for payroll employees. Payroll cards are in the `PERSONELLER` table.

**Primary key:** `cari_per_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cari_per_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `cari_per_RECno` instead |
| `cari_per_kod` | nvarchar |  | Staff code; salesperson and representative fields refer to it |
| `cari_per_adi` | nvarchar |  | First name |
| `cari_per_soyadi` | nvarchar |  | Last name |
| `cari_per_tip` | tinyint |  | Type of staff member (salesperson, buyer, collector, etc.) |
| `cari_per_doviz_cinsi` | tinyint |  | Currency |
| `cari_per_muhkod0` | nvarchar |  | G/L account code 0 |
| `cari_per_muhkod1` | nvarchar |  | G/L account code 1 |
| `cari_per_muhkod2` | nvarchar |  | G/L account code 2 |
| `cari_per_muhkod3` | nvarchar |  | G/L account code 3 |
| `cari_per_muhkod4` | nvarchar |  | G/L account code 4 |
| `cari_per_banka_tcmb_kod` | nvarchar |  | Bank code |
| `cari_per_banka_tcmb_subekod` | nvarchar |  | Bank branch code |
| `cari_per_banka_hesapno` | nvarchar |  | Bank account number |
| `cari_per_prim_adet` | float |  | Quantity criterion in the commission calculation |
| `cari_per_prim_yuzde` | float |  | Commission percentage |
| `cari_per_prim_carpani` | float |  | Commission multiplier |
| `cari_per_basmprimcirotav1` | float |  | Sales turnover for the first commission tier |
| `cari_per_basmprimyuz1` | float |  | Commission percentage of the first tier |
| `cari_per_basmprimcirotav2` | float |  | Sales turnover for the second commission tier |
| `cari_per_basmprimyuz2` | float |  | Commission percentage of the second tier |
| `cari_per_kasiyerkodu` | nvarchar |  | Cashier code |
| `cari_per_kasiyersifresi` | nvarchar |  | Cashier password; must not be included in reports |
| `cari_per_kasiyerAmiri` | nvarchar |  | Head cashier the person reports to |
| `cari_per_userno` | int |  | Number of the program user linked to the person |
| `cari_per_depono` | int |  | Warehouse the person is assigned to |
| `cari_per_cepno` | nvarchar |  | Mobile phone |
| `cari_per_mail` | nvarchar |  | E-mail address |
| `cari_per_TcKimlikNo` | nvarchar |  | Turkish national ID number; personal data |
| `cari_per_basmprimcirotav3` | float |  | Sales turnover for commission tier 3 |
| `cari_per_basmprimcirotav4` | float |  | Sales turnover for commission tier 4 |
| `cari_per_basmprimcirotav5` | float |  | Sales turnover for commission tier 5 |
| `cari_per_basmprimyuz3` | float |  | Commission percentage of tier 3 |
| `cari_per_basmprimyuz4` | float |  | Commission percentage of tier 4 |
| `cari_per_basmprimyuz5` | float |  | Commission percentage of tier 5 |
| `cari_per_banka_swiftkodu` | nvarchar |  | SWIFT code of the bank |
| `cari_per_banka_tcmb_ilkod` | nvarchar |  | Province code of the bank branch |
| `cari_per_kasiyerfirmaid` | nvarchar |  | Cashier's number within the company |
| `cari_per_iptal` | bit |  | 1 if the record is canceled |
| `cari_per_create_user` | smallint |  | Number of the user who created the record |
| `cari_per_create_date` | datetime |  | Date and time the record was created |
| `cari_per_lastup_user` | smallint |  | Number of the user who last changed the record |
| `cari_per_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cari_per_userno` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = cari_per_userno |
| `cari_per_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = cari_per_depono |

## CARI_HESAP_GRUPLARI

Account group definitions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `crg_kod` | nvarchar |  | Group code |
| `crg_isim` | nvarchar |  | Group name |
| `crg_muhasebe_kodu` | nvarchar |  | G/L code of the group |
| `crg_iptal` | bit |  | 1 if the record is canceled |
| `crg_create_user` | smallint |  | Number of the user who created the record |
| `crg_create_date` | datetime |  | Date and time the record was created |
| `crg_lastup_user` | smallint |  | Number of the user who last changed the record |
| `crg_lastup_date` | datetime |  | Date and time of the last change |

## CARI_HESAP_BOLGELERI

Account region definitions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bol_kod` | nvarchar |  | Region code |
| `bol_ismi` | nvarchar |  | Region name |

## CARI_HESAP_TEMINATLARI

Collateral received from or given to accounts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ct_carikodu` | nvarchar |  | Account the collateral belongs to |
| `ct_tutari` | float |  | Collateral amount |
| `ct_vade` | datetime |  | Expiry date of the collateral |
| `ct_DovizCinsi` | tinyint |  | Currency of the collateral |
| `ct_icerigi` | tinyint |  | Kind of collateral * |
| `ct_GirisTarihi` | datetime |  | Date the collateral was received |
| `ct_GecerliFirma` | int |  | Company the collateral is valid for |
| `ct_srmrkkodu` | nvarchar |  | Responsibility center code |
| `ct_bgevrakno_seri` | nvarchar |  | Series of the linked document |
| `ct_bgevrakno_sira` | int |  | Sequence number of the linked document |
| `ct_iptal` | bit |  | 1 if the record is canceled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ct_carikodu` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = ct_carikodu |

## ADAY_CARI_HESAPLAR

Prospects that do not have an account card yet

**Primary key:** `adaycr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `adaycr_Guid` | uniqueidentifier |  | Record key (v16 and later); in v15 it is `adaycr_RECno` instead |
| `adaycr_kod` | nvarchar |  | Prospect code |
| `adaycr_unvan1` | nvarchar |  | First line of the company name |
| `adaycr_unvan2` | nvarchar |  | Second line of the company name |
| `adaycr_adr1_cadde` | nvarchar |  | Street (cadde) |
| `adaycr_adr1_mahalle` | nvarchar |  | Neighborhood |
| `adaycr_adr1_sokak` | nvarchar |  | Side street (sokak) |
| `adaycr_adr1_Semt` | nvarchar |  | Quarter |
| `adaycr_adr1_ilce` | nvarchar |  | District |
| `adaycr_adr1_il` | nvarchar |  | Province |
| `adaycr_adr1_ulke` | nvarchar |  | Country |
| `adaycr_adr1_posta_kodu` | nvarchar |  | Postal code |
| `adaycr_sektor_kodu` | nvarchar |  | Sector code |
| `adaycr_bolge_kodu` | nvarchar |  | Region code |
| `adaycr_grup_kodu` | nvarchar |  | Group code |
| `adaycr_temsilci_kodu` | nvarchar |  | Code of the representative in charge |
| `adaycr_wwwadresi` | nvarchar |  | Website |
| `adaycr_EMail` | nvarchar |  | E-mail address |
| `adaycr_adr1_tel_no1` | nvarchar |  | First telephone number |
| `adaycr_adr1_Apt_No` | nvarchar |  | Building number of the first address |
| `adaycr_adr1_Daire_No` | nvarchar |  | Door number of the first address |
| `adaycr_adr2_cadde` | nvarchar |  | Street of the second address |
| `adaycr_adr2_ilce` | nvarchar |  | District of the second address |
| `adaycr_adr2_il` | nvarchar |  | Province of the second address |
| `adaycr_adr2_tel_no1` | nvarchar |  | Telephone of the second address |
| `adaycr_yetkili1_isim` | nvarchar |  | Name of the first contact person |
| `adaycr_iptal` | bit |  | 1 if the record is canceled |
| `adaycr_create_user` | smallint |  | Number of the user who created the record |
| `adaycr_create_date` | datetime |  | Date and time the record was created |
| `adaycr_lastup_user` | smallint |  | Number of the user who last changed the record |
| `adaycr_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `adaycr_temsilci_kodu` | [`CARI_PERSONEL_TANIMLARI`](#cari_personel_tanimlari) | cari_per_kod = adaycr_temsilci_kodu |
| `adaycr_grup_kodu` | [`CARI_HESAP_GRUPLARI`](#cari_hesap_gruplari) | crg_kod = adaycr_grup_kodu |
| `adaycr_bolge_kodu` | [`CARI_HESAP_BOLGELERI`](#cari_hesap_bolgeleri) | bol_kod = adaycr_bolge_kodu |

## CARI_HESAP_SOZLESMELERI

Contracts made with accounts

**Primary key:** `csoz_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `csoz_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `csoz_sozlesmekodu` | nvarchar |  | Agreement code |
| `csoz_sozlesmeaciklamasi` | nvarchar |  | Agreement description |
| `csoz_baglicarikod` | nvarchar |  | Account the contract belongs to |
| `csoz_sozlesmebaslamatarihi` | datetime |  | Agreement start date |
| `csoz_sozlesmebitistarihi` | datetime |  | Agreement end date |
| `csoz_sozlesmeuygulama` | tinyint |  | How the contract is applied * |
| `csoz_iptal` | bit |  | 1 if the record is canceled |
| `csoz_create_user` | smallint |  | Number of the user who created the record |
| `csoz_create_date` | datetime |  | Date and time the record was created |
| `csoz_lastup_user` | smallint |  | Number of the user who last changed the record |
| `csoz_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `csoz_baglicarikod` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = csoz_baglicarikod |

## CARI_HESAP_TASIT_PLAKALARI

Vehicle license plates of accounts

**Primary key:** `plk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `plk_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `plk_kod` | nvarchar |  | License plate |
| `plk_arac` | nvarchar |  | Vehicle description |
| `plk_musterikodu` | nvarchar |  | Account that owns the vehicle |
| `plk_iptal` | bit |  | 1 if the record is canceled |
| `plk_create_user` | smallint |  | Number of the user who created the record |
| `plk_create_date` | datetime |  | Date and time the record was created |
| `plk_lastup_user` | smallint |  | Number of the user who last changed the record |
| `plk_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `plk_musterikodu` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = plk_musterikodu |

## CARI_MUSTAHSIL_TANIMLARI

Additional information for producer (müstahsil) accounts

> ID and insurance data is personal data; put it in a report only when needed.

**Primary key:** `Cm_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Cm_Guid` | uniqueidentifier |  | Record key (v16 and later) |
| `Cm_carikodu` | nvarchar |  | Account code of the producer |
| `Cm_Bagkurlu` | bit |  | 1 if the producer is insured with Bag-Kur (social security for the self-employed) |
| `Cm_BagkurBasTar` | datetime |  | Bag-Kur start date |
| `Cm_BagkurBitTar` | datetime |  | Bag-Kur end date |
| `Cm_BagkurNo` | nvarchar |  | Bag-Kur number |
| `Cm_BabaAdi` | nvarchar |  | Father's name |
| `Cm_DogumYer` | nvarchar |  | Place of birth |
| `Cm_DogumTar` | datetime |  | Date of birth |
| `Cm_SosGuvDurumu` | nvarchar |  | Social security status |
| `Cm_Donum` | float |  | Size of the cultivated land in decares * |
| `Cm_CuzdanNo` | nvarchar |  | Number of the producer's booklet * |
| `Cm_FabrikaKodu` | nvarchar |  | Factory code |
| `Cm_FabrikaAdi` | nvarchar |  | Factory name |
| `Cm_RuhsatNo` | nvarchar |  | Permit number |
| `Cm_BelgeNo` | nvarchar |  | Document number |
| `Cm_GecerlilikTarihi` | datetime |  | Date until which the document is valid |
| `Cm_ZiraatOdasi` | nvarchar |  | Chamber of agriculture of the producer |
| `Cm_TCKimlikNo` | nvarchar |  | Turkish national ID number |
| `Cm_Kooperatif` | nvarchar |  | Cooperative the producer belongs to |
| `Cm_UrunBirligi` | nvarchar |  | Producers' union the producer belongs to |
| `Cm_HastaliktanAriBelgesi` | bit |  | 1 if the producer has a disease-free farm certificate |
| `Cm_ABSertifikasi` | bit |  | 1 if the producer has an EU certificate |
| `Cm_DamizlikPrimi` | bit |  | 1 if the producer gets the breeding stock premium |
| `Cm_TesvikAliyor` | bit |  | 1 if the producer gets incentives |
| `Cm_MuafiyetBaslangic` | datetime |  | Start date of the exemption |
| `Cm_MuafiyetBitis` | datetime |  | End date of the exemption |
| `Cm_iptal` | bit |  | 1 if the record is canceled |
| `Cm_create_user` | smallint |  | Number of the user who created the record |
| `Cm_create_date` | datetime |  | Date and time the record was created |
| `Cm_lastup_user` | smallint |  | Number of the user who last changed the record |
| `Cm_lastup_date` | datetime |  | Date and time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Cm_carikodu` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = Cm_carikodu |
