# Additional Accounting, Tax and IFRS Tables

[← Home](../README.md) · [Türkçe](../../moduller/19-muhasebe-vergi-ve-ufrs-ek.md) · 37 tables

| Table | Description |
|---|---|
| [`MUHASEBE_HESAP_BUTCESI`](#muhasebe_hesap_butcesi) | Budgets of ledger accounts |
| [`BUTCE_MASTER`](#butce_master) | Budget headers |
| [`BUTCE_DETAY`](#butce_detay) | Budget lines |
| [`HESAP_MERKEZ_ANAHTAR_TANIMLARI`](#hesap_merkez_anahtar_tanimlari) | Keys for distributing accounts to centers |
| [`CARI_DAGITIM_ANAHTARLARI`](#cari_dagitim_anahtarlari) | Account distribution keys |
| [`GELIR_GIDER_TANIMLARI`](#gelir_gider_tanimlari) | Income and expense definitions |
| [`HIZMET_MASRAF_SINIFLARI`](#hizmet_masraf_siniflari) | Service and expense classes |
| [`OZEL_MAHSUP_TANIMLARI`](#ozel_mahsup_tanimlari) | Special journal voucher definitions |
| [`OZEL_MAHSUP_DETAY_TANIMLARI`](#ozel_mahsup_detay_tanimlari) | Lines of special journal voucher definitions |
| [`OZEL_MATRAH_TANIMLARI`](#ozel_matrah_tanimlari) | VAT special base definitions |
| [`ISTISNA_TANIMLARI`](#istisna_tanimlari) | Tax exemptions |
| [`VERGI_FON_TANIMLARI`](#vergi_fon_tanimlari) | Tax and fund definitions |
| [`VERGI_MUHASEBE_KODLARI`](#vergi_muhasebe_kodlari) | Ledger account codes of taxes |
| [`MUHTASAR_GRUPLARI`](#muhtasar_gruplari) | Withholding tax return groups |
| [`YASAL_PARAMETRELER`](#yasal_parametreler) | Legal parameters |
| [`FAYDALI_OMUR_KODLARI`](#faydali_omur_kodlari) | Useful life codes of fixed assets |
| [`ATIK_MUHASEBE_GRUPLARI`](#atik_muhasebe_gruplari) | Waste accounting groups |
| [`ICRA_DAIRELERI`](#icra_daireleri) | Enforcement offices |
| [`FIRMA_MALIYIL_ISLETME_TANIMLARI`](#firma_maliyil_isletme_tanimlari) | Business ledger definitions of the fiscal year |
| [`ISLETME_HAREKET_DETAYI`](#isletme_hareket_detayi) | Details of business ledger transactions |
| [`IHRACAAT_KREDILERI`](#ihracaat_kredileri) | Export loans |
| [`HIZMET_ALIS_SOZLESMELERI`](#hizmet_alis_sozlesmeleri) | Service purchase contracts |
| [`YATIRIM_TESVIK_DETAYLARI`](#yatirim_tesvik_detaylari) | Investment incentive certificate details |
| [`TASARRUF_TESVIK_OZETLERI`](#tasarruf_tesvik_ozetleri) | Savings incentive summaries |
| [`MIZAN`](#mizan) | Trial balance records |
| [`KONSMIZAN`](#konsmizan) | Consolidated trial balance records |
| [`ENFMIZAN`](#enfmizan) | Inflation adjustment trial balance |
| [`UFRS_FISLERI`](#ufrs_fisleri) | IFRS vouchers |
| [`UFRS_SOZLESMELERI`](#ufrs_sozlesmeleri) | Contracts under IFRS |
| [`UFRS_CARI_HAREKET_DEGERLERI`](#ufrs_cari_hareket_degerleri) | IFRS values of account transactions |
| [`UFRS_STOK_HAREKET_DEGERLERI`](#ufrs_stok_hareket_degerleri) | IFRS values of stock transactions |
| [`UFRS_STOK_DEGER_DUSUKLUGU`](#ufrs_stok_deger_dusuklugu) | IFRS inventory impairment records |
| [`DAGITIM_KONTROL`](#dagitim_kontrol) | Result lines of the expense allocation |
| [`ENF600DETAY`](#enf600detay) | Inflation adjustment: detail of the income accounts |
| [`ENFCARDETAY`](#enfcardetay) | Inflation adjustment: detail of the current period movements |
| [`ENFDVRDETAY`](#enfdvrdetay) | Inflation adjustment: detail of the amounts carried forward |
| [`FIRMA_SERBEST_HAREKET`](#firma_serbest_hareket) | Self-employment receipt movements |

## MUHASEBE_HESAP_BUTCESI

Budgets of ledger accounts

**Primary key:** `hesbut_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hesbut_Guid` | uniqueidentifier |  | Key of the record |
| `hesbut_HesapKodu` | nvarchar |  | Account code |
| `hesbut_FirmaNo` | int |  | Company number |
| `hesbut_MaliYil` | int |  | Fiscal year |
| `hesbut_Donemler1` | float |  | Budget amount of period 1 |
| `hesbut_Donemler2` | float |  | Budget amount of period 2 |
| `hesbut_Donemler3` | float |  | Budget amount of period 3 |
| `hesbut_Donemler4` | float |  | Budget amount of period 4 |
| `hesbut_Donemler5` | float |  | Budget amount of period 5 |
| `hesbut_Donemler6` | float |  | Budget amount of period 6 |
| `hesbut_Donemler7` | float |  | Budget amount of period 7 |
| `hesbut_Donemler8` | float |  | Budget amount of period 8 |
| `hesbut_Donemler9` | float |  | Budget amount of period 9 |
| `hesbut_Donemler10` | float |  | Budget amount of period 10 |
| `hesbut_Donemler11` | float |  | Budget amount of period 11 |
| `hesbut_Donemler12` | float |  | Budget amount of period 12 |
| `hesbut_SrmKodu` | nvarchar |  | Responsibility center code |
| `hesbut_projekodu` | nvarchar |  | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hesbut_HesapKodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = hesbut_HesapKodu |
| `hesbut_FirmaNo` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = hesbut_FirmaNo |
| `hesbut_SrmKodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = hesbut_SrmKodu |
| `hesbut_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = hesbut_projekodu |

## BUTCE_MASTER

Budget headers

**Primary key:** `bm_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bm_Guid` | uniqueidentifier |  | Key of the record |
| `bm_butcekodu` | nvarchar |  | Budget code |
| `bm_butceadi` | nvarchar |  | Budget name |
| `bm_firmano` | int |  | Company number |
| `bm_butcetipi` | tinyint |  | Budget type |
| `bm_stok_detayi` | tinyint |  | Item detail |
| `bm_hizmet_detayi` | tinyint |  | Service detail |
| `bm_masraf_detayi` | tinyint |  | Expense detail |
| `bm_cari_detayi` | tinyint |  | Account detail |
| `bm_sorumlu_detayi` | tinyint |  | Responsible person detail |
| `bm_depo_detayi` | tinyint |  | Warehouse detail |
| `bm_sormrk_detayi` | tinyint |  | Responsibility center detail |
| `bm_proje_detayi` | tinyint |  | Project detail |
| `bm_donem_tipi` | tinyint |  | Period type |
| `bm_deger_detayi1` | tinyint |  | Type of value 1 |
| `bm_deger_detayi2` | tinyint |  | Type of value 2 |
| `bm_deger_detayi3` | tinyint |  | Type of value 3 |
| `bm_deger_detayi4` | tinyint |  | Type of value 4 |
| `bm_deger_detayi5` | tinyint |  | Type of value 5 |
| `bm_MaxTanimliDonem` | tinyint |  | Highest number of defined periods |
| `bm_Donem1_adi` | nvarchar |  | Name of period 1 |
| `bm_Donem2_adi` | nvarchar |  | Name of period 2 |
| `bm_Donem3_adi` | nvarchar |  | Name of period 3 |
| `bm_Donem4_adi` | nvarchar |  | Name of period 4 |
| `bm_Donem5_adi` | nvarchar |  | Name of period 5 |
| `bm_Donem6_adi` | nvarchar |  | Name of period 6 |
| `bm_Donem7_adi` | nvarchar |  | Name of period 7 |
| `bm_Donem8_adi` | nvarchar |  | Name of period 8 |
| `bm_Donem9_adi` | nvarchar |  | Name of period 9 |
| `bm_Donem10_adi` | nvarchar |  | Name of period 10 |
| `bm_Donem11_adi` | nvarchar |  | Name of period 11 |
| `bm_Donem12_adi` | nvarchar |  | Name of period 12 |
| `bm_Donem13_adi` | nvarchar |  | Name of period 13 |
| `bm_Donem14_adi` | nvarchar |  | Name of period 14 |
| `bm_Donem15_adi` | nvarchar |  | Name of period 15 |
| `bm_Donem16_adi` | nvarchar |  | Name of period 16 |
| `bm_Donem1_bas` | datetime |  | Start of period 1 |
| `bm_Donem2_bas` | datetime |  | Start of period 2 |
| `bm_Donem3_bas` | datetime |  | Start of period 3 |
| `bm_Donem4_bas` | datetime |  | Start of period 4 |
| `bm_Donem5_bas` | datetime |  | Start of period 5 |
| `bm_Donem6_bas` | datetime |  | Start of period 6 |
| `bm_Donem7_bas` | datetime |  | Start of period 7 |
| `bm_Donem8_bas` | datetime |  | Start of period 8 |
| `bm_Donem9_bas` | datetime |  | Start of period 9 |
| `bm_Donem10_bas` | datetime |  | Start of period 10 |
| `bm_Donem11_bas` | datetime |  | Start of period 11 |
| `bm_Donem12_bas` | datetime |  | Start of period 12 |
| `bm_Donem13_bas` | datetime |  | Start of period 13 |
| `bm_Donem14_bas` | datetime |  | Start of period 14 |
| `bm_Donem15_bas` | datetime |  | Start of period 15 |
| `bm_Donem16_bas` | datetime |  | Start of period 16 |
| `bm_Donem1_bit` | datetime |  | End of period 1 |
| `bm_Donem2_bit` | datetime |  | End of period 2 |
| `bm_Donem3_bit` | datetime |  | End of period 3 |
| `bm_Donem4_bit` | datetime |  | End of period 4 |
| `bm_Donem5_bit` | datetime |  | End of period 5 |
| `bm_Donem6_bit` | datetime |  | End of period 6 |
| `bm_Donem7_bit` | datetime |  | End of period 7 |
| `bm_Donem8_bit` | datetime |  | End of period 8 |
| `bm_Donem9_bit` | datetime |  | End of period 9 |
| `bm_Donem10_bit` | datetime |  | End of period 10 |
| `bm_Donem11_bit` | datetime |  | End of period 11 |
| `bm_Donem12_bit` | datetime |  | End of period 12 |
| `bm_Donem13_bit` | datetime |  | End of period 13 |
| `bm_Donem14_bit` | datetime |  | End of period 14 |
| `bm_Donem15_bit` | datetime |  | End of period 15 |
| `bm_Donem16_bit` | datetime |  | End of period 16 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bm_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = bm_firmano |

## BUTCE_DETAY

Budget lines

**Primary key:** `bd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bd_Guid` | uniqueidentifier |  | Key of the record |
| `bd_butcekodu` | nvarchar |  | Budget code |
| `bd_stok_hizmet` | tinyint |  | Whether it is an item or a service |
| `bd_sh_detay_kodu` | nvarchar |  | Item or service detail code |
| `bd_masraf_detay_kodu` | nvarchar |  | Expense detail code |
| `bd_cari_detay_kodu` | nvarchar |  | Account detail code |
| `bd_sorumlu_detay_kodu` | nvarchar |  | Responsible person detail code |
| `bd_depo_detay_kodu` | nvarchar |  | Warehouse detail code |
| `bd_sormrk_detay_kodu` | nvarchar |  | Responsibility center detail code |
| `bd_proje_detay_kodu` | nvarchar |  | Project detail code |
| `bd_donem` | nvarchar |  | Period |
| `bd_deger_hedef1` | float |  | Target value 1 |
| `bd_deger_hedef2` | float |  | Target value 2 |
| `bd_deger_hedef3` | float |  | Target value 3 |
| `bd_deger_hedef4` | float |  | Target value 4 |
| `bd_deger_hedef5` | float |  | Target value 5 |
| `bd_deger_durum1` | float |  | Actual value 1 |
| `bd_deger_durum2` | float |  | Actual value 2 |
| `bd_deger_durum3` | float |  | Actual value 3 |
| `bd_deger_durum4` | float |  | Actual value 4 |
| `bd_deger_durum5` | float |  | Actual value 5 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bd_butcekodu` | [`BUTCE_MASTER`](#butce_master) | bm_butcekodu = bd_butcekodu |

## HESAP_MERKEZ_ANAHTAR_TANIMLARI

Keys for distributing accounts to centers

**Primary key:** `hma_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hma_Guid` | uniqueidentifier |  | Key of the record |
| `hma_hesap_kodu` | nvarchar |  | Account code |
| `hma_sor_merk_kodu` | nvarchar |  | Responsibility center code |
| `hma_dag_anah_kodu` | nvarchar |  | Distribution key code |
| `hma_maliyet_dagitim_sekli` | tinyint |  | Cost allocation method |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `hma_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = hma_hesap_kodu |
| `hma_sor_merk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = hma_sor_merk_kodu |
| `hma_dag_anah_kodu` | [`DAGITIM_ANAHTARI_TANIMLARI`](15-diger-tablolar.md#dagitim_anahtari_tanimlari) | dan_kod = hma_dag_anah_kodu |

## CARI_DAGITIM_ANAHTARLARI

Account distribution keys

**Primary key:** `cdaganah_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cdaganah_Guid` | uniqueidentifier |  | Key of the record |
| `cdaganah_kod` | nvarchar |  | Code |
| `cdaganah_gecerliliktarihi` | datetime |  | Expiry date of validity |
| `cdaganah_satirno` | int |  | Line number |
| `cdaganah_ismi` | nvarchar |  | Name |
| `cdaganah_hesapkodu` | nvarchar |  | Account code |
| `cdaganah_proje` | nvarchar |  | Project |
| `cdaganah_srmmrk` | nvarchar |  | Responsibility center code |
| `cdaganah_puan` | float |  | Points |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `cdaganah_hesapkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = cdaganah_hesapkodu |
| `cdaganah_proje` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = cdaganah_proje |
| `cdaganah_srmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = cdaganah_srmmrk |

## GELIR_GIDER_TANIMLARI

Income and expense definitions

**Primary key:** `ggt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ggt_Guid` | uniqueidentifier |  | Key of the record |
| `ggt_hesap_kod` | nvarchar |  | Account code |
| `ggt_srm_kod` | nvarchar |  | Responsibility center code |
| `ggt_borc` | float |  | Debit amount |
| `ggt_alacak` | float |  | Credit amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ggt_hesap_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = ggt_hesap_kod |
| `ggt_srm_kod` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = ggt_srm_kod |

## HIZMET_MASRAF_SINIFLARI

Service and expense classes

**Primary key:** `hmsnf_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hmsnf_Guid` | uniqueidentifier |  | Key of the record |
| `hmsnf_kod` | nvarchar |  | Code |
| `hmsnf_ismi` | nvarchar |  | Name |

## OZEL_MAHSUP_TANIMLARI

Special journal voucher definitions

**Primary key:** `mh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mh_Guid` | uniqueidentifier |  | Key of the record |
| `mh_OzMahkodu` | nvarchar |  | Special offset voucher code |
| `mh_OzMahAciklama` | nvarchar |  | Special offset voucher description |
| `mh_TakTarih` | datetime |  | Start date of the calendar |
| `mh_Takvim_1` | tinyint |  | Setting for day 1 of the year (fields numbered 1 to 366) |
| `mh_ozmhuyar` | bit |  | 1 if a reminder is given for the special voucher |

## OZEL_MAHSUP_DETAY_TANIMLARI

Lines of special journal voucher definitions

**Primary key:** `mp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mp_Guid` | uniqueidentifier |  | Key of the record |
| `mp_OzMahKodu` | nvarchar |  | Special offset voucher code |
| `mp_HesKodu` | nvarchar |  | Account code |
| `mp_SatirNo` | int |  | Line number |
| `mp_Aciklama` | nvarchar |  | Description |
| `mp_MahIslTip` | tinyint |  | Offset voucher transaction type |
| `mp_Borc` | float |  | Debit amount |
| `mp_Alacak` | float |  | Credit amount |
| `mp_SrmMrkzKodu` | nvarchar |  | Responsibility center code |
| `mp_ProjeKodu` | nvarchar |  | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mp_OzMahKodu` | [`OZEL_MAHSUP_TANIMLARI`](#ozel_mahsup_tanimlari) | mh_OzMahkodu = mp_OzMahKodu |
| `mp_HesKodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = mp_HesKodu |
| `mp_SrmMrkzKodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = mp_SrmMrkzKodu |
| `mp_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = mp_ProjeKodu |

## OZEL_MATRAH_TANIMLARI

VAT special base definitions

**Primary key:** `ozm_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ozm_Guid` | uniqueidentifier |  | Key of the record |
| `ozm_kod` | nvarchar |  | Code |
| `ozm_aciklama` | nvarchar |  | Description |

## ISTISNA_TANIMLARI

Tax exemptions

**Primary key:** `ist_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ist_Guid` | uniqueidentifier |  | Key of the record |
| `ist_kod` | nvarchar |  | Code |
| `ist_aciklama` | nvarchar |  | Description |
| `ist_tipi` | tinyint |  | Type |

## VERGI_FON_TANIMLARI

Tax and fund definitions

**Primary key:** `vf_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `vf_Guid` | uniqueidentifier |  | Key of the record |
| `vf_firma_no` | int |  | Company number |
| `vf_sira_no` | smallint |  | Sequence number |
| `vf_kodu` | nvarchar |  | Code |
| `vf_uzun_adi` | nvarchar |  | Long name |
| `vf_kisa_adi` | nvarchar |  | Short name |
| `vf_giris_masraf_kodu` | nvarchar |  | Entry expense code |
| `vf_giris_muh_kodu` | nvarchar |  | Entry ledger code |
| `vf_cikis_muh_kodu` | nvarchar |  | Exit ledger code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `vf_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = vf_firma_no |
| `vf_giris_masraf_kodu` | [`MASRAF_HESAPLARI`](10-hizmet-masraf-demirbas.md#masraf_hesaplari) | his_kod = vf_giris_masraf_kodu |
| `vf_giris_muh_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = vf_giris_muh_kodu |
| `vf_cikis_muh_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = vf_cikis_muh_kodu |

## VERGI_MUHASEBE_KODLARI

Ledger account codes of taxes

**Primary key:** `vmk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `vmk_Guid` | uniqueidentifier |  | Key of the record |
| `vmk_firmano` | int |  | Company number |
| `vmk_maliyil` | int |  | Fiscal year |
| `vmk_kayitID` | int |  | Key of the blocked record |
| `vmk_hesaplanankdvmuhkodu` | nvarchar |  | Ledger code of output VAT |
| `vmk_indirilenkdvmuhkodu` | nvarchar |  | Ledger code of input VAT |
| `vmk_satisiadekdvmuhkodu` | nvarchar |  | Ledger code of VAT on sales returns |
| `vmk_alisiadekdvmuhkodu` | nvarchar |  | Ledger code of VAT on purchase returns |
| `vmk_indirilenkdvtevmuhkodu` | nvarchar |  | Ledger code of input VAT with withholding |
| `vmk_odenecekkdvmuhkodu` | nvarchar |  | Ledger code of VAT payable |
| `vmk_ilaveedilecekkdvmuhkodu` | nvarchar |  | Ledger code of VAT to be added |
| `vmk_ihrackarskdvmuhkodu` | nvarchar |  | Ledger code of VAT on export-registered sales |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `vmk_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = vmk_firmano |
| `vmk_hesaplanankdvmuhkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = vmk_hesaplanankdvmuhkodu |
| `vmk_indirilenkdvmuhkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = vmk_indirilenkdvmuhkodu |
| `vmk_odenecekkdvmuhkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = vmk_odenecekkdvmuhkodu |

## MUHTASAR_GRUPLARI

Withholding tax return groups

**Primary key:** `mg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mg_Guid` | uniqueidentifier |  | Key of the record |
| `mg_kodu` | nvarchar |  | Code |
| `mg_aciklama` | nvarchar |  | Description |
| `mg_isletme_fl` | bit |  | 1 if used in the business ledger |
| `mg_uygulamasekli` | tinyint |  | How it is applied |
| `mg_vergidairesi` | nvarchar |  | Tax office |
| `mg_Muh_gv_tesvik` | tinyint |  | Income tax incentive |
| `mg_MuhTurKodu1` | int |  | Code of tax type 1 (fields numbered 1 to 40) |
| `mg_MuhKodlari1` | nvarchar |  | Ledger code of tax type 1 (fields numbered 1 to 40) |
| `mg_MuhOranlari1` | float |  | Rate of tax type 1 (fields numbered 1 to 40) |
| `mg_EvrakOku` | bit |  | 1 if documents are read |
| `mg_TahsilatMuhKodlari1` | nvarchar |  | Collection ledger code 1 |
| `mg_TahsilatMuhKodlari2` | nvarchar |  | Collection ledger code 2 |
| `mg_TahsilatMuhKodlari3` | nvarchar |  | Collection ledger code 3 |
| `mg_TahsilatMuhKodlari4` | nvarchar |  | Collection ledger code 4 |
| `mg_TahsilatMuhKodlari5` | nvarchar |  | Collection ledger code 5 |
| `mg_faaliyettipi` | tinyint |  | Activity type |
| `mg_yurticihasilat` | float |  | Domestic revenue |
| `mg_yurtdisihasilat` | float |  | Foreign revenue |

## YASAL_PARAMETRELER

Legal parameters

**Primary key:** `ysl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ysl_Guid` | uniqueidentifier |  | Key of the record |
| `ysl_gunluk_cal_saati` | float |  | Daily working hours |
| `ysl_ver_muaf_cocuk_adedi` | smallint |  | Number of children exempt from tax |
| `ysl_cocuk_yard_muafiyeti` | float |  | Child allowance exemption |
| `ysl_kazanc_aciklamasi1` | nvarchar |  | Name of earning 1 |
| `ysl_kazanc_aciklamasi2` | nvarchar |  | Name of earning 2 |
| `ysl_kazanc_aciklamasi3` | nvarchar |  | Name of earning 3 |
| `ysl_kazanc_aciklamasi4` | nvarchar |  | Name of earning 4 |
| `ysl_kazanc_aciklamasi5` | nvarchar |  | Name of earning 5 |
| `ysl_kazanc_aciklamasi6` | nvarchar |  | Name of earning 6 |
| `ysl_ek_kazanc_aciklamasi1` | nvarchar |  | Name of additional earning 1 |
| `ysl_ek_kazanc_aciklamasi2` | nvarchar |  | Name of additional earning 2 |
| `ysl_ek_kazanc_aciklamasi3` | nvarchar |  | Name of additional earning 3 |
| `ysl_ek_kazanc_aciklamasi4` | nvarchar |  | Name of additional earning 4 |
| `ysl_ek_kazanc_aciklamasi5` | nvarchar |  | Name of additional earning 5 |
| `ysl_ek_kazanc_aciklamasi6` | nvarchar |  | Name of additional earning 6 |
| `ysl_ek_kazanc_aciklamasi7` | nvarchar |  | Name of additional earning 7 |
| `ysl_ek_kazanc_aciklamasi8` | nvarchar |  | Name of additional earning 8 |
| `ysl_ek_kazanc_aciklamasi9` | nvarchar |  | Name of additional earning 9 |
| `ysl_ek_kazanc_aciklamasi10` | nvarchar |  | Name of additional earning 10 |
| `ysl_ek_kazanc_aciklamasi11` | nvarchar |  | Name of additional earning 11 |
| `ysl_sosyal_yardim_aciklamasi1` | nvarchar |  | Name of social allowance 1 (fields numbered 1 to 32) |
| `ysl_kesinti_aciklamasi1` | nvarchar |  | Name of deduction 1 (fields numbered 1 to 24) |
| `ysl_issizlik_sigortasi_per_payi` | float |  | Employee share of unemployment insurance |
| `ysl_issizlik_sigortasi_isv_payi` | float |  | Employer share of unemployment insurance |
| `ysl_normal_asgari_ucret` | float |  | Normal minimum wage |
| `ysl_yillik_asgari_ucret` | float |  | Annual minimum wage |
| `ysl_kidem_tazminat_tavani` | float |  | Severance compensation ceiling |
| `ysl_normal_matrah_tabani` | float |  | Social security base floor |
| `ysl_normal_matrah_tavani` | float |  | Social security base ceiling |
| `ysl_damga_vergisi_orani` | float |  | Stamp tax rate |
| `ysl_gelirver_gustsinir1` | float |  | Upper limit of income tax bracket 1 |
| `ysl_gelirver_gustsinir2` | float |  | Upper limit of income tax bracket 2 |
| `ysl_gelirver_gustsinir3` | float |  | Upper limit of income tax bracket 3 |
| `ysl_gelirver_gustsinir4` | float |  | Upper limit of income tax bracket 4 |
| `ysl_gelirver_gustsinir5` | float |  | Upper limit of income tax bracket 5 |
| `ysl_gelirver_gustsinir6` | float |  | Upper limit of income tax bracket 6 |
| `ysl_gelirver_gustsinir7` | float |  | Upper limit of income tax bracket 7 |
| `ysl_gelirver_gustsinir8` | float |  | Upper limit of income tax bracket 8 |
| `ysl_gelirver_gelirver1` | float |  | Rate of income tax bracket 1 |
| `ysl_gelirver_gelirver2` | float |  | Rate of income tax bracket 2 |
| `ysl_gelirver_gelirver3` | float |  | Rate of income tax bracket 3 |
| `ysl_gelirver_gelirver4` | float |  | Rate of income tax bracket 4 |
| `ysl_gelirver_gelirver5` | float |  | Rate of income tax bracket 5 |
| `ysl_gelirver_gelirver6` | float |  | Rate of income tax bracket 6 |
| `ysl_gelirver_gelirver7` | float |  | Rate of income tax bracket 7 |
| `ysl_gelirver_gelirver8` | float |  | Rate of income tax bracket 8 |
| `ysl_otobes_baslangic_tarihi` | datetime |  | Automatic pension start date |
| `ysl_otobes_orani` | float |  | Automatic pension rate |
| `ysl_max_icraorani` | float |  | Maximum enforcement deduction rate |
| `ysl_gunluk_yemek_gv_muafiyeti` | float |  | Daily income tax exemption for meals |

## FAYDALI_OMUR_KODLARI

Useful life codes of fixed assets

**Primary key:** `FayOmur_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FayOmur_Guid` | uniqueidentifier |  | Key of the record |
| `FayOmur_kodu` | nvarchar |  | Code |
| `FayOmur_aciklama` | nvarchar |  | Description |
| `FayOmur_aciklama2` | nvarchar |  | Description 2 |
| `FayOmur_aciklama3` | nvarchar |  | Description 3 |
| `FayOmur_aciklama4` | nvarchar |  | Description 4 |
| `FayOmur_aciklama5` | nvarchar |  | Description 5 |
| `FayOmur_aciklama6` | nvarchar |  | Description 6 |
| `FayOmur_aciklama7` | nvarchar |  | Description 7 |
| `FayOmur_aciklama8` | nvarchar |  | Description 8 |
| `FayOmur_aciklama9` | nvarchar |  | Description 9 |
| `FayOmur_aciklama10` | nvarchar |  | Description 10 |
| `FayOmur_sure` | smallint |  | Duration |
| `FayOmur_oran` | float |  | Rate |
| `FayOmur_oran2` | float |  | Rate 2 |
| `FayOmur_oran3` | float |  | Rate 3 |

## ATIK_MUHASEBE_GRUPLARI

Waste accounting groups

**Primary key:** `atkmuh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `atkmuh_Guid` | uniqueidentifier |  | Key of the record |
| `atkmuh_kod` | nvarchar |  | Code |
| `atkmuh_ismi` | nvarchar |  | Name |
| `atkmuh_muh_kod` | nvarchar |  | G/L account code |
| `atkmuh_birik_amort_muh` | nvarchar |  | Accumulated depreciation account |
| `atkmuh_ydf_muh_kod` | nvarchar |  | Ledger code of the revaluation fund |
| `atkmuh_amorgider_muhkod` | nvarchar |  | Depreciation expense account |
| `atkmuh_maliyet_artis_mu` | nvarchar |  | Ledger code of the cost increase fund |
| `atkmuh_satis_kar_muhkod` | nvarchar |  | Gain on asset sales account |
| `atkmuh_satis_zarar_muhk` | nvarchar |  | Loss on asset sales account |
| `atkmuh_yeni_fon_muhkodu` | nvarchar |  | Ledger code of the renewal fund |
| `atkmuh_SermEkgmStsKaz_m` | nvarchar |  | Ledger code of the sales gain added to capital |
| `atkmuh_amorgidkar_muhkod` | nvarchar |  | Ledger code of the depreciation not expensed * |
| `atkmuh_yatirimtes_muhkod` | nvarchar |  | Ledger code of the investment incentive |
| `atkmuh_amort_masraf_kodu` | nvarchar |  | Expense code of the depreciation |
| `atkmuh_ufrsfark_muh_kodu` | nvarchar |  | IFRS difference ledger code |
| `atkmuh_birik_amort_ufrsfark_kodu` | nvarchar |  | Accumulated depreciation IFRS difference code |
| `atkmuh_yds_ufrsfark_kodu` | nvarchar |  | Ledger code of the IFRS revaluation difference |
| `atkmuh_amorgider_ufrsfark_kodu` | nvarchar |  | Depreciation expense IFRS difference code |
| `atkmuh_maliyet_artis_ufrsfark_kodu` | nvarchar |  | Cost increase IFRS difference code |
| `atkmuh_satis_kar_ufrsfark_kodu` | nvarchar |  | Sales profit IFRS difference code |
| `atkmuh_satis_zarar_ufrsfark_kodu` | nvarchar |  | Sales loss IFRS difference code |
| `atkmuh_yeni_fon_ufrsfark_kodu` | nvarchar |  | New fund IFRS difference code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `atkmuh_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = atkmuh_muh_kod |
| `atkmuh_birik_amort_muh` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = atkmuh_birik_amort_muh |
| `atkmuh_ydf_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = atkmuh_ydf_muh_kod |
| `atkmuh_amorgider_muhkod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = atkmuh_amorgider_muhkod |
| `atkmuh_satis_kar_muhkod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = atkmuh_satis_kar_muhkod |
| `atkmuh_satis_zarar_muhk` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = atkmuh_satis_zarar_muhk |
| `atkmuh_yeni_fon_muhkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = atkmuh_yeni_fon_muhkodu |

## ICRA_DAIRELERI

Enforcement offices

**Primary key:** `id_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `id_Guid` | uniqueidentifier |  | Key of the record |
| `id_kodu` | nvarchar |  | Code |
| `id_adi` | nvarchar |  | Name |
| `id_eskiadi` | nvarchar |  | Old name |
| `id_vergino` | nvarchar |  | Tax number |
| `id_IBAN1` | nvarchar |  | IBAN 1 |
| `id_IBAN2` | nvarchar |  | IBAN 2 |
| `id_IBAN3` | nvarchar |  | IBAN 3 |
| `id_banka_tcmb_kod1` | nvarchar |  | Bank code 1 |
| `id_banka_tcmb_kod2` | nvarchar |  | Bank code 2 |
| `id_banka_tcmb_kod3` | nvarchar |  | Bank code 3 |
| `id_banka_tcmb_subekod1` | nvarchar |  | Bank branch code 1 |
| `id_banka_tcmb_subekod2` | nvarchar |  | Bank branch code 2 |
| `id_banka_tcmb_subekod3` | nvarchar |  | Bank branch code 3 |
| `id_banka_hesapno1` | nvarchar |  | Bank account number 1 |
| `id_banka_hesapno2` | nvarchar |  | Bank account number 2 |
| `id_banka_hesapno3` | nvarchar |  | Bank account number 3 |
| `id_cadde` | nvarchar |  | Street (cadde) |
| `id_mahalle` | nvarchar |  | Neighborhood |
| `id_sokak` | nvarchar |  | Side street (sokak) |
| `id_Semt` | nvarchar |  | Quarter |
| `id_Apt_No` | nvarchar |  | Building number |
| `id_Daire_No` | nvarchar |  | Door number |
| `id_posta_kodu` | nvarchar |  | Postal code |
| `id_ilce` | nvarchar |  | District |
| `id_il` | nvarchar |  | Province |
| `id_ulke` | nvarchar |  | Country |
| `id_adres_kodu` | nvarchar |  | Address code |
| `id_tel_ulke_kodu` | nvarchar |  | Telephone country code |
| `id_tel_bolge_kodu` | nvarchar |  | Telephone area code |
| `id_tel_no1` | nvarchar |  | Phone number 1 |
| `id_tel_no2` | nvarchar |  | Phone number 2 |
| `id_tel_faxno` | nvarchar |  | Fax number |
| `id_tel_modem` | nvarchar |  | Modem telephone number |

## FIRMA_MALIYIL_ISLETME_TANIMLARI

Business ledger definitions of the fiscal year

**Primary key:** `fmit_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fmit_Guid` | uniqueidentifier |  | Key of the record |
| `fmit_firmasirano` | int |  | Company number |
| `fmit_maliyil` | int |  | Fiscal year |
| `fmit_isletme_devir_vergi` | float |  | Tax carried forward |
| `fmit_isletme_devir_atik_vergi` | float |  | Tax carried forward from idle assets |
| `fmit_isletme_atik_kdv_dokulmesin` | bit |  | 1 if the VAT of idle assets is not listed |
| `fmit_isletme_asgarikarhaddi` | float |  | Minimum profit rate |
| `fmit_amortisman_demirbas` | nvarchar |  | Depreciation account for fixtures |
| `fmit_amortisman_makine` | nvarchar |  | Depreciation account for machines |
| `fmit_brut_ucret_imalat` | nvarchar |  | Gross wage account, manufacturing |
| `fmit_isveren_sgk_imalat` | nvarchar |  | Employer social security account, manufacturing |
| `fmit_isveren_iss_imalat` | nvarchar |  | Employer unemployment insurance account, manufacturing |
| `fmit_brut_ucret_pazarlama` | nvarchar |  | Gross wage account, marketing |
| `fmit_isveren_sgk_pazarlama` | nvarchar |  | Employer social security account, marketing |
| `fmit_isveren_iss_pazarlama` | nvarchar |  | Employer unemployment insurance account, marketing |
| `fmit_brut_ucret_genel` | nvarchar |  | Gross wage account, general administration |
| `fmit_isveren_sgk_genel` | nvarchar |  | Employer social security account, general administration |
| `fmit_isveren_iss_genel` | nvarchar |  | Employer unemployment insurance account, general administration |
| `fmit_demirbas_satis_kar` | nvarchar |  | Gain on asset sales account |
| `fmit_demirbas_satis_zarar` | nvarchar |  | Loss on asset sales account |
| `fmit_demirbas_satis_vergi` | nvarchar |  | Fixed asset sales tax account |
| `fmit_stok_alis_0` | nvarchar |  | Item purchase account at tax rate 0 |
| `fmit_stok_alis_1` | nvarchar |  | Item purchase account at tax rate 1 |
| `fmit_stok_alis_2` | nvarchar |  | Item purchase account at tax rate 2 |
| `fmit_stok_alis_3` | nvarchar |  | Item purchase account at tax rate 3 |
| `fmit_stok_alis_4` | nvarchar |  | Item purchase account at tax rate 4 |
| `fmit_stok_alis_5` | nvarchar |  | Item purchase account at tax rate 5 |
| `fmit_stok_alis_6` | nvarchar |  | Item purchase account at tax rate 6 |
| `fmit_stok_alis_7` | nvarchar |  | Item purchase account at tax rate 7 |
| `fmit_stok_alis_8` | nvarchar |  | Item purchase account at tax rate 8 |
| `fmit_stok_alis_9` | nvarchar |  | Item purchase account at tax rate 9 |
| `fmit_stok_alis_10` | nvarchar |  | Item purchase account at tax rate 10 |
| `fmit_stok_satis_0` | nvarchar |  | Item sales account at tax rate 0 |
| `fmit_stok_satis_1` | nvarchar |  | Item sales account at tax rate 1 |
| `fmit_stok_satis_2` | nvarchar |  | Item sales account at tax rate 2 |
| `fmit_stok_satis_3` | nvarchar |  | Item sales account at tax rate 3 |
| `fmit_stok_satis_4` | nvarchar |  | Item sales account at tax rate 4 |
| `fmit_stok_satis_5` | nvarchar |  | Item sales account at tax rate 5 |
| `fmit_stok_satis_6` | nvarchar |  | Item sales account at tax rate 6 |
| `fmit_stok_satis_7` | nvarchar |  | Item sales account at tax rate 7 |
| `fmit_stok_satis_8` | nvarchar |  | Item sales account at tax rate 8 |
| `fmit_stok_satis_9` | nvarchar |  | Item sales account at tax rate 9 |
| `fmit_stok_satis_10` | nvarchar |  | Item sales account at tax rate 10 |
| `fmit_masraf_alis_0` | nvarchar |  | Expense account at tax rate 0 |
| `fmit_masraf_alis_1` | nvarchar |  | Expense account at tax rate 1 |
| `fmit_masraf_alis_2` | nvarchar |  | Expense account at tax rate 2 |
| `fmit_masraf_alis_3` | nvarchar |  | Expense account at tax rate 3 |
| `fmit_masraf_alis_4` | nvarchar |  | Expense account at tax rate 4 |
| `fmit_masraf_alis_5` | nvarchar |  | Expense account at tax rate 5 |
| `fmit_masraf_alis_6` | nvarchar |  | Expense account at tax rate 6 |
| `fmit_masraf_alis_7` | nvarchar |  | Expense account at tax rate 7 |
| `fmit_masraf_alis_8` | nvarchar |  | Expense account at tax rate 8 |
| `fmit_masraf_alis_9` | nvarchar |  | Expense account at tax rate 9 |
| `fmit_masraf_alis_10` | nvarchar |  | Expense account at tax rate 10 |
| `fmit_hizmet_satis_0` | nvarchar |  | Service sales account at tax rate 0 |
| `fmit_hizmet_satis_1` | nvarchar |  | Service sales account at tax rate 1 |
| `fmit_hizmet_satis_2` | nvarchar |  | Service sales account at tax rate 2 |
| `fmit_hizmet_satis_3` | nvarchar |  | Service sales account at tax rate 3 |
| `fmit_hizmet_satis_4` | nvarchar |  | Service sales account at tax rate 4 |
| `fmit_hizmet_satis_5` | nvarchar |  | Service sales account at tax rate 5 |
| `fmit_hizmet_satis_6` | nvarchar |  | Service sales account at tax rate 6 |
| `fmit_hizmet_satis_7` | nvarchar |  | Service sales account at tax rate 7 |
| `fmit_hizmet_satis_8` | nvarchar |  | Service sales account at tax rate 8 |
| `fmit_hizmet_satis_9` | nvarchar |  | Service sales account at tax rate 9 |
| `fmit_hizmet_satis_10` | nvarchar |  | Service sales account at tax rate 10 |
| `fmit_gider_makbuzu_0` | nvarchar |  | Expense receipt account at tax rate 0 |
| `fmit_gider_makbuzu_1` | nvarchar |  | Expense receipt account at tax rate 1 |
| `fmit_gider_makbuzu_2` | nvarchar |  | Expense receipt account at tax rate 2 |
| `fmit_gider_makbuzu_3` | nvarchar |  | Expense receipt account at tax rate 3 |
| `fmit_gider_makbuzu_4` | nvarchar |  | Expense receipt account at tax rate 4 |
| `fmit_gider_makbuzu_5` | nvarchar |  | Expense receipt account at tax rate 5 |
| `fmit_gider_makbuzu_6` | nvarchar |  | Expense receipt account at tax rate 6 |
| `fmit_gider_makbuzu_7` | nvarchar |  | Expense receipt account at tax rate 7 |
| `fmit_gider_makbuzu_8` | nvarchar |  | Expense receipt account at tax rate 8 |
| `fmit_gider_makbuzu_9` | nvarchar |  | Expense receipt account at tax rate 9 |
| `fmit_gider_makbuzu_10` | nvarchar |  | Expense receipt account at tax rate 10 |

## ISLETME_HAREKET_DETAYI

Details of business ledger transactions

**Primary key:** `dtfis_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dtfis_Guid` | uniqueidentifier |  | Key of the record |
| `dtfis_har_uid` | uniqueidentifier |  | Key of the linked movement |
| `dtfis_satirno` | int |  | Line number |
| `dtfis_stok_ismi` | nvarchar |  | Stock name |
| `dtfis_aciklama` | nvarchar |  | Description |
| `dtfis_miktar` | float |  | Quantity |
| `dtfis_tutar` | float |  | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dtfis_har_uid` | [`ISLETME_HAREKETLERI`](15-diger-tablolar.md#isletme_hareketleri) | dfis_Guid = dtfis_har_uid |

## IHRACAAT_KREDILERI

Export loans

**Primary key:** `ihk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ihk_Guid` | uniqueidentifier |  | Key of the record |
| `ihk_kodu` | nvarchar |  | Code |
| `ihk_adi` | nvarchar |  | Name |
| `ihk_bankakodu` | nvarchar |  | Bank code |
| `ihk_tutar` | float |  | Amount |
| `ihk_dovizcinsi` | tinyint |  | Currency |
| `ihk_doviztutar` | float |  | Currency amount |
| `ihk_usdtutar` | float |  | USD amount |
| `ihk_faizorani` | float |  | Interest rate |
| `ihk_faiztutari` | float |  | Interest amount |
| `ihk_alindigitarih` | datetime |  | Date the loan was taken |
| `ihk_odemetarih` | datetime |  | Payment date |
| `ihk_kapananusdtutar` | float |  | Closed USD amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ihk_bankakodu` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | ban_kod = ihk_bankakodu |

## HIZMET_ALIS_SOZLESMELERI

Service purchase contracts

**Primary key:** `HAS_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `HAS_Guid` | uniqueidentifier |  | Key of the record |
| `HAS_firmano` | int |  | Company number |
| `HAS_subeno` | int |  | Branch number |
| `HAS_evraktarihi` | datetime |  | Document date |
| `HAS_evrakseri` | nvarchar |  | Document series |
| `HAS_evraksira` | int |  | Document sequence number |
| `HAS_evraksatir` | int |  | Line number |
| `HAS_carikodu` | nvarchar |  | Account code |
| `HAS_carisrmmrk` | nvarchar |  | Account responsibility center |
| `HAS_tarihi` | datetime |  | Date |
| `HAS_masrafkodu` | nvarchar |  | Expense code |
| `HAS_aciklama` | nvarchar |  | Description |
| `HAS_fiyati` | float |  | Price |
| `HAS_opno` | int |  | Payment plan number |
| `HAS_kesfatseri` | nvarchar |  | Issued invoice series |
| `HAS_kesfatsira` | int |  | Issued invoice sequence |
| `HAS_srmmrkkodu` | nvarchar |  | Responsibility center code |
| `HAS_projekodu` | nvarchar |  | Project code |
| `HAS_vergipntr` | tinyint |  | Tax index |
| `HAS_OnaylayanKulNo` | smallint |  | Number of the approving user |
| `HAS_cagrilabilir_fl` | bit |  | 1 if it can be called from another document |
| `HAS_carisozlesmekodu` | nvarchar |  | Account contract code |
| `HAS_grupno` | tinyint |  | Group number |
| `HAS_doviz_cins` | tinyint |  | Currency |
| `HAS_doviz_kur` | float |  | Exchange rate |
| `HAS_alt_doviz_kur` | float |  | Alternative currency exchange rate |
| `HAS_saticikodu` | nvarchar |  | Code of the salesperson |
| `HAS_belgeno` | nvarchar |  | Document number |
| `HAS_belge_tarih` | datetime |  | Document date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `HAS_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = HAS_firmano |
| `HAS_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = HAS_carikodu |
| `HAS_carisrmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = HAS_carisrmmrk |
| `HAS_masrafkodu` | [`MASRAF_HESAPLARI`](10-hizmet-masraf-demirbas.md#masraf_hesaplari) | his_kod = HAS_masrafkodu |
| `HAS_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = HAS_opno |
| `HAS_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = HAS_srmmrkkodu |
| `HAS_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = HAS_projekodu |
| `HAS_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = HAS_OnaylayanKulNo |
| `HAS_carisozlesmekodu` | [`CARI_HESAP_SOZLESMELERI`](01-cari-hesaplar.md#cari_hesap_sozlesmeleri) | csoz_sozlesmekodu = HAS_carisozlesmekodu |
| `HAS_saticikodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = HAS_saticikodu |

## YATIRIM_TESVIK_DETAYLARI

Investment incentive certificate details

**Primary key:** `YTD_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `YTD_Guid` | uniqueidentifier |  | Key of the record |
| `YTD_YTKodu` | nvarchar |  | Investment incentive certificate code |
| `YTD_SatirNo` | int |  | Line number |
| `YTD_Cinsi` | tinyint |  | Type |
| `YTD_CinsKodu` | nvarchar |  | Type code |
| `YTD_TeminCinsi` | tinyint |  | Supply type |
| `YTD_Miktar` | float |  | Quantity |
| `YTD_Tutari` | float |  | Amount |
| `YTD_KDVTutari` | float |  | VAT amount |
| `YTD_KDVIstKap_fl` | bit |  | 1 if covered by the VAT exemption |
| `YTD_MenseDoviz` | tinyint |  | Origin currency |
| `YTD_MenseKuru` | float |  | Origin rate |
| `YTD_FobKuru` | float |  | Exchange rate of the FOB currency |
| `YTD_muhkodartikeli` | nvarchar |  | Ledger code article |
| `YTD_faturalasmismiktar` | float |  | Invoiced quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `YTD_YTKodu` | [`YATIRIM_TESVIKLERI`](15-diger-tablolar.md#yatirim_tesvikleri) | YTTS_kodu = YTD_YTKodu |

## TASARRUF_TESVIK_OZETLERI

Savings incentive summaries

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pto_ozet_yili` | smallint |  | Summary year |
| `pto_pttaylik1_tarih` | datetime |  | Payment date of month 1 |
| `pto_pttaylik2_tarih` | datetime |  | Payment date of month 2 |
| `pto_pttaylik3_tarih` | datetime |  | Payment date of month 3 |
| `pto_pttaylik4_tarih` | datetime |  | Payment date of month 4 |
| `pto_pttaylik5_tarih` | datetime |  | Payment date of month 5 |
| `pto_pttaylik6_tarih` | datetime |  | Payment date of month 6 |
| `pto_pttaylik7_tarih` | datetime |  | Payment date of month 7 |
| `pto_pttaylik8_tarih` | datetime |  | Payment date of month 8 |
| `pto_pttaylik9_tarih` | datetime |  | Payment date of month 9 |
| `pto_pttaylik10_tarih` | datetime |  | Payment date of month 10 |
| `pto_pttaylik11_tarih` | datetime |  | Payment date of month 11 |
| `pto_pttaylik12_tarih` | datetime |  | Payment date of month 12 |
| `pto_pttaylik1_BSube` | nvarchar |  | Bank branch of month 1 |
| `pto_pttaylik2_BSube` | nvarchar |  | Bank branch of month 2 |
| `pto_pttaylik3_BSube` | nvarchar |  | Bank branch of month 3 |
| `pto_pttaylik4_BSube` | nvarchar |  | Bank branch of month 4 |
| `pto_pttaylik5_BSube` | nvarchar |  | Bank branch of month 5 |
| `pto_pttaylik6_BSube` | nvarchar |  | Bank branch of month 6 |
| `pto_pttaylik7_BSube` | nvarchar |  | Bank branch of month 7 |
| `pto_pttaylik8_BSube` | nvarchar |  | Bank branch of month 8 |
| `pto_pttaylik9_BSube` | nvarchar |  | Bank branch of month 9 |
| `pto_pttaylik10_BSube` | nvarchar |  | Bank branch of month 10 |
| `pto_pttaylik11_BSube` | nvarchar |  | Bank branch of month 11 |
| `pto_pttaylik12_BSube` | nvarchar |  | Bank branch of month 12 |

## MIZAN

Trial balance records

**Primary key:** `Mizan_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Mizan_Guid` | uniqueidentifier |  | Key of the record |
| `Mizan_hesap_kodu` | nvarchar |  | Account code |
| `Mizan_sor_merk_kodu` | nvarchar |  | Responsibility center code |
| `Mizan_Borc0` | float |  | Debit total in currency group 0 |
| `Mizan_Borc1` | float |  | Debit total in currency group 1 |
| `Mizan_Borc2` | float |  | Debit total in currency group 2 |
| `Mizan_Borc3` | float |  | Debit total in currency group 3 |
| `Mizan_Borc4` | float |  | Debit total in currency group 4 |
| `Mizan_Borc5` | float |  | Debit total in currency group 5 |
| `Mizan_Borc6` | float |  | Debit total in currency group 6 |
| `Mizan_Alacak0` | float |  | Credit total in currency group 0 |
| `Mizan_Alacak1` | float |  | Credit total in currency group 1 |
| `Mizan_Alacak2` | float |  | Credit total in currency group 2 |
| `Mizan_Alacak3` | float |  | Credit total in currency group 3 |
| `Mizan_Alacak4` | float |  | Credit total in currency group 4 |
| `Mizan_Alacak5` | float |  | Credit total in currency group 5 |
| `Mizan_Alacak6` | float |  | Credit total in currency group 6 |
| `Mizan_Borcbakiye0` | float |  | Debit balance in currency group 0 |
| `Mizan_Borcbakiye1` | float |  | Debit balance in currency group 1 |
| `Mizan_Borcbakiye2` | float |  | Debit balance in currency group 2 |
| `Mizan_Borcbakiye3` | float |  | Debit balance in currency group 3 |
| `Mizan_Borcbakiye4` | float |  | Debit balance in currency group 4 |
| `Mizan_Borcbakiye5` | float |  | Debit balance in currency group 5 |
| `Mizan_Borcbakiye6` | float |  | Debit balance in currency group 6 |
| `Mizan_AlacakBakiye0` | float |  | Credit balance in currency group 0 |
| `Mizan_AlacakBakiye1` | float |  | Credit balance in currency group 1 |
| `Mizan_AlacakBakiye2` | float |  | Credit balance in currency group 2 |
| `Mizan_AlacakBakiye3` | float |  | Credit balance in currency group 3 |
| `Mizan_AlacakBakiye4` | float |  | Credit balance in currency group 4 |
| `Mizan_AlacakBakiye5` | float |  | Credit balance in currency group 5 |
| `Mizan_AlacakBakiye6` | float |  | Credit balance in currency group 6 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Mizan_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = Mizan_hesap_kodu |
| `Mizan_sor_merk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = Mizan_sor_merk_kodu |

## KONSMIZAN

Consolidated trial balance records

**Primary key:** `kmizan_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kmizan_Guid` | uniqueidentifier |  | Key of the record |
| `kmizan_kodu` | nvarchar |  | Code |
| `kmizan_hesapadi` | nvarchar |  | Account name |
| `kmizan_ham_ilk_borc` | float |  | Opening debit before adjustment |
| `kmizan_ham_ilk_alacak` | float |  | Opening credit before adjustment |
| `kmizan_ilk_borc_hareket` | float |  | Opening debit movement |
| `kmizan_ilk_alacak_hareket` | float |  | Opening credit movement |
| `kmizan_duzeltilmis_ilk_borc` | float |  | Adjusted opening debit |
| `kmizan_duzeltilmis_ilk_alacak` | float |  | Adjusted opening credit |
| `kmizan_ham_son_borc` | float |  | Closing debit before adjustment |
| `kmizan_ham_son_alacak` | float |  | Closing credit before adjustment |
| `kmizan_son_borc_hareket` | float |  | Closing debit movement |
| `kmizan_son_alacak_hareket` | float |  | Closing credit movement |
| `kmizan_duzeltilmis_son_borc` | float |  | Adjusted closing debit |
| `kmizan_duzeltilmis_son_alacak` | float |  | Adjusted closing credit |
| `kmizan_konsolide_borc` | float |  | Consolidated debit amount |
| `kmizan_konsolide_alacak` | float |  | Consolidated credit amount |
| `kmizan_hesap_detayina_girildi` | tinyint |  | 1 once the account detail has been opened |

## ENFMIZAN

Inflation adjustment trial balance

**Primary key:** `emizan_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `emizan_Guid` | uniqueidentifier |  | Key of the record |
| `emizan_hesapkodu` | nvarchar |  | Account code |
| `emizan_hesapadi` | nvarchar |  | Account name |
| `emizan_ilk_endeks` | float |  | Opening index |
| `emizan_ham_ilk_borc` | float |  | Opening debit before adjustment |
| `emizan_ham_ilk_alacak` | float |  | Opening credit before adjustment |
| `emizan_ilk_borc_hareket` | float |  | Opening debit movement |
| `emizan_ilk_alacak_hareket` | float |  | Opening credit movement |
| `emizan_duzeltmeye_esas_ilk_borc` | float |  | Opening debit to be adjusted |
| `emizan_duzeltmeye_esas_ilk_alacak` | float |  | Opening credit to be adjusted |
| `emizan_duzeltilmis_ilk_borc` | float |  | Adjusted opening debit |
| `emizan_duzeltilmis_ilk_alacak` | float |  | Adjusted opening credit |
| `emizan_son_endeks` | float |  | Closing index |
| `emizan_ham_son_borc` | float |  | Closing debit before adjustment |
| `emizan_ham_son_alacak` | float |  | Closing credit before adjustment |
| `emizan_son_borc_hareket` | float |  | Closing debit movement |
| `emizan_son_alacak_hareket` | float |  | Closing credit movement |
| `emizan_duzeltmeye_esas_son_borc` | float |  | Closing debit to be adjusted |
| `emizan_duzeltmeye_esas_son_alacak` | float |  | Closing credit to be adjusted |
| `emizan_duzeltilmis_son_borc` | float |  | Adjusted closing debit |
| `emizan_duzeltilmis_son_alacak` | float |  | Adjusted closing credit |
| `emizan_hesap_davranis` | tinyint |  | Behaviour of the ledger account |
| `emizan_hesap_calisma_sekli` | tinyint |  | Ledger account working method |
| `emizan_hesap_detayina_girildi` | tinyint |  | 1 once the account detail has been opened |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `emizan_hesapkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = emizan_hesapkodu |

## UFRS_FISLERI

IFRS vouchers

**Primary key:** `fis_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fis_Guid` | uniqueidentifier |  | Key of the record |
| `fis_firmano` | int |  | Company number |
| `fis_subeno` | int |  | Branch number |
| `fis_maliyil` | int |  | Fiscal year |
| `fis_tarih` | datetime |  | Date |
| `fis_sira_no` | int |  | Sequence number |
| `fis_tur` | tinyint |  | Type |
| `fis_hesap_kod` | nvarchar |  | Account code |
| `fis_satir_no` | int |  | Line number |
| `fis_aciklama1` | nvarchar |  | Description |
| `fis_meblag0` | float |  | Amount in currency group 0 |
| `fis_meblag1` | float |  | Amount in currency group 1 |
| `fis_meblag2` | float |  | Amount in currency group 2 |
| `fis_meblag3` | float |  | Amount in currency group 3 |
| `fis_meblag4` | float |  | Amount in currency group 4 |
| `fis_meblag5` | float |  | Amount in currency group 5 |
| `fis_meblag6` | float |  | Amount in currency group 6 |
| `fis_sorumluluk_kodu` | nvarchar |  | Responsibility center code |
| `fis_ticari_tip` | tinyint |  | Trade type |
| `fis_ticari_uid` | uniqueidentifier |  | Key of the commercial movement |
| `fis_ticari_evraktip` | tinyint |  | Type of the document that generated the slip |
| `fis_tic_evrak_seri` | nvarchar |  | Series of the document that generated the slip |
| `fis_tic_evrak_sira` | int |  | Trade document number |
| `fis_tic_belgeno` | nvarchar |  | Trade document number |
| `fis_tic_belgetarihi` | datetime |  | Trade document date |
| `fis_yevmiye_no` | int |  | Journal entry number |
| `fis_grupkodu` | nvarchar |  | Account group code |
| `fis_aktif_pasif` | tinyint |  | Asset or liability |
| `fis_proje_kodu` | nvarchar |  | Project code |
| `fis_ufrs_kayittipi` | tinyint |  | IFRS record type |
| `fis_vuk_meblag0` | float |  | Tax law amount in currency group 0 |
| `fis_vuk_meblag1` | float |  | Tax law amount in currency group 1 |
| `fis_vuk_meblag2` | float |  | Tax law amount in currency group 2 |
| `fis_vuk_meblag3` | float |  | Tax law amount in currency group 3 |
| `fis_vuk_meblag4` | float |  | Tax law amount in currency group 4 |
| `fis_vuk_meblag5` | float |  | Tax law amount in currency group 5 |
| `fis_vuk_meblag6` | float |  | Tax law amount in currency group 6 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fis_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = fis_firmano |
| `fis_hesap_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = fis_hesap_kod |
| `fis_sorumluluk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = fis_sorumluluk_kodu |
| `fis_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = fis_proje_kodu |

## UFRS_SOZLESMELERI

Contracts under IFRS

**Primary key:** `usoz_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `usoz_Guid` | uniqueidentifier |  | Key of the record |
| `usoz_siptip` | tinyint |  | Order type |
| `usoz_sipcins` | tinyint |  | Order type |
| `usoz_sipevrakseri` | nvarchar |  | Order document series |
| `usoz_sipevraksira` | int |  | Order document number |
| `usoz_aciklama` | nvarchar |  | Description |
| `usoz_siptarih` | datetime |  | Order date |
| `usoz_sipcarikodu` | nvarchar |  | Order account code |
| `usoz_sipcarigrupno` | tinyint |  | Order account group number |
| `usoz_faizorani` | float |  | Interest rate |
| `usoz_odemeplani` | int |  | Payment plan number |
| `usoz_toplamtutar` | float |  | Total amount |
| `usoz_dovizcinsi` | tinyint |  | Currency |
| `usoz_sozlesmetipi` | tinyint |  | Contract type |
| `usoz_mulkiyettarihi` | datetime |  | Ownership date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `usoz_sipcarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = usoz_sipcarikodu |
| `usoz_odemeplani` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = usoz_odemeplani |

## UFRS_CARI_HAREKET_DEGERLERI

IFRS values of account transactions

**Primary key:** `uchd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `uchd_Guid` | uniqueidentifier |  | Key of the record |
| `uchd_baglihar_uid` | uniqueidentifier |  | Key of the linked movement |
| `uchd_aratoplam` | float |  | Subtotal |
| `uchd_meblag` | float |  | Amount |
| `uchd_iskonto1` | float |  | Amount of discount 1 |
| `uchd_iskonto2` | float |  | Amount of discount 2 |
| `uchd_iskonto3` | float |  | Amount of discount 3 |
| `uchd_iskonto4` | float |  | Amount of discount 4 |
| `uchd_iskonto5` | float |  | Amount of discount 5 |
| `uchd_iskonto6` | float |  | Amount of discount 6 |
| `uchd_masraf1` | float |  | Amount of expense 1 |
| `uchd_masraf2` | float |  | Amount of expense 2 |
| `uchd_masraf3` | float |  | Amount of expense 3 |
| `uchd_masraf4` | float |  | Amount of expense 4 |
| `uchd_degerfarki` | float |  | Value difference |
| `uchd_entegre_olmasin_fl` | bit |  | 1 if it is not posted to the ledger |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `uchd_baglihar_uid` | [`CARI_HESAP_HAREKETLERI`](02-cari-hareketler.md#cari_hesap_hareketleri) | cha_Guid = uchd_baglihar_uid |

## UFRS_STOK_HAREKET_DEGERLERI

IFRS values of stock transactions

**Primary key:** `ushd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ushd_Guid` | uniqueidentifier |  | Key of the record |
| `ushd_baglihar_uid` | uniqueidentifier |  | Key of the linked movement |
| `ushd_tutar` | float |  | Amount |
| `ushd_iskonto1` | float |  | Amount of discount 1 |
| `ushd_iskonto2` | float |  | Amount of discount 2 |
| `ushd_iskonto3` | float |  | Amount of discount 3 |
| `ushd_iskonto4` | float |  | Amount of discount 4 |
| `ushd_iskonto5` | float |  | Amount of discount 5 |
| `ushd_iskonto6` | float |  | Amount of discount 6 |
| `ushd_masraf1` | float |  | Amount of expense 1 |
| `ushd_masraf2` | float |  | Amount of expense 2 |
| `ushd_masraf3` | float |  | Amount of expense 3 |
| `ushd_masraf4` | float |  | Amount of expense 4 |
| `ushd_maliyet_ana` | float |  | Cost in the main currency |
| `ushd_maliyet_alternatif` | float |  | Cost, alternative currency |
| `ushd_maliyet_orjinal` | float |  | Cost, original currency |
| `ushd_urunilkmaddedegeri` | float |  | Raw material value in the product |
| `ushd_mamulyarimamuldegeri` | float |  | Finished and semi-finished product value in the product |
| `ushd_direkt_iscilik_1` | float |  | Direct labour cost 1 |
| `ushd_direkt_iscilik_2` | float |  | Direct labour cost 2 |
| `ushd_direkt_iscilik_3` | float |  | Direct labour cost 3 |
| `ushd_direkt_iscilik_4` | float |  | Direct labour cost 4 |
| `ushd_direkt_iscilik_5` | float |  | Direct labour cost 5 |
| `ushd_genel_uretim_1` | float |  | Production overhead 1 |
| `ushd_genel_uretim_2` | float |  | Production overhead 2 |
| `ushd_genel_uretim_3` | float |  | Production overhead 3 |
| `ushd_genel_uretim_4` | float |  | Production overhead 4 |
| `ushd_genel_uretim_5` | float |  | Production overhead 5 |
| `ushd_degerfarki` | float |  | Value difference |
| `ushd_evraktip` | tinyint |  | Document type |
| `ushd_evrakno_seri` | nvarchar |  | Document series |
| `ushd_evrakno_sira` | int |  | Document sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ushd_baglihar_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | sth_Guid = ushd_baglihar_uid |

## UFRS_STOK_DEGER_DUSUKLUGU

IFRS inventory impairment records

**Primary key:** `usdd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `usdd_Guid` | uniqueidentifier |  | Key of the record |
| `usdd_tarih` | datetime |  | Date |
| `usdd_satirno` | int |  | Line number |
| `usdd_stokkodu` | nvarchar |  | Stock code |
| `usdd_depono` | int |  | Warehouse number |
| `usdd_envantermiktar` | float |  | Inventory quantity |
| `usdd_envanterdeger` | float |  | Inventory value |
| `usdd_piyasadegeri` | float |  | Market value |
| `usdd_degerfarki` | float |  | Value difference |
| `usdd_stokdcinsi` | tinyint |  | Currency of the stock item |
| `usdd_stokdkur` | float |  | Exchange rate of the item |
| `usdd_hardcinsi` | tinyint |  | Transaction currency |
| `usdd_hardkur` | float |  | Exchange rate of the movement |
| `usdd_altdkur` | float |  | Alternative currency exchange rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `usdd_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = usdd_stokkodu |
| `usdd_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = usdd_depono |

## DAGITIM_KONTROL

Result lines of the expense allocation

**Primary key:** `dkn_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dkn_Guid` | uniqueidentifier |  | Key of the record |
| `dkn_borclu_hesap_kodu` | nvarchar |  | Debit side ledger account code |
| `dkn_borclu_srm_merkezi` | nvarchar |  | Debit side responsibility center |
| `dkn_borclu_proje` | nvarchar |  | Debit side project |
| `dkn_alacakli_hesap_kodu` | nvarchar |  | Credit side ledger account code |
| `dkn_alacakli_srm_merkezi` | nvarchar |  | Credit side responsibility center |
| `dkn_alacakli_proje` | nvarchar |  | Credit side project |
| `dkn_dagitim_anahtar_kodu` | nvarchar |  | Allocation key code |
| `dkn_toplam_anahtar` | float |  | Total key |
| `dkn_anahtar` | float |  | Key |
| `dkn_dagitilan_tutar_ana` | float |  | Allocated amount, main currency |
| `dkn_dagitilan_tutar_alt` | float |  | Allocated amount, alternative currency |
| `dkn_dagitilan_tutar_orj` | float |  | Allocated amount, original currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dkn_borclu_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = dkn_borclu_hesap_kodu |
| `dkn_borclu_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = dkn_borclu_srm_merkezi |
| `dkn_borclu_proje` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = dkn_borclu_proje |
| `dkn_alacakli_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = dkn_alacakli_hesap_kodu |
| `dkn_alacakli_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = dkn_alacakli_srm_merkezi |
| `dkn_alacakli_proje` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = dkn_alacakli_proje |
| `dkn_dagitim_anahtar_kodu` | [`DAGITIM_ANAHTARI_TANIMLARI`](15-diger-tablolar.md#dagitim_anahtari_tanimlari) | dan_kod = dkn_dagitim_anahtar_kodu |

## ENF600DETAY

Inflation adjustment: detail of the income accounts

**Primary key:** `e600_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `e600_Guid` | uniqueidentifier |  | Key of the record |
| `e600_hesapkodu` | nvarchar |  | Account code |
| `e600_endeks` | float |  | Index |
| `e600_tutar` | float |  | Amount |
| `e600_duzeltilmis_tutar` | float |  | Adjusted amount |
| `e600_parasal_pozisyona_etkisi` | tinyint |  | Effect on the monetary position |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `e600_hesapkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = e600_hesapkodu |

## ENFCARDETAY

Inflation adjustment: detail of the current period movements

**Primary key:** `ecari_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ecari_Guid` | uniqueidentifier |  | Key of the record |
| `ecari_hesapkodu` | nvarchar |  | Account code |
| `ecari_endeks` | float |  | Index |
| `ecari_devreden` | float |  | Amount carried forward |
| `ecari_duzeltilmis_devreden` | float |  | Adjusted amount carried forward |
| `ecari_cikan` | float |  | Outgoing amount |
| `ecari_duzeltilmis_cikan` | float |  | Adjusted outgoing amount |
| `ecari_kalan` | float |  | Remaining amount |
| `ecari_duzeltilmis_kalan` | float |  | Adjusted remaining amount |
| `ecari_satis_endeksi` | float |  | Sales index |
| `ecari_satis_tutari` | float |  | Sales amount |
| `ecari_duzeltilmis_satis_tutari` | float |  | Adjusted sales amount |
| `ecari_parasal_pozisyona_etkisi` | tinyint |  | Effect on the monetary position |
| `ecari_cikan_tutar_duzelt_tabii` | tinyint |  | Whether the outgoing amount is adjusted |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ecari_hesapkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = ecari_hesapkodu |

## ENFDVRDETAY

Inflation adjustment: detail of the amounts carried forward

**Primary key:** `edev_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `edev_Guid` | uniqueidentifier |  | Key of the record |
| `edev_hesapkodu` | nvarchar |  | Account code |
| `edev_endeks` | float |  | Index |
| `edev_devreden` | float |  | Amount carried forward |
| `edev_duzeltilmis_devreden` | float |  | Adjusted amount carried forward |
| `edev_cikan` | float |  | Outgoing amount |
| `edev_duzeltilmis_cikan` | float |  | Adjusted outgoing amount |
| `edev_kalan` | float |  | Remaining amount |
| `edev_duzeltilmis_kalan` | float |  | Adjusted remaining amount |
| `edev_satis_endeksi` | float |  | Sales index |
| `edev_satis_tutari` | float |  | Sales amount |
| `edev_duzeltilmis_satis_tutari` | float |  | Adjusted sales amount |
| `edev_parasal_pozisyona_etkisi` | tinyint |  | Effect on the monetary position |
| `edev_cikan_tutar_duzelt_tabii` | tinyint |  | Whether the outgoing amount is adjusted |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `edev_hesapkodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = edev_hesapkodu |

## FIRMA_SERBEST_HAREKET

Self-employment receipt movements

**Primary key:** `sm_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sm_Guid` | uniqueidentifier |  | Key of the record |
| `sm_tarih` | datetime |  | Date |
| `sm_firmano` | int |  | Company number |
| `sm_EvrNo_seri` | nvarchar |  | Document series |
| `sm_EvrNo_sira` | int |  | Document sequence number |
| `sm_pveren` | nvarchar |  | Payer |
| `sm_adr1` | nvarchar |  | Address 1 |
| `sm_adr2` | nvarchar |  | Address 2 |
| `sm_adr3` | nvarchar |  | Address 3 |
| `sm_HesapNo` | nvarchar |  | Account number |
| `sm_Brut` | float |  | Gross amount |
| `sm_KDV` | float |  | VAT amount |
| `sm_Stopaj` | float |  | Income tax withholding (stopaj) amount |
| `sm_SSDF` | float |  | Defence industry support fund |
| `sm_Net` | float |  | Net amount |
| `sm_VD` | nvarchar |  | Tax office |
| `sm_fistarih` | datetime |  | Slip date |
| `sm_fissirano` | int |  | Slip sequence |
| `sm_Acik` | bit |  | Open |
| `sm_muhkodu` | nvarchar |  | G/L account |
| `sm_tckimlikno` | nvarchar |  | Turkish national ID number; personal data |
| `sm_Tevkifat` | float |  | Tax withholding |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sm_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = sm_firmano |
