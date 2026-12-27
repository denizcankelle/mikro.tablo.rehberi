# Other Tables

[← Home](../README.md) · [Türkçe](../../moduller/15-diger-tablolar.md) · 81 tables

| Table | Description |
|---|---|
| [`ODEME_LISTESI`](#odeme_listesi) | Prepared payment lists |
| [`ODEME_TANIMLARI`](#odeme_tanimlari) | Payment type definitions |
| [`ODEME_EMRI_ACILISLARI`](#odeme_emri_acilislari) | Opening checks and promissory notes entered at the start of use |
| [`CARI_HAREKETLER_SATIS_MALIYETLERI`](#cari_hareketler_satis_maliyetleri) | Cost of sales allocated to account transactions |
| [`STOK_BIRIMLERI`](#stok_birimleri) | Unit name definitions |
| [`BARKOD_ETIKET_TANIMLARI`](#barkod_etiket_tanimlari) | Barcode label designs |
| [`RAF_ADRESLERI`](#raf_adresleri) | Shelf addresses within the warehouse |
| [`KONSINYE_HAREKETLERI`](#konsinye_hareketleri) | Movements of goods given and received on consignment |
| [`STOK_REZERVASYONLARI`](#stok_rezervasyonlari) | Stock reserved for orders |
| [`TAMAMLAYICI_STOKLAR`](#tamamlayici_stoklar) | Items suggested together with another item |
| [`PROMOSYON_TANIMLARI`](#promosyon_tanimlari) | Promotion definitions |
| [`SIPARIS_ESLEME`](#siparis_esleme) | Matching of orders with each other and with other records |
| [`SIPARISLER_OZET`](#siparisler_ozet) | Order totals summarized by period |
| [`TEKLIF_TANIMLARI`](#teklif_tanimlari) | Definitions for quotation headers |
| [`KAPAMA_NEDENLERI_TANIMLARI`](#kapama_nedenleri_tanimlari) | Reasons for closing orders and quotations |
| [`FIRMA_KREDI_KARTI_TANIMLARI`](#firma_kredi_karti_tanimlari) | The company's own credit cards |
| [`BUTCELENEN_NAKIT_AKIS`](#butcelenen_nakit_akis) | Cash flow budget |
| [`NAKIT_AKIS_TABLOSU`](#nakit_akis_tablosu) | Cash flow statement definition |
| [`YEREL_BANKA_KODLARI`](#yerel_banka_kodlari) | Bank and branch codes |
| [`HESAP_OZETI_ISLEM_KODLARI`](#hesap_ozeti_islem_kodlari) | Transaction codes used when importing bank statements |
| [`MUHASEBE_FISLERI_OZET`](#muhasebe_fisleri_ozet) | Accounting slip totals summarized by period |
| [`MALI_TABLOLAR`](#mali_tablolar) | Definitions of financial statements such as the balance sheet and income statement |
| [`ENFLASYON_ENDEKSLERI`](#enflasyon_endeksleri) | Indices used for inflation adjustment |
| [`E_DEFTER_HAREKETLERI`](#e_defter_hareketleri) | E-ledger submission records |
| [`ISLETME_HAREKETLERI`](#isletme_hareketleri) | Entries of the simplified business ledger (isletme defteri) |
| [`ISLETME_HESAP_PLANI`](#isletme_hesap_plani) | Chart of accounts of the simplified business ledger |
| [`VERGI_DAIRELERI`](#vergi_daireleri) | List of tax offices |
| [`VERGI_TAHAKKUKLARI`](#vergi_tahakkuklari) | Tax accrual records |
| [`ISEMRI_STOK_TUKETIMLERI`](#isemri_stok_tuketimleri) | Items consumed by work orders |
| [`ISEMRI_MUHASEBE_GRUPLARI`](#isemri_muhasebe_gruplari) | Work order accounting groups |
| [`ISMERKEZI_GRUPLARI`](#ismerkezi_gruplari) | Work center groups |
| [`URUN_ROTA_DETAYLARI`](#urun_rota_detaylari) | Detail lines of the product routing |
| [`URUN_RECETE_REVIZYONLARI`](#urun_recete_revizyonlari) | Revisions of the product recipe |
| [`URETIM_TALEPLERI`](#uretim_talepleri) | Production requests |
| [`URETIM_HATALARI`](#uretim_hatalari) | Production defect definitions |
| [`URETIM_OPERASYON_HATALARI`](#uretim_operasyon_hatalari) | Defects that occurred in operations |
| [`VARDIYALAR`](#vardiyalar) | Shift definitions |
| [`KALIP_APARAT_TANIMLARI`](#kalip_aparat_tanimlari) | Mold and fixture cards |
| [`MAKINALAR`](#makinalar) | Machine cards |
| [`MAKINA_HAREKETLERI`](#makina_hareketleri) | Machine maintenance and breakdown records |
| [`HIZMET_MASRAF_TIPLERI`](#hizmet_masraf_tipleri) | Service and expense type definitions |
| [`HIZMET_MASRAF_GRUPLARI`](#hizmet_masraf_gruplari) | Service and expense groups |
| [`HIZMET_SATIS_SOZLESMELERI`](#hizmet_satis_sozlesmeleri) | Service sales contracts |
| [`DAGITIM_ANAHTARI_TANIMLARI`](#dagitim_anahtari_tanimlari) | Expense allocation keys |
| [`ZIMMET_YERLERI`](#zimmet_yerleri) | Locations of fixed assets assigned to custody |
| [`E_FATURA_ISLEMLERI`](#e_fatura_islemleri) | Records of e-invoice sending and receiving operations |
| [`E_FATURA_TANIMLARI`](#e_fatura_tanimlari) | Company settings for e-invoice use |
| [`GTIP_TANIMLARI`](#gtip_tanimlari) | Customs tariff (GTIP) number definitions |
| [`YATIRIM_TESVIKLERI`](#yatirim_tesvikleri) | Investment incentive certificates |
| [`DIIB_TANIMLARI`](#diib_tanimlari) | Inward processing permits |
| [`SERVIS_HAREKETLERI`](#servis_hareketleri) | Technical service records |
| [`SERVIS_ISEMIRLERI`](#servis_isemirleri) | Technical service work orders |
| [`ZIYARET_HAREKETLERI`](#ziyaret_hareketleri) | Customer visit records |
| [`KIRALAMA_SOZLESMELERI`](#kiralama_sozlesmeleri) | Rental contracts |
| [`KARGO_GONDERILERI`](#kargo_gonderileri) | Courier shipment records |
| [`KARGO_TANIMLARI`](#kargo_tanimlari) | Courier company definitions |
| [`PERSONEL_GOREV_TANIMLARI`](#personel_gorev_tanimlari) | Employee job definitions |
| [`PERSONEL_UNVAN_TANIMLARI`](#personel_unvan_tanimlari) | Employee title definitions |
| [`PERSONEL_DEVAM_KONTROL`](#personel_devam_kontrol) | Employee entry and exit records |
| [`PERSONEL_ICRA_TANIMLARI`](#personel_icra_tanimlari) | Employees' wage garnishment files |
| [`PERSONEL_AVANS_TALEPLERI`](#personel_avans_talepleri) | Employee advance requests |
| [`PERSONEL_AILE_TANIMLARI`](#personel_aile_tanimlari) | Family members of employees |
| [`GENEL_PARAMETRELER`](#genel_parametreler) | General program settings |
| [`KULLANICI_GRUPLARI`](#kullanici_gruplari) | User groups |
| [`KULLANICI_ONAY_TANIMLARI`](#kullanici_onay_tanimlari) | Users' approval authorizations |
| [`PERIYODIK_EVRAKLAR`](#periyodik_evraklar) | Documents repeated at regular intervals |
| [`ILLER`](#iller) | List of provinces |
| [`ULKELER`](#ulkeler) | List of countries |
| [`ALINAN_TEKLIFLER`](#alinan_teklifler) | Quotations received from vendors |
| [`BAKIM_HAREKETLERI`](#bakim_hareketleri) | Service and maintenance operations |
| [`BAKIM_KABUL_HAREKETLERI`](#bakim_kabul_hareketleri) | Devices accepted for service |
| [`BAKIM_SOZLESME_HAREKETLERI`](#bakim_sozlesme_hareketleri) | Maintenance contracts |
| [`BAKIM_SARFIYATLARI`](#bakim_sarfiyatlari) | Materials and labor used in maintenance |
| [`E_IRSALIYE_DETAYLARI`](#e_irsaliye_detaylari) | E-delivery note, vehicle and driver details of delivery notes |
| [`CIHAZ_GRUPLARI`](#cihaz_gruplari) | Groups of serial-numbered devices |
| [`STOK_BAG_TANIMLARI`](#stok_bag_tanimlari) | Bundle definitions of items tracked by bundle |
| [`PROMOPUAN_TANIMLARI`](#promopuan_tanimlari) | Promotion point definitions |
| [`KIRALAMA_HAREKETLERI`](#kiralama_hareketleri) | Transactions of rental operations |
| [`TAKVIMLER`](#takvimler) | Working calendars |
| [`YUKLEME_KABUL`](#yukleme_kabul) | Vehicle loading and acceptance documents |
| [`YUKLEME_KABUL_DETAY`](#yukleme_kabul_detay) | Lines of loading and acceptance documents |

## ODEME_LISTESI

Prepared payment lists

**Primary key:** `ol_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ol_Guid` | uniqueidentifier |  | Key of the record |
| `ol_Carikodu` | nvarchar |  | Account code |
| `ol_Tutari` | float |  | Amount |
| `ol_OrtVadeTarih` | datetime |  | Average due date |
| `ol_CekList1` | nvarchar |  | Cheque 1 in the list |
| `ol_CekList2` | nvarchar |  | Cheque 2 in the list |
| `ol_CekList3` | nvarchar |  | Cheque 3 in the list |
| `ol_CekList4` | nvarchar |  | Cheque 4 in the list |
| `ol_CekList5` | nvarchar |  | Cheque 5 in the list |
| `ol_CekList6` | nvarchar |  | Cheque 6 in the list |
| `ol_CekList7` | nvarchar |  | Cheque 7 in the list |
| `ol_CekList8` | nvarchar |  | Cheque 8 in the list |
| `ol_CekList9` | nvarchar |  | Cheque 9 in the list |
| `ol_CekList10` | nvarchar |  | Cheque 10 in the list |
| `ol_OdenenTutar` | float |  | Paid amount |
| `ol_OdenenVade` | datetime |  | Paid due date |
| `ol_OdemeCinsi` | tinyint |  | Payment type |
| `ol_KasBankKd1` | nvarchar |  | Cash or bank code 1 |
| `ol_KasBankKd2` | nvarchar |  | Cash or bank code 2 |
| `ol_KasBankKd3` | nvarchar |  | Cash or bank code 3 |
| `ol_KasBankKd4` | nvarchar |  | Cash or bank code 4 |
| `ol_KasBankKd5` | nvarchar |  | Cash or bank code 5 |
| `ol_KasBankKd6` | nvarchar |  | Cash or bank code 6 |
| `ol_KasBankKd7` | nvarchar |  | Cash or bank code 7 |
| `ol_KasBankKd8` | nvarchar |  | Cash or bank code 8 |
| `ol_KasBankKd9` | nvarchar |  | Cash or bank code 9 |
| `ol_KasBankKd10` | nvarchar |  | Cash or bank code 10 |
| `ol_KesideYeri` | nvarchar |  | Place of issue |
| `ol_opsiyongun` | int |  | Option days |
| `ol_carigrup` | tinyint |  | Account group |
| `ol_caridovizcins` | tinyint |  | Account currency |
| `ol_srmmrkkodu` | nvarchar |  | Responsibility center code |
| `ol_karsisrmmrkkodu` | nvarchar |  | Contra responsibility center code |
| `ol_aciklama` | nvarchar |  | Description |
| `ol_onaylayankulno` | smallint |  | Number of the approving user |
| `ol_onayli_fl` | bit |  | 1 if approved |
| `ol_alacakfatevrtip` | tinyint |  | Credit invoice document type |
| `ol_alacakfatevrno_seri` | nvarchar |  | Credit invoice series |
| `ol_alacakfatevrno_sira` | int |  | Credit invoice number |
| `ol_alacakfat_uid` | uniqueidentifier |  | Key of the credit invoice |
| `ol_alacakfatvadetarihi` | datetime |  | Credit invoice due date |
| `ol_odemeevragi_uid` | uniqueidentifier |  | Key of the payment document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ol_Carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ol_Carikodu |
| `ol_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = ol_srmmrkkodu |
| `ol_onaylayankulno` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = ol_onaylayankulno |

## ODEME_TANIMLARI

Payment type definitions

**Primary key:** `odm_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `odm_Guid` | uniqueidentifier |  | Key of the record |
| `odm_kodu` | nvarchar |  | Code |
| `odm_tanimi` | nvarchar |  | Definition |

## ODEME_EMRI_ACILISLARI

Opening checks and promissory notes entered at the start of use

**Primary key:** `sca_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sca_Guid` | uniqueidentifier |  | Key of the record |
| `sca_firmano` | int |  | Company number |
| `sca_subeno` | int |  | Branch number |
| `sca_evrak_tip` | tinyint |  | Document type |
| `sca_evrakno_seri` | nvarchar |  | Document series |
| `sca_evrakno_sira` | int |  | Document sequence number |
| `sca_satir_no` | int |  | Line number |
| `sca_tarihi` | datetime |  | Date |
| `sca_tip` | tinyint |  | Type |
| `sca_cinsi` | tinyint |  | Type |
| `sca_normal_Iade` | tinyint |  | 0 normal, 1 return |
| `sca_tpoz` | tinyint |  | Payment position |
| `sca_ticaret_turu` | tinyint |  | Trade type |
| `sca_belge_no` | nvarchar |  | Document number |
| `sca_belge_tarih` | datetime |  | Document date |
| `sca_aciklama` | nvarchar |  | Description |
| `sca_satici_kodu` | nvarchar |  | Salesperson code |
| `sca_EXIMkodu` | nvarchar |  | Export or import file code |
| `sca_projekodu` | nvarchar |  | Project code |
| `sca_cari_cins` | tinyint |  | Account type |
| `sca_kod` | nvarchar |  | Code |
| `sca_ciro_cari_kodu` | nvarchar |  | Code of the account credited with the turnover |
| `sca_d_cins` | tinyint |  | Currency |
| `sca_d_kur` | float |  | Exchange rate |
| `sca_altd_kur` | float |  | Alternative currency exchange rate |
| `sca_grupno` | tinyint |  | Group number |
| `sca_srmrkkodu` | nvarchar |  | Responsibility center code |
| `sca_kasa_hizmet` | tinyint |  | Type of the contra account (cash, service, bank) |
| `sca_kasa_hizkod` | nvarchar |  | Code of the contra account |
| `sca_karsidcinsi` | tinyint |  | Currency of the offset account |
| `sca_karsid_kur` | float |  | Exchange rate of the offset account |
| `sca_karsidgrupno` | tinyint |  | Contra currency group number |
| `sca_karsisrmrkkodu` | nvarchar |  | Contra responsibility center code |
| `sca_miktari` | float |  | Quantity |
| `sca_meblag` | float |  | Amount |
| `sca_aratoplam` | float |  | Subtotal |
| `sca_vade` | int |  | Due date |
| `sca_ft_iskonto1` | float |  | Amount of discount 1 |
| `sca_ft_iskonto2` | float |  | Amount of discount 2 |
| `sca_ft_iskonto3` | float |  | Amount of discount 3 |
| `sca_ft_iskonto4` | float |  | Amount of discount 4 |
| `sca_ft_iskonto5` | float |  | Amount of discount 5 |
| `sca_ft_iskonto6` | float |  | Amount of discount 6 |
| `sca_ft_masraf1` | float |  | Amount of expense 1 |
| `sca_ft_masraf2` | float |  | Amount of expense 2 |
| `sca_ft_masraf3` | float |  | Amount of expense 3 |
| `sca_ft_masraf4` | float |  | Amount of expense 4 |
| `sca_stopaj` | float |  | Income tax withholding (stopaj) amount |
| `sca_vergipntr` | tinyint |  | Tax index |
| `sca_vergi1` | float |  | Tax 1 |
| `sca_vergi2` | float |  | Tax 2 |
| `sca_vergi3` | float |  | Tax 3 |
| `sca_vergi4` | float |  | Tax 4 |
| `sca_vergi5` | float |  | Tax 5 |
| `sca_vergi6` | float |  | Tax 6 |
| `sca_vergi7` | float |  | Tax 7 |
| `sca_vergi8` | float |  | Tax 8 |
| `sca_vergi9` | float |  | Tax 9 |
| `sca_vergi10` | float |  | Tax 10 |
| `sca_otvtutari` | float |  | Special consumption tax (OTV) amount |
| `sca_oivtutari` | float |  | Special communication tax (OIV) amount |
| `sca_fis_tarih` | datetime |  | Slip date |
| `sca_fis_sirano` | int |  | Slip sequence number |
| `sca_trefno` | nvarchar |  | Payment order reference number |
| `sca_sntck_poz` | tinyint |  | Position of the cheque or note |
| `sca_reftarihi` | datetime |  | Reference date |
| `sca_sip_uid` | uniqueidentifier |  | Key of the linked order line |
| `sca_ebelge_cinsi` | tinyint |  | Kind of e-document |
| `sca_uuid` | nvarchar |  | Universal document number (UUID) |
| `sca_adres_no` | int |  | Address number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sca_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = sca_firmano |
| `sca_satici_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = sca_satici_kodu |
| `sca_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = sca_projekodu |
| `sca_ciro_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sca_ciro_cari_kodu |
| `sca_srmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = sca_srmrkkodu |
| `sca_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | sip_Guid = sca_sip_uid |

## CARI_HAREKETLER_SATIS_MALIYETLERI

Cost of sales allocated to account transactions

**Primary key:** `stmly_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stmly_Guid` | uniqueidentifier |  | Key of the record |
| `stmly_ch_uid` | uniqueidentifier |  | Key of the account movement |
| `stmly_uretim_ana` | float |  | Production cost, main currency |
| `stmly_uretim_alt` | float |  | Production cost, alternative currency |
| `stmly_arastirmagelistirme_750_ana` | float |  | Research and development expense (750), main currency |
| `stmly_arastirmagelistirme_750_alt` | float |  | Research and development expense (750), alternative currency |
| `stmly_pazarlamasatis_760_ana` | float |  | Marketing and sales expense (760), main currency |
| `stmly_pazarlamasatis_760_alt` | float |  | Marketing and sales expense (760), alternative currency |
| `stmly_genelyonetim_770_ana` | float |  | General administration expense (770), main currency |
| `stmly_genelyonetim_770_alt` | float |  | General administration expense (770), alternative currency |
| `stmly_finansman_780_ana` | float |  | Finance expense (780), main currency |
| `stmly_finansman_780_alt` | float |  | Finance expense (780), alternative currency |
| `stmly_diger_ana` | float |  | Other expenses, main currency |
| `stmly_diger_alt` | float |  | Other expenses, alternative currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stmly_ch_uid` | [`CARI_HESAP_HAREKETLERI`](02-cari-hareketler.md#cari_hesap_hareketleri) | cha_Guid = stmly_ch_uid |

## STOK_BIRIMLERI

Unit name definitions

**Primary key:** `unit_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `unit_Guid` | uniqueidentifier |  | Key of the record |
| `unit_ismi` | nvarchar |  | Name |
| `unit_tipi` | tinyint |  | Type |
| `unit_UC_kod` | nvarchar |  | International unit code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `unit_UC_kod` | [`UNITCODE_TANIMLARI`](20-satis-stok-ve-sistem-ek.md#unitcode_tanimlari) | UC_kod = unit_UC_kod |

## BARKOD_ETIKET_TANIMLARI

Barcode label designs

**Primary key:** `BEP_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BEP_Guid` | uniqueidentifier |  | Key of the record |
| `BEP_No` | int |  | Number |
| `BEP_Aciklama` | nvarchar |  | Description |
| `BEP_EtiketYolAdi` | tinyint |  | Path of the label file |
| `BEP_BasimAdedi` | smallint |  | Number of prints |
| `BEP_DisProgram` | nvarchar |  | External program used |
| `BEP_DisProgramParam` | nvarchar |  | Parameter passed to the external program |
| `BEP_EAN13_DosyaAdi` | nvarchar |  | File name of the EAN13 barcode label |
| `BEP_EAN8_DosyaAdi` | nvarchar |  | File name of the EAN8 barcode label |
| `BEP_Ascii_DosyaAdi` | nvarchar |  | File name of the ASCII label |
| `BEP_UPCA_DosyaAdi` | nvarchar |  | File name of the UPC-A barcode label |
| `BEP_UPCE_DosyaAdi` | nvarchar |  | File name of the UPC-E barcode label |
| `BEP_Code39_DosyaAdi` | nvarchar |  | File name of the Code 39 barcode label |
| `BEP_BasimBeklemeSuresi` | tinyint |  | Waiting time between prints |
| `BEP_DosyaAdi` | nvarchar |  | File name |

## RAF_ADRESLERI

Shelf addresses within the warehouse

**Primary key:** `ra_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ra_Guid` | uniqueidentifier |  | Key of the record |
| `ra_kod` | nvarchar |  | Code |
| `ra_cins` | tinyint |  | Type |
| `ra_depo` | int |  | Warehouse number |
| `ra_koridor` | nvarchar |  | Aisle |
| `ra_yon` | tinyint |  | Direction |
| `ra_blok` | nvarchar |  | Block |
| `ra_kat` | nvarchar |  | Floor |
| `ra_en` | smallint |  | Width |
| `ra_boy` | smallint |  | Length |
| `ra_yukseklik` | smallint |  | Height |
| `ra_hacim` | int |  | Volume |
| `ra_kapasite` | int |  | Capacity |
| `ra_bolumsayisi` | tinyint |  | Section count |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ra_depo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = ra_depo |

## KONSINYE_HAREKETLERI

Movements of goods given and received on consignment

**Primary key:** `kon_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kon_Guid` | uniqueidentifier |  | Key of the record |
| `kon_firmano` | int |  | Company number |
| `kon_subeno` | int |  | Branch number |
| `kon_tarih` | datetime |  | Date |
| `kon_tip` | tinyint |  | Type |
| `kon_normal_iade` | tinyint |  | 0 normal, 1 return |
| `kon_evrakno_seri` | nvarchar |  | Document series |
| `kon_evrakno_sira` | int |  | Document sequence number |
| `kon_satirno` | int |  | Line number |
| `kon_belge_no` | nvarchar |  | Document number |
| `kon_belge_tarih` | datetime |  | Document date |
| `kon_stok_kod` | nvarchar |  | Stock code |
| `kon_cari_kod` | nvarchar |  | Account code |
| `kon_satici_kod` | nvarchar |  | Salesperson code |
| `kon_miktar` | float |  | Quantity |
| `kon_faturalanan` | float |  | Invoiced quantity |
| `kon_aciklama` | nvarchar |  | Description |
| `kon_giris_depo_no` | int |  | Warehouse the goods were received into |
| `kon_cikis_depo_no` | int |  | Warehouse the goods were issued from |
| `kon_malkabul_tarih` | datetime |  | Goods receipt date |
| `kon_sip_uid` | uniqueidentifier |  | Key of the linked order line |
| `kon_islemgoren` | float |  | Processed quantity |
| `kon_karkon_uid` | uniqueidentifier |  | Key of the contra consignment movement |
| `kon_netagirlik` | float |  | Net weight |
| `kon_brutagirlik` | float |  | Gross weight |
| `kon_rehinmiktari` | float |  | Deposit quantity |
| `kon_rehinfiyati` | float |  | Deposit price |
| `kon_miktar2` | float |  | Second quantity |
| `kon_islemgoren2` | float |  | Processed second quantity |
| `kon_sevk_adresno` | smallint |  | Sequence number of the shipping address |
| `kon_cari_srm_merkez` | nvarchar |  | Responsibility center on the account side |
| `kon_stok_srm_merkez` | nvarchar |  | Responsibility center on the stock side |
| `kon_cins` | tinyint |  | Type |
| `kon_evraktip` | tinyint |  | Document type |
| `kon_gider_kodu` | nvarchar |  | Expense code |
| `kon_irs_uid` | uniqueidentifier |  | Key of the delivery note line |
| `kon_yetkili_uid` | uniqueidentifier |  | Key of the account contact |
| `kon_nakliyedeposu` | int |  | Transport warehouse |
| `kon_nakliyedurumu` | tinyint |  | Transport status |
| `kons_parti_kodu` | nvarchar |  | Batch code |
| `kons_lot_no` | int |  | Lot number |
| `kons_projekodu` | nvarchar |  | Project code |
| `kons_har_doviz_cinsi` | tinyint |  | Transaction currency |
| `kons_har_doviz_kuru` | float |  | Exchange rate of the movement |
| `kons_alt_doviz_kuru` | float |  | Alternative currency exchange rate |
| `kons_odeme_op` | int |  | Payment plan number |
| `kons_birim_pntr` | tinyint |  | Index of the unit used |
| `kons_tutar` | float |  | Amount |
| `kons_iskonto1` | float |  | Amount of discount 1 |
| `kons_iskonto2` | float |  | Amount of discount 2 |
| `kons_iskonto3` | float |  | Amount of discount 3 |
| `kons_iskonto4` | float |  | Amount of discount 4 |
| `kons_iskonto5` | float |  | Amount of discount 5 |
| `kons_iskonto6` | float |  | Amount of discount 6 |
| `kons_masraf1` | float |  | Amount of expense 1 |
| `kons_masraf2` | float |  | Amount of expense 2 |
| `kons_masraf3` | float |  | Amount of expense 3 |
| `kons_masraf4` | float |  | Amount of expense 4 |
| `kons_vergi_pntr` | tinyint |  | Index of the tax rate |
| `kons_vergi` | float |  | Tax amount |
| `kons_otvtutari` | float |  | Special consumption tax (OTV) amount |
| `kons_fiyat_liste_no` | int |  | Price list number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kon_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = kon_firmano |
| `kon_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = kon_stok_kod |
| `kon_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = kon_cari_kod |
| `kon_satici_kod` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = kon_satici_kod |
| `kon_giris_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = kon_giris_depo_no |
| `kon_cikis_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = kon_cikis_depo_no |
| `kon_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | sip_Guid = kon_sip_uid |
| `kon_cari_srm_merkez` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = kon_cari_srm_merkez |
| `kon_stok_srm_merkez` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = kon_stok_srm_merkez |
| `kon_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | mye_Guid = kon_yetkili_uid |
| `kon_nakliyedeposu` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = kon_nakliyedeposu |
| `kons_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | pl_partikodu = kons_parti_kodu |
| `kons_odeme_op` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = kons_odeme_op |

## STOK_REZERVASYONLARI

Stock reserved for orders

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `stokrez_firmano` | int |  | Company number |
| `stokrez_subeno` | int |  | Branch number |
| `stokrez_tarih` | datetime |  | Date |
| `stokrez_evrakno_seri` | nvarchar |  | Document series |
| `stokrez_evrakno_sira` | int |  | Document sequence number |
| `stokrez_satirno` | int |  | Line number |
| `stokrez_stok_kod` | nvarchar |  | Stock code |
| `stokrez_depono` | int |  | Warehouse number |
| `stokrez_miktar` | float |  | Quantity |
| `stokrez_aciklama` | nvarchar |  | Description |
| `stokrez_durumu` | tinyint |  | Status |
| `stokrez_gecerliliktarihi` | datetime |  | Expiry date of validity |
| `stokrez_cari_kod` | nvarchar |  | Account code |
| `stokrez_parti_kodu` | nvarchar |  | Batch code |
| `stokrez_lot_no` | int |  | Lot number |
| `stokrez_kaynaktablo` | tinyint |  | Number of the source table |
| `stokrez_urungirisi_fl` | bit |  | 1 once the product has been received |
| `stokrez_teslimedilen` | float |  | Quantity delivered |
| `stokrez_alinan_on_odeme` | float |  | Prepayment received |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `stokrez_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = stokrez_firmano |
| `stokrez_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = stokrez_stok_kod |
| `stokrez_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = stokrez_depono |
| `stokrez_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = stokrez_cari_kod |
| `stokrez_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | pl_partikodu = stokrez_parti_kodu |

## TAMAMLAYICI_STOKLAR

Items suggested together with another item

**Primary key:** `ts_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ts_Guid` | uniqueidentifier |  | Key of the record |
| `ts_kodu` | nvarchar |  | Code |
| `ts_stokkodu` | nvarchar |  | Stock code |
| `ts_miktar` | float |  | Quantity |
| `ts_satirno` | int |  | Line number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ts_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = ts_stokkodu |

## PROMOSYON_TANIMLARI

Promotion definitions

**Primary key:** `Promo_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Promo_Guid` | uniqueidentifier |  | Key of the record |
| `Promo_kodu` | nvarchar |  | Code |
| `Promo_ismi` | nvarchar |  | Name |
| `Promo_SiraNo` | int |  | Sequence number |
| `Promo_stok_kriter_tipi` | tinyint |  | Item criterion type |
| `Promo_stok_kriter_yapisi` | nvarchar |  | Item criterion pattern |
| `Promo_musteri_kod_yapisi` | nvarchar |  | Customer code pattern |
| `Promo_stok_promosyon_tipi` | tinyint |  | Type of the item promotion |
| `Promo_belge_promosyon_tipi` | tinyint |  | Type of the document promotion |
| `Promo_zaman_promosyon_tipi` | tinyint |  | Type of the time promotion |
| `Promo_capraz_promosyon_tipi` | tinyint |  | Type of the cross promotion |
| `Promo_D1` | float |  | Promotion value 1 |
| `Promo_D2` | float |  | Promotion value 2 |
| `Promo_D3` | float |  | Promotion value 3 |
| `Promo_D4` | float |  | Promotion value 4 |
| `Promo_hediye_kodu` | nvarchar |  | Gift code |
| `Promo_baslangic_gunu` | datetime |  | Start day |
| `Promo_bitis_gunu` | datetime |  | End day |
| `Promo_uygulama_gunleri1` | bit |  | 1 if applied on weekday 1 |
| `Promo_uygulama_gunleri2` | bit |  | 1 if applied on weekday 2 |
| `Promo_uygulama_gunleri3` | bit |  | 1 if applied on weekday 3 |
| `Promo_uygulama_gunleri4` | bit |  | 1 if applied on weekday 4 |
| `Promo_uygulama_gunleri5` | bit |  | 1 if applied on weekday 5 |
| `Promo_uygulama_gunleri6` | bit |  | 1 if applied on weekday 6 |
| `Promo_uygulama_gunleri7` | bit |  | 1 if applied on weekday 7 |
| `Promo_gun_ici_baslangic_saati` | datetime |  | Start time within the day |
| `Promo_kasaya_gidecek_mesaj` | nvarchar |  | Message shown at the cash register |

## SIPARIS_ESLEME

Matching of orders with each other and with other records

**Primary key:** `se_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `se_Guid` | uniqueidentifier |  | Key of the record |
| `se_Talep_TabloId` | tinyint |  | Table number of the requesting document |
| `se_Talep_uid` | uniqueidentifier |  | Key of the requesting line |
| `se_Temin_TabloId` | tinyint |  | Table number of the supplying document |
| `se_Temin_uid` | uniqueidentifier |  | Key of the supplying line |
| `se_eslesen_miktar` | float |  | Matched quantity |
| `se_aciklama` | nvarchar |  | Description |
| `se_teslim_miktar` | float |  | Quantity delivered |
| `se_kayit_tipi` | tinyint |  | Record type |

## SIPARISLER_OZET

Order totals summarized by period

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `so_firmano` | int |  | Company number |
| `so_subeno` | int |  | Branch number |
| `so_Tipi` | tinyint |  | Type |
| `so_Kodu` | nvarchar |  | Code |
| `so_SrmMerkezi` | nvarchar |  | Responsibility center code |
| `so_ProjeKodu` | nvarchar |  | Project code |
| `so_Depo` | int |  | Warehouse number |
| `so_MaliYil` | int |  | Fiscal year |
| `so_Donem` | tinyint |  | Period |
| `so_HareketCins` | tinyint |  | Transaction kind |
| `so_TalepMiktar` | float |  | Requested quantity |
| `so_TalepKarsilanan` | float |  | Fulfilled requested quantity |
| `so_TalepKapanan` | float |  | Closed requested quantity |
| `so_TeminMiktar` | float |  | Supply quantity |
| `so_TeminKarsilanan` | float |  | Fulfilled supply quantity |
| `so_TeminKapanan` | float |  | Closed supply quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `so_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = so_firmano |
| `so_SrmMerkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = so_SrmMerkezi |
| `so_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = so_ProjeKodu |
| `so_Depo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = so_Depo |

## TEKLIF_TANIMLARI

Definitions for quotation headers

**Primary key:** `teklif_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `teklif_Guid` | uniqueidentifier |  | Key of the record |
| `teklif_kodu` | nvarchar |  | Code |
| `teklif_ismi` | nvarchar |  | Name |
| `teklif_aciklama` | nvarchar |  | Description |
| `teklif_proje` | nvarchar |  | Project |
| `teklif_srmmrk` | nvarchar |  | Responsibility center code |
| `teklif_sorumlu` | nvarchar |  | Responsible person |
| `teklif_baslangictarihi` | datetime |  | Start date |
| `teklif_gecerliliksuresi` | datetime |  | Expiry date |
| `teklif_istenenteslimtarihi` | datetime |  | Requested delivery date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `teklif_proje` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = teklif_proje |
| `teklif_srmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = teklif_srmmrk |

## KAPAMA_NEDENLERI_TANIMLARI

Reasons for closing orders and quotations

**Primary key:** `Kpm_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Kpm_Guid` | uniqueidentifier |  | Key of the record |
| `Kpm_kod` | nvarchar |  | Code |
| `Kpm_ismi` | nvarchar |  | Name |
| `Kpm_aciklama` | nvarchar |  | Description |

## FIRMA_KREDI_KARTI_TANIMLARI

The company's own credit cards

**Primary key:** `fkk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fkk_Guid` | uniqueidentifier |  | Key of the record |
| `fkk_firma_no` | int |  | Company number |
| `fkk_kod` | nvarchar |  | Code |
| `fkk_isim` | nvarchar |  | Name |
| `fkk_kartno` | nvarchar |  | Card number |
| `fkk_tip` | tinyint |  | Type |
| `fkk_cins` | tinyint |  | Type |
| `fkk_bagli_asil_kart_kodu` | nvarchar |  | Linked main card code |
| `fkk_bagli_banka_kodu` | nvarchar |  | Linked bank code |
| `fkk_bagli_cari_pers_kodu` | nvarchar |  | Linked account employee code |
| `fkk_sonkullanim_tarihi` | datetime |  | Last usage date |
| `fkk_hesap_kesim_gunu` | smallint |  | Statement day |
| `fkk_doviz_cinsi` | tinyint |  | Currency |
| `fkk_harcama_limiti` | float |  | Spending limit |
| `fkk_nakit_limiti` | float |  | Cash limit |
| `fkk_donem_ici_muh_kod` | nvarchar |  | Ledger code of the spending in the period |
| `fkk_gerceklesmis_donem_muh_kod` | nvarchar |  | Actual period ledger code |
| `fkk_bagli_kredi_kart_kod` | nvarchar |  | Linked credit card code |
| `fkk_durumu` | tinyint |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fkk_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = fkk_firma_no |
| `fkk_bagli_banka_kodu` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | ban_kod = fkk_bagli_banka_kodu |
| `fkk_bagli_cari_pers_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = fkk_bagli_cari_pers_kodu |

## BUTCELENEN_NAKIT_AKIS

Cash flow budget

**Primary key:** `bna_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bna_Guid` | uniqueidentifier |  | Key of the record |
| `bna_firmano` | int |  | Company number |
| `bna_giris_cikis` | tinyint |  | Whether it is a receipt or an issue |
| `bna_vade` | datetime |  | Due date |
| `bna_aciklama` | nvarchar |  | Description |
| `bna_tutar` | float |  | Amount |
| `bna_dovizcinsi` | tinyint |  | Currency |
| `bna_tamamlandi` | bit |  | 1 once completed |
| `bna_proje` | nvarchar |  | Project |
| `bna_srmmrk` | nvarchar |  | Responsibility center code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bna_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = bna_firmano |
| `bna_proje` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = bna_proje |
| `bna_srmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = bna_srmmrk |

## NAKIT_AKIS_TABLOSU

Cash flow statement definition

**Primary key:** `Nakak_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Nakak_Guid` | uniqueidentifier |  | Key of the record |
| `Nakak_naveritabani` | nvarchar |  | Database |
| `Nakak_nafirmano` | int |  | Company number |
| `Nakak_navade` | int |  | Due date |
| `Nakak_natip` | tinyint |  | Line type |
| `Nakak_naref` | nvarchar |  | Reference |
| `Nakak_naaciklama` | nvarchar |  | Description |
| `Nakak_natutar` | float |  | Amount, main currency |
| `Nakak_naAltDovTutar` | float |  | Amount, alternative currency |
| `Nakak_naOrjDovTutar` | float |  | Amount, original currency |
| `Nakak_nacaricins` | tinyint |  | Account type |
| `Nakak_nakod` | nvarchar |  | Account code |
| `Nakak_naisim` | nvarchar |  | Account name |
| `Nakak_naOrjDovCinsi` | tinyint |  | Original currency |
| `Nakak_proje` | nvarchar |  | Project |
| `Nakak_srmmrk` | nvarchar |  | Responsibility center code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Nakak_proje` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = Nakak_proje |
| `Nakak_srmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = Nakak_srmmrk |

## YEREL_BANKA_KODLARI

Bank and branch codes

**Primary key:** `bankkod_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bankkod_Guid` | uniqueidentifier |  | Key of the record |
| `bankkod_kod` | nvarchar |  | Code |
| `bankkod_subekodu` | nvarchar |  | Branch code |
| `bankkod_ilkodu` | nvarchar |  | Province code |
| `bankkod_bankadi` | nvarchar |  | Bank name |
| `bankkod_subeadi` | nvarchar |  | Branch name |

## HESAP_OZETI_ISLEM_KODLARI

Transaction codes used when importing bank statements

**Primary key:** `ehoz_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ehoz_Guid` | uniqueidentifier |  | Key of the record |
| `ehoz_bankahesapcinsi` | tinyint |  | Bank ledger account type |
| `ehoz_bankahesapkodu` | nvarchar |  | Bank ledger account code |
| `ehoz_satirno` | int |  | Line number |
| `ehoz_islemkodu` | nvarchar |  | Transaction code |
| `ehoz_islemaciklamasi` | nvarchar |  | Transaction description |
| `ehoz_karsihesapcinsi` | tinyint |  | Contra ledger account type |
| `ehoz_karsihesapkodu` | nvarchar |  | Contra ledger account code |
| `ehoz_karsihesapgrupno` | tinyint |  | Contra ledger account group number |
| `ehoz_evraktipi` | tinyint |  | Document type |
| `ehoz_evrakseri` | nvarchar |  | Document series |
| `ehoz_faturacirocarikodu` | nvarchar |  | Account credited with the turnover of the invoice |
| `ehoz_srmmrk` | nvarchar |  | Responsibility center code |
| `ehoz_proje` | nvarchar |  | Project |
| `ehoz_satici_kodu` | nvarchar |  | Salesperson code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ehoz_faturacirocarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ehoz_faturacirocarikodu |
| `ehoz_srmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = ehoz_srmmrk |
| `ehoz_proje` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = ehoz_proje |
| `ehoz_satici_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = ehoz_satici_kodu |

## MUHASEBE_FISLERI_OZET

Accounting slip totals summarized by period

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mfo_firmano` | int |  | Company number |
| `mfo_subeno` | int |  | Branch number |
| `mfo_HesapKodu` | nvarchar |  | Account code |
| `mfo_FisTuru` | tinyint |  | Slip type |
| `mfo_ProjeKodu` | nvarchar |  | Project code |
| `mfo_SrmMerkezi` | nvarchar |  | Responsibility center code |
| `mfo_MaliYil` | int |  | Fiscal year |
| `mfo_Donem` | tinyint |  | Period |
| `mfo_Grp0_B_Meblag` | float |  | Debit amount of group 0 |
| `mfo_Grp1_B_Meblag` | float |  | Debit amount of group 1 |
| `mfo_Grp2_B_Meblag` | float |  | Debit amount of group 2 |
| `mfo_Grp3_B_Meblag` | float |  | Debit amount of group 3 |
| `mfo_Grp4_B_Meblag` | float |  | Debit amount of group 4 |
| `mfo_Grp5_B_Meblag` | float |  | Debit amount of group 5 |
| `mfo_Grp6_B_Meblag` | float |  | Debit amount of group 6 |
| `mfo_Grp0_A_Meblag` | float |  | Credit amount of group 0 |
| `mfo_Grp1_A_Meblag` | float |  | Credit amount of group 1 |
| `mfo_Grp2_A_Meblag` | float |  | Credit amount of group 2 |
| `mfo_Grp3_A_Meblag` | float |  | Credit amount of group 3 |
| `mfo_Grp4_A_Meblag` | float |  | Credit amount of group 4 |
| `mfo_Grp5_A_Meblag` | float |  | Credit amount of group 5 |
| `mfo_Grp6_A_Meblag` | float |  | Credit amount of group 6 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mfo_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = mfo_firmano |
| `mfo_HesapKodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = mfo_HesapKodu |
| `mfo_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = mfo_ProjeKodu |
| `mfo_SrmMerkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = mfo_SrmMerkezi |

## MALI_TABLOLAR

Definitions of financial statements such as the balance sheet and income statement

**Primary key:** `mt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mt_Guid` | uniqueidentifier |  | Key of the record |
| `mt_Tablo` | tinyint |  | Table number |
| `mt_Sirano` | int |  | Sequence number |
| `mt_DilAciklamasiT` | nvarchar |  | Turkish description |
| `mt_DilAciklamasiE` | nvarchar |  | English description |
| `mt_DilAciklamasiG` | nvarchar |  | German description |
| `mt_Tipi` | int |  | Type |
| `mt_HesapVeyaFormul` | nvarchar |  | Ledger account code or formula |
| `mt_Giris` | float |  | Amount of the period |
| `mt_EskiDonem` | float |  | Amount of the previous period |
| `mt_Seviye` | int |  | Level |

## ENFLASYON_ENDEKSLERI

Indices used for inflation adjustment

**Primary key:** `end_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `end_Guid` | uniqueidentifier |  | Key of the record |
| `end_no` | tinyint |  | Number |
| `end_yil` | smallint |  | Year |
| `end_ay` | smallint |  | Month |
| `end_deger` | float |  | Value |

## E_DEFTER_HAREKETLERI

E-ledger submission records

**Primary key:** `edefter_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `edefter_Guid` | uniqueidentifier |  | Key of the record |
| `edefter_firmano` | int |  | Company number |
| `edefter_maliyil` | int |  | Fiscal year |
| `edefter_malidonem` | int |  | Fiscal period |
| `edefter_donemsirano` | int |  | Period sequence number |
| `edefter_maliyilsirano` | int |  | Fiscal year sequence number |
| `edefter_dosyalamaperiyodu` | tinyint |  | Filing period |
| `edefter_aktifgrup` | tinyint |  | Active group |
| `edefter_aciklama` | nvarchar |  | Description |
| `edefter_zamandamgasifl` | bit |  | 1 if there is a time stamp |
| `edefter_ilktarih` | datetime |  | First date |
| `edefter_sontarih` | datetime |  | Last date |
| `edefter_ilkyevmiye` | int |  | First journal number |
| `edefter_sonyevmiye` | int |  | Last journal number |
| `edefter_dosyaboyutu` | float |  | File size |
| `edefter_olusturuldu` | bit |  | 1 once the file has been created |
| `edefter_onayliberatalindi` | bit |  | 1 once the approved certificate has been received |
| `edefter_olusturulsun` | tinyint |  | 1 if it is to be created |
| `edefter_ilkmuteselsilno` | int |  | First consecutive number |
| `edefter_sonmuteselsilno` | int |  | Last consecutive number |
| `edefter_sube_adi` | nvarchar |  | Branch name |
| `edefter_sube_no` | int |  | Branch number |
| `edefter_doviz_tipi` | tinyint |  | Currency |
| `edefter_gib_yev_durum_kod` | nvarchar |  | Tax office status code of the journal |
| `edefter_gib_yev_durum_aciklama` | nvarchar |  | Tax office status description of the journal |
| `edefter_gib_keb_durum_kod` | nvarchar |  | Tax office status code of the general ledger |
| `edefter_gib_keb_durum_aciklama` | nvarchar |  | Tax office status description of the general ledger |
| `edefter_borc_toplam` | float |  | Debit total |
| `edefter_alacak_toplam` | float |  | Credit total |
| `edefter_yevmiye_hash` | nvarchar |  | Journal hash |
| `edefter_yevmiye_zip_hash` | nvarchar |  | Hash of the compressed journal |
| `edefter_yevmiye_berat_hash` | nvarchar |  | Journal certificate hash |
| `edefter_kebir_hash` | nvarchar |  | General ledger hash |
| `edefter_kebir_zip_hash` | nvarchar |  | Hash of the compressed general ledger |
| `edefter_kebir_berat_hash` | nvarchar |  | General ledger certificate hash |
| `edefter_yevmiye_berat_uid` | uniqueidentifier |  | Key of the journal certificate |
| `edefter_kebir_berat_uid` | uniqueidentifier |  | Key of the general ledger certificate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `edefter_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = edefter_firmano |

## ISLETME_HAREKETLERI

Entries of the simplified business ledger (isletme defteri)

**Primary key:** `dfis_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dfis_Guid` | uniqueidentifier |  | Key of the record |
| `dfis_firmano` | int |  | Company number |
| `dfis_subeno` | int |  | Branch number |
| `dfis_maliyil` | int |  | Fiscal year |
| `dfis_tarih` | datetime |  | Date |
| `dfis_hesap_kod` | nvarchar |  | Account code |
| `dfis_aciklama1` | nvarchar |  | Description |
| `dfis_meblag0` | float |  | Amount in currency group 0 |
| `dfis_meblag1` | float |  | Amount in currency group 1 |
| `dfis_meblag2` | float |  | Amount in currency group 2 |
| `dfis_meblag3` | float |  | Amount in currency group 3 |
| `dfis_meblag4` | float |  | Amount in currency group 4 |
| `dfis_meblag5` | float |  | Amount in currency group 5 |
| `dfis_meblag6` | float |  | Amount in currency group 6 |
| `dfis_fevraktarih` | datetime |  | Document date |
| `dfis_ticari_tip` | tinyint |  | Trade type |
| `dfis_ticari_evraktip` | tinyint |  | Type of the document that generated the slip |
| `dfis_evrakno_seri` | nvarchar |  | Document series |
| `dfis_evrakno_sira` | int |  | Document sequence number |
| `dfis_evraktip` | tinyint |  | Document type |
| `dfis_vergiDairesiKodu` | nvarchar |  | Tax office code |
| `dfis_tcknVkn` | nvarchar |  | National ID or tax number |
| `dfis_ad` | nvarchar |  | Name |
| `dfis_soyad` | nvarchar |  | Surname |
| `dfis_miktar` | float |  | Quantity |
| `dfis_birimKodu` | nvarchar |  | Unit code |
| `dfis_kismiTevkifatKodu` | nvarchar |  | Partial tax withholding code |
| `dfis_kismiTevkifatOrani` | float |  | Partial tax withholding rate |
| `dfis_stopajKodu` | nvarchar |  | Withholding tax code |
| `dfis_stopajOrani` | float |  | Withholding tax rate |
| `dfis_stopajTutari` | float |  | Income tax withholding (stopaj) amount |
| `dfis_giderBelgeTuruKodu` | nvarchar |  | Expense document type code |
| `dfis_alisTuruKodu` | nvarchar |  | Purchase type code |
| `dfis_giderKayitTuruKodu` | nvarchar |  | Expense record type code |
| `dfis_odemeTuruKodu` | nvarchar |  | Payment type code |
| `dfis_gelirBelgeTuruKodu` | nvarchar |  | Income document type code |
| `dfis_satisTuruKodu` | nvarchar |  | Sales type code |
| `dfis_gelirKayitTuruKodu` | nvarchar |  | Income record type code |
| `dfis_tamIstisnaKodu` | nvarchar |  | Full exemption code |
| `dfis_belgeTutari` | float |  | Document amount |
| `dfis_krediKartiTutari` | float |  | Amount paid by credit card |
| `dfis_nihaiTuketici` | bit |  | 1 for a sale to an end consumer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dfis_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = dfis_firmano |
| `dfis_hesap_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = dfis_hesap_kod |

## ISLETME_HESAP_PLANI

Chart of accounts of the simplified business ledger

**Primary key:** `dinm_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dinm_Guid` | uniqueidentifier |  | Key of the record |
| `dinm_hesap_kod` | nvarchar |  | Account code |
| `dinm_hesap_isim1` | nvarchar |  | Ledger account name 1 |
| `dinm_hesap_isim2` | nvarchar |  | Ledger account name 2 |
| `dinm_doviz_cinsi` | tinyint |  | Currency |
| `dinm_kurfarki_fl` | bit |  | 1 if exchange differences are calculated |
| `dinm_sorum_merk` | tinyint |  | Responsibility center |
| `dinm_kilittarihi` | datetime |  | Lock date |
| `dinm_hes_dav_bicimi` | tinyint |  | Behaviour of the ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dinm_hesap_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = dinm_hesap_kod |

## VERGI_DAIRELERI

List of tax offices

**Primary key:** `Vgd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Vgd_Guid` | uniqueidentifier |  | Key of the record |
| `Vgd_orj_kod` | nvarchar |  | Official code |
| `Vgd_adi` | nvarchar |  | Name |
| `Vgd_cadde` | nvarchar |  | Street (cadde) |
| `Vgd_mahalle` | nvarchar |  | Neighborhood |
| `Vgd_sokak` | nvarchar |  | Side street (sokak) |
| `Vgd_Semt` | nvarchar |  | Quarter |
| `Vgd_Apt_No` | nvarchar |  | Building number |
| `Vgd_Daire_No` | nvarchar |  | Door number |
| `Vgd_posta_Kodu` | nvarchar |  | Postal code |
| `Vgd_Ilce` | nvarchar |  | District |
| `Vgd_Il` | nvarchar |  | Province |
| `Vgd_Ulke` | nvarchar |  | Country |
| `Vgd_Adres_kodu` | nvarchar |  | Address code |
| `Vgd_TelUlkeKodu` | nvarchar |  | Telephone country code |
| `Vgd_TelBolgeKodu` | nvarchar |  | Phone region code |
| `Vgd_TelNo1` | nvarchar |  | Phone number 1 |
| `Vgd_TelNo2` | nvarchar |  | Phone number 2 |
| `Vgd_FaxNo` | nvarchar |  | Fax number |
| `Vgd_ModemNo` | nvarchar |  | Modem number |
| `Vgd_Kodu` | nvarchar |  | Code |

## VERGI_TAHAKKUKLARI

Tax accrual records

**Primary key:** `fh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `fh_Guid` | uniqueidentifier |  | Key of the record |
| `fh_firmano` | int |  | Company number |
| `fh_tarih` | datetime |  | Date |
| `fh_islem` | smallint |  | Comparison operator |
| `fh_donem` | smallint |  | Period |
| `fh_tutar` | float |  | Amount |
| `fh_tip` | tinyint |  | Type |
| `fh_evrno_seri` | nvarchar |  | Document series |
| `fh_evrno_sira` | int |  | Document sequence number |
| `fh_sekli` | tinyint |  | Form |
| `fh_aciklama` | nvarchar |  | Description |
| `fh_yeri` | nvarchar |  | Place |
| `fh_matrah` | float |  | Tax base |
| `fh_mahsup` | float |  | Offset |
| `fh_SatirNo` | int |  | Line number |
| `fh_Vade` | datetime |  | Due date |
| `fh_OdemeNo` | nvarchar |  | Payment number |
| `fh_TahakkukNo` | nvarchar |  | Accrual number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `fh_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = fh_firmano |

## ISEMRI_STOK_TUKETIMLERI

Items consumed by work orders

**Primary key:** `tkt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `tkt_Guid` | uniqueidentifier |  | Key of the record |
| `tkt_isemri` | nvarchar |  | Work order code |
| `tkt_satirno` | int |  | Line number |
| `tkt_stokkodu` | nvarchar |  | Stock code |
| `tkt_fasoncukodu` | nvarchar |  | Subcontractor code |
| `tkt_IsmerkeziKodu` | nvarchar |  | Work center code |
| `tkt_miktari` | float |  | Quantity |
| `tkt_DegerAna` | float |  | Value, main currency |
| `tkt_DegerAlt` | float |  | Value, alternative currency |
| `tkt_DegerOrj` | float |  | Value, original currency |
| `tkt_UretimStokKodu` | nvarchar |  | Production item code |
| `tkt_UretimMiktari` | float |  | Production quantity |
| `tkt_birimpntr` | tinyint |  | Unit index |
| `tkt_Uretimbirimpntr` | tinyint |  | Index of the production unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `tkt_isemri` | [`ISEMIRLERI`](09-uretim.md#isemirleri) | is_Kod = tkt_isemri |
| `tkt_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = tkt_stokkodu |
| `tkt_fasoncukodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = tkt_fasoncukodu |
| `tkt_IsmerkeziKodu` | [`IS_MERKEZLERI`](09-uretim.md#is_merkezleri) | IsM_Kodu = tkt_IsmerkeziKodu |
| `tkt_UretimStokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = tkt_UretimStokKodu |

## ISEMRI_MUHASEBE_GRUPLARI

Work order accounting groups

**Primary key:** `ismuh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ismuh_Guid` | uniqueidentifier |  | Key of the record |
| `ismuh_kod` | nvarchar |  | Code |
| `ismuh_ismi` | nvarchar |  | Name |
| `ismuh_muh_kod` | nvarchar |  | G/L account code |
| `ismuh_StokBirikMuhKod` | nvarchar |  | Item accumulated ledger code |
| `ismuh_HizmetBirikMuhKod` | nvarchar |  | Service accumulated ledger code |
| `ismuh_StokYansitMuhKod` | nvarchar |  | Item allocation ledger code |
| `ismuh_HizmetYansitMuhKo` | nvarchar |  | Ledger code of the service allocation |
| `ismuh_yarimamulbirikimmuhko` | nvarchar |  | Ledger code of the semi-finished product accumulation |
| `ismuh_yarimamulyansitmamuhko` | nvarchar |  | Ledger code of the semi-finished product allocation |
| `ismuh_MakineMalYanMuhKo` | nvarchar |  | Ledger code of the machine cost allocation |
| `ismuh_ElemanMalYanMuhKo` | nvarchar |  | Ledger code of the labour cost allocation |
| `ismuh_YariMamulMuhKod` | nvarchar |  | Ledger code of the semi-finished product |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ismuh_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = ismuh_muh_kod |

## ISMERKEZI_GRUPLARI

Work center groups

**Primary key:** `imgr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `imgr_Guid` | uniqueidentifier |  | Key of the record |
| `imgr_kod` | nvarchar |  | Code |
| `imgr_isim` | nvarchar |  | Name |

## URUN_ROTA_DETAYLARI

Detail lines of the product routing

**Primary key:** `urd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `urd_Guid` | uniqueidentifier |  | Key of the record |
| `urd_BagliRota_uid` | uniqueidentifier |  | Key of the linked routing |
| `urd_DetaySatirNo` | int |  | Detail line number |
| `urd_KriterDegeri1` | tinyint |  | Criterion value 1 |
| `urd_KriterDegeri2` | tinyint |  | Criterion value 2 |
| `urd_KriterDegeri3` | tinyint |  | Criterion value 3 |
| `urd_MaxDeger1` | float |  | Maximum value 1 |
| `urd_MaxDeger2` | float |  | Maximum value 2 |
| `urd_MaxDeger3` | float |  | Maximum value 3 |
| `urd_MinDeger1` | float |  | Minimum value 1 |
| `urd_MinDeger2` | float |  | Minimum value 2 |
| `urd_MinDeger3` | float |  | Minimum value 3 |
| `urd_ismerkezi_tipi` | tinyint |  | Work center type |
| `urd_IsmerkeziveyaGrupKod` | nvarchar |  | Code of the work center or work center group |
| `urd_SabitHazirlikSuresi` | int |  | Fixed setup time |
| `urd_DegiskenOperasyonSuresi` | int |  | Variable time per unit |
| `urd_UretimMiktari` | float |  | Production quantity |
| `urd_SabitOperasyonSuresi` | int |  | Fixed operation duration |
| `urd_CikisPartiMiktari` | float |  | Exit lot quantity |
| `urd_HazirlikElemanIhtiyaci` | float |  | Workers needed for setup |
| `urd_OperasyonElemanIhtiyaci` | float |  | Workers needed for the operation |
| `urd_Aciklama` | nvarchar |  | Description |
| `urd_CalisanSayisi` | smallint |  | Worker count |
| `urd_KalipKodu` | nvarchar |  | Mould code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `urd_BagliRota_uid` | [`URUN_ROTALARI`](09-uretim.md#urun_rotalari) | URt_Guid = urd_BagliRota_uid |
| `urd_KalipKodu` | [`KALIP_APARAT_TANIMLARI`](#kalip_aparat_tanimlari) | klp_kodu = urd_KalipKodu |

## URUN_RECETE_REVIZYONLARI

Revisions of the product recipe

**Primary key:** `urr_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `urr_Guid` | uniqueidentifier |  | Key of the record |
| `urr_anatipi` | tinyint |  | Main type |
| `urr_anakod` | nvarchar |  | Main product code |
| `urr_tanimkod` | nvarchar |  | Definition code |
| `urr_cinsi` | tinyint |  | Type |
| `urr_recete_degisti` | bit |  | 1 if the recipe changed |
| `urr_rota_degisti` | bit |  | 1 if the routing changed |
| `urr_recete_revizyon_no` | int |  | Recipe revision number |
| `urr_rota_revizyon_no` | int |  | Routing revision number |
| `urr_revizyon_tarihi` | datetime |  | Revision date |
| `urr_revizyon_aciklama` | nvarchar |  | Revision description |
| `urr_rec_anakod` | nvarchar |  | Main product code of the recipe |
| `urr_rec_tanimkod` | nvarchar |  | Recipe definition code |
| `urr_rec_anabirim` | tinyint |  | Main unit of the recipe |
| `urr_rec_tuketim_kod` | nvarchar |  | Code of the item consumed in the recipe |
| `urr_rec_tuketim_miktar` | float |  | Quantity consumed in the recipe |
| `urr_rec_tuketim_birim` | tinyint |  | Consumption unit in the recipe |
| `urr_rec_satirno` | int |  | Recipe line number |
| `urr_rec_depono` | int |  | Warehouse number in the recipe |
| `urr_rec_fireyuzde` | float |  | Waste percentage in the recipe |
| `urr_URt_RotaUrunKodu` | nvarchar |  | Product code of the routing |
| `urr_URt_SatirNo` | int |  | Routing line number |
| `urr_URt_OpKod` | nvarchar |  | Operation code in the routing |
| `urr_URt_ismerkeziveyaGrupKod` | nvarchar |  | Work center or group code in the routing |
| `urr_URt_UretimMiktari` | float |  | Production quantity in the routing |
| `urr_URt_KalipKodu` | nvarchar |  | Mould code in the routing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `urr_rec_anakod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = urr_rec_anakod |
| `urr_rec_tuketim_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = urr_rec_tuketim_kod |
| `urr_URt_OpKod` | [`URETIM_OPERASYONLARI`](09-uretim.md#uretim_operasyonlari) | Op_Kodu = urr_URt_OpKod |

## URETIM_TALEPLERI

Production requests

**Primary key:** `utl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `utl_Guid` | uniqueidentifier |  | Key of the record |
| `utl_firmano` | int |  | Company number |
| `utl_subeno` | int |  | Branch number |
| `utl_tarihi` | datetime |  | Date |
| `utl_teslim_tarihi` | datetime |  | Requested delivery date |
| `utl_evrak_seri` | nvarchar |  | Document series |
| `utl_evrak_sira` | int |  | Document sequence number |
| `utl_satir_no` | int |  | Line number |
| `utl_belge_no` | nvarchar |  | Document number |
| `utl_belge_tarihi` | datetime |  | Document date |
| `utl_Sor_Merk` | nvarchar |  | Responsibility center code |
| `utl_Stok_kodu` | nvarchar |  | Stock code |
| `utl_Satici_Kodu` | nvarchar |  | Salesperson code |
| `utl_miktari` | float |  | Quantity |
| `utl_planlanan_miktar` | float |  | Planned quantity |
| `utl_aciklama` | nvarchar |  | Description |
| `utl_depo_no` | int |  | Warehouse number |
| `utl_kapat_fl` | bit |  | 1 if closed |
| `utl_projekodu` | nvarchar |  | Project code |
| `utl_parti_kodu` | nvarchar |  | Batch code |
| `utl_lot_no` | int |  | Lot number |
| `utl_sip_uid` | uniqueidentifier |  | Key of the linked order line |
| `utl_kapatmanedenkod` | nvarchar |  | Code of the closing reason |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `utl_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = utl_firmano |
| `utl_Sor_Merk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = utl_Sor_Merk |
| `utl_Stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = utl_Stok_kodu |
| `utl_Satici_Kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = utl_Satici_Kodu |
| `utl_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = utl_depo_no |
| `utl_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = utl_projekodu |
| `utl_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | pl_partikodu = utl_parti_kodu |
| `utl_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | sip_Guid = utl_sip_uid |
| `utl_kapatmanedenkod` | [`KAPAMA_NEDENLERI_TANIMLARI`](#kapama_nedenleri_tanimlari) | Kpm_kod = utl_kapatmanedenkod |

## URETIM_HATALARI

Production defect definitions

**Primary key:** `uh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `uh_Guid` | uniqueidentifier |  | Key of the record |
| `uh_kod` | nvarchar |  | Code |
| `uh_aciklama` | nvarchar |  | Description |

## URETIM_OPERASYON_HATALARI

Defects that occurred in operations

**Primary key:** `oph_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `oph_Guid` | uniqueidentifier |  | Key of the record |
| `oph_OpTamam_uid` | uniqueidentifier |  | Key of the operation movement |
| `oph_HataKodlari` | nvarchar |  | Error codes |
| `oph_Personel` | nvarchar |  | Employee |
| `oph_Tarih` | datetime |  | Date |
| `oph_HataliMiktar` | float |  | Defective quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `oph_OpTamam_uid` | [`URETIM_OPERASYON_HAREKETLERI`](09-uretim.md#uretim_operasyon_hareketleri) | OpT_Guid = oph_OpTamam_uid |

## VARDIYALAR

Shift definitions

**Primary key:** `vardiya_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `vardiya_Guid` | uniqueidentifier |  | Key of the record |
| `vardiya_kodu` | nvarchar |  | Code |
| `vardiya_ismi` | nvarchar |  | Name |
| `vardiya_adedi` | tinyint |  | Quantity |
| `vardiya_renk` | int |  | Colour |
| `vardiya_ekkazancno` | tinyint |  | Additional earning number |
| `vardiya_tolerans` | int |  | Tolerance |
| `vardiya_vbassaat1` | datetime |  | Start time of shift 1 |
| `vardiya_vbassaat2` | datetime |  | Start time of shift 2 |
| `vardiya_vbassaat3` | datetime |  | Start time of shift 3 |
| `vardiya_vbassaat4` | datetime |  | Start time of shift 4 |
| `vardiya_vbitsaat1` | datetime |  | End time of shift 1 |
| `vardiya_vbitsaat2` | datetime |  | End time of shift 2 |
| `vardiya_vbitsaat3` | datetime |  | End time of shift 3 |
| `vardiya_vbitsaat4` | datetime |  | End time of shift 4 |
| `vardiya_vmobassaat1_1` | datetime |  | Start of the first break in shift 1 |
| `vardiya_vmobassaat1_2` | datetime |  | Start of the first break in shift 2 |
| `vardiya_vmobassaat1_3` | datetime |  | Start of the first break in shift 3 |
| `vardiya_vmobassaat1_4` | datetime |  | Start of the first break in shift 4 |
| `vardiya_vmobitsaat1_1` | datetime |  | End of the first break in shift 1 |
| `vardiya_vmobitsaat1_2` | datetime |  | End of the first break in shift 2 |
| `vardiya_vmobitsaat1_3` | datetime |  | End of the first break in shift 3 |
| `vardiya_vmobitsaat1_4` | datetime |  | End of the first break in shift 4 |
| `vardiya_vmobassaat2_1` | datetime |  | Start of the second break in shift 1 |
| `vardiya_vmobassaat2_2` | datetime |  | Start of the second break in shift 2 |
| `vardiya_vmobassaat2_3` | datetime |  | Start of the second break in shift 3 |
| `vardiya_vmobassaat2_4` | datetime |  | Start of the second break in shift 4 |
| `vardiya_vmobitsaat2_1` | datetime |  | End of the second break in shift 1 |
| `vardiya_vmobitsaat2_2` | datetime |  | End of the second break in shift 2 |
| `vardiya_vmobitsaat2_3` | datetime |  | End of the second break in shift 3 |
| `vardiya_vmobitsaat2_4` | datetime |  | End of the second break in shift 4 |

## KALIP_APARAT_TANIMLARI

Mold and fixture cards

**Primary key:** `klp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `klp_Guid` | uniqueidentifier |  | Key of the record |
| `klp_kodu` | nvarchar |  | Code |
| `klp_adi` | nvarchar |  | Name |
| `klp_urunkodu` | nvarchar |  | Product code |
| `klp_uretim_miktari` | float |  | Production quantity |
| `klp_aktif_fl` | bit |  | 1 if active |
| `klp_calisma_takvimkodu` | nvarchar |  | Working calendar code |
| `klp_kurulum_vardiya_nosu1` | bit |  | 1 if setup is possible in shift 1 |
| `klp_kurulum_vardiya_nosu2` | bit |  | 1 if setup is possible in shift 2 |
| `klp_kurulum_vardiya_nosu3` | bit |  | 1 if setup is possible in shift 3 |
| `klp_kurulum_vardiya_nosu4` | bit |  | 1 if setup is possible in shift 4 |
| `klp_kurulum_suresi` | int |  | Setup duration |
| `klp_kurulum_yetkilisi` | nvarchar |  | Setup person in charge |
| `klp_bakim_yetkilisi` | nvarchar |  | Maintenance person in charge |
| `klp_srmmrk_kodu` | nvarchar |  | Responsibility center code |
| `klp_master_kalip_kodu` | nvarchar |  | Master mould code |
| `klp_sabit_kiymet_kodu` | nvarchar |  | Fixed asset code |
| `klp_bakim_periyodu` | smallint |  | Maintenance period |
| `klp_son_bakim_tarihi` | datetime |  | Last maintenance date |
| `klp_renk` | int |  | Colour |
| `klp_yolluk_fire_katsayisi` | float |  | Runner waste coefficient |
| `klp_goz_sayisi` | smallint |  | Cavity count |
| `klp_imalatci_kodu` | nvarchar |  | Manufacturer code |
| `klp_imal_tarihi` | datetime |  | Production date |
| `klp_en` | int |  | Width |
| `klp_boy` | int |  | Length |
| `klp_yukseklik` | int |  | Height |
| `klp_agirlik` | float |  | Weight |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `klp_urunkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = klp_urunkodu |
| `klp_calisma_takvimkodu` | [`TAKVIMLER`](#takvimler) | takvim_kodu = klp_calisma_takvimkodu |
| `klp_srmmrk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = klp_srmmrk_kodu |

## MAKINALAR

Machine cards

**Primary key:** `mak_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mak_Guid` | uniqueidentifier |  | Key of the record |
| `mak_kod` | nvarchar |  | Code |
| `mak_ozel_isim` | nvarchar |  | Custom name |
| `mak_grup_kod` | nvarchar |  | Group code |
| `mak_altar` | datetime |  | Purchase date |
| `mak_fiat` | float |  | Purchase price |
| `mak_bakim` | float |  | Maintenance |
| `mak_sonbakim_tarih` | datetime |  | Last maintenance date |
| `mak_bakim_sure` | smallint |  | Maintenance duration |
| `mak_ariza` | bit |  | Fault |
| `mak_mesgul_sure` | float |  | Busy duration |
| `mak_topcal_sure` | float |  | Total working duration |
| `mak_servis_kod` | nvarchar |  | Service code |
| `mak_atik_kod` | nvarchar |  | Idle asset code |
| `mak_masraf` | float |  | Expense |
| `mak_bek_sure` | float |  | Waiting duration |
| `mak_aciklama` | nvarchar |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mak_grup_kod` | [`MAKINA_GRUPLARI`](18-uretim-bakim-ve-servis-ek.md#makina_gruplari) | makg_kodu = mak_grup_kod |

## MAKINA_HAREKETLERI

Machine maintenance and breakdown records

**Primary key:** `mkh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `mkh_Guid` | uniqueidentifier |  | Key of the record |
| `mkh_Evrno_seri` | nvarchar |  | Document series |
| `mkh_Evrno_Sira` | int |  | Document sequence number |
| `mkh_Satir_no` | int |  | Line number |
| `mkh_mak_kodu` | nvarchar |  | Machine code |
| `mkh_Mak_srn_kodu` | nvarchar |  | Machine problem code |
| `mkh_Durma_zaman` | datetime |  | Stop time |
| `mkh_Kalkma_zaman` | datetime |  | Restart time |
| `mkh_Aciklama` | nvarchar |  | Description |
| `mkh_Yetkiliop` | nvarchar |  | Operator in charge |
| `mkh_Bakimelm` | nvarchar |  | Maintenance worker |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `mkh_mak_kodu` | [`MAKINALAR`](#makinalar) | mak_kod = mkh_mak_kodu |
| `mkh_Mak_srn_kodu` | [`MAKINA_SORUNLARI`](18-uretim-bakim-ve-servis-ek.md#makina_sorunlari) | mks_kod = mkh_Mak_srn_kodu |

## HIZMET_MASRAF_TIPLERI

Service and expense type definitions

**Primary key:** `hmtip_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hmtip_Guid` | uniqueidentifier |  | Key of the record |
| `hmtip_kod` | nvarchar |  | Code |
| `hmtip_ismi` | nvarchar |  | Name |

## HIZMET_MASRAF_GRUPLARI

Service and expense groups

**Primary key:** `hmgrp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `hmgrp_Guid` | uniqueidentifier |  | Key of the record |
| `hmgrp_kod` | nvarchar |  | Code |
| `hmgrp_ismi` | nvarchar |  | Name |

## HIZMET_SATIS_SOZLESMELERI

Service sales contracts

**Primary key:** `HSS_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `HSS_Guid` | uniqueidentifier |  | Key of the record |
| `HSS_firmano` | int |  | Company number |
| `HSS_subeno` | int |  | Branch number |
| `HSS_evraktarihi` | datetime |  | Document date |
| `HSS_evrakseri` | nvarchar |  | Document series |
| `HSS_evraksira` | int |  | Document sequence number |
| `HSS_evraksatir` | int |  | Line number |
| `HSS_carikodu` | nvarchar |  | Account code |
| `HSS_carisrmmrk` | nvarchar |  | Account responsibility center |
| `HSS_tarihi` | datetime |  | Date |
| `HSS_hizmetkodu` | nvarchar |  | Service code |
| `HSS_aciklama` | nvarchar |  | Description |
| `HSS_fiyati` | float |  | Price |
| `HSS_opno` | int |  | Payment plan number |
| `HSS_kesfatseri` | nvarchar |  | Issued invoice series |
| `HSS_kesfatsira` | int |  | Issued invoice sequence |
| `HSS_srmmrkkodu` | nvarchar |  | Responsibility center code |
| `HSS_projekodu` | nvarchar |  | Project code |
| `HSS_miktari` | float |  | Quantity |
| `HSS_OnaylayanKulNo` | smallint |  | Number of the approving user |
| `HSS_cagrilabilir_fl` | bit |  | 1 if it can be called from another document |
| `HSS_carisozlesmekodu` | nvarchar |  | Account contract code |
| `HSS_grupno` | tinyint |  | Group number |
| `HSS_doviz_cins` | tinyint |  | Currency |
| `HSS_doviz_kur` | float |  | Exchange rate |
| `HSS_alt_doviz_kur` | float |  | Alternative currency exchange rate |
| `HSS_chasgir_uid` | uniqueidentifier |  | Key of the revenue movement |
| `HSS_BagliKiraKodu` | nvarchar |  | Linked rent code |
| `HSS_BagliKiraTipi` | tinyint |  | Linked rent type |
| `HSS_saticikodu` | nvarchar |  | Code of the salesperson |
| `HSS_belgeno` | nvarchar |  | Document number |
| `HSS_belge_tarih` | datetime |  | Document date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `HSS_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = HSS_firmano |
| `HSS_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = HSS_carikodu |
| `HSS_carisrmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = HSS_carisrmmrk |
| `HSS_hizmetkodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | hiz_kod = HSS_hizmetkodu |
| `HSS_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = HSS_opno |
| `HSS_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = HSS_srmmrkkodu |
| `HSS_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = HSS_projekodu |
| `HSS_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = HSS_OnaylayanKulNo |
| `HSS_carisozlesmekodu` | [`CARI_HESAP_SOZLESMELERI`](01-cari-hesaplar.md#cari_hesap_sozlesmeleri) | csoz_sozlesmekodu = HSS_carisozlesmekodu |
| `HSS_saticikodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = HSS_saticikodu |

## DAGITIM_ANAHTARI_TANIMLARI

Expense allocation keys

**Primary key:** `dan_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `dan_Guid` | uniqueidentifier |  | Key of the record |
| `dan_kod` | nvarchar |  | Code |
| `dan_gecerliliktarihi` | datetime |  | Expiry date of validity |
| `dan_satirno` | int |  | Line number |
| `dan_ismi` | nvarchar |  | Name |
| `dan_tipi` | tinyint |  | Type |
| `dan_hesap_kodu` | nvarchar |  | Account code |
| `dan_srmmrk_kodu` | nvarchar |  | Responsibility center code |
| `dan_proje_kodu` | nvarchar |  | Project code |
| `dan_puan` | float |  | Points |
| `dan_puantipi` | tinyint |  | Points type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `dan_hesap_kodu` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = dan_hesap_kodu |
| `dan_srmmrk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = dan_srmmrk_kodu |
| `dan_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = dan_proje_kodu |

## ZIMMET_YERLERI

Locations of fixed assets assigned to custody

**Primary key:** `zim_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `zim_Guid` | uniqueidentifier |  | Key of the record |
| `zim_kod` | nvarchar |  | Code |
| `zim_ismi` | nvarchar |  | Name |

## E_FATURA_ISLEMLERI

Records of e-invoice sending and receiving operations

**Primary key:** `efi_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `efi_Guid` | uniqueidentifier |  | Key of the record |
| `efi_tip` | tinyint |  | Type |
| `efi_evrakno_seri` | nvarchar |  | Document series |
| `efi_evrakno_sira` | int |  | Document sequence number |
| `efi_evrak_tipi` | tinyint |  | Document type |
| `efi_gib_seri_sira` | nvarchar |  | Tax office document number |
| `efi_uuid` | nvarchar |  | Universal document number (UUID) |
| `efi_onaylandi_fl` | bit |  | 1 once approved |
| `efi_OnaylayanKulNo` | smallint |  | Number of the approving user |
| `efi_onaylama_tarihi` | datetime |  | Approval date |
| `efi_islem_tipi` | tinyint |  | Transaction type |
| `efi_yazdirma_sayisi` | int |  | Print count |
| `efi_fpgonderildi_fl` | bit |  | 1 once sent to the integrator |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `efi_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = efi_OnaylayanKulNo |

## E_FATURA_TANIMLARI

Company settings for e-invoice use

**Primary key:** `efp_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `efp_Guid` | uniqueidentifier |  | Key of the record |
| `efp_firmano` | int |  | Company number |
| `efp_subeno` | int |  | Branch number |
| `efp_kullanici` | nvarchar |  | User |
| `efp_sifre` | nvarchar |  | Password; must not be used in reports |
| `efp_entegrator_id` | tinyint |  | Integrator identifier |
| `efp_fp_alias` | nvarchar |  | Alias of the integrator account |
| `efp_fp_sifre` | nvarchar |  | Password of the integrator account; must not be used in reports |
| `efp_portal_birim_kodu` | nvarchar |  | Portal unit code |
| `efp_baslangic_degeri` | int |  | Start value |
| `efp_aciklama_aktarilsin_fl` | bit |  | 1 if the description is transferred |
| `efp_kabul_irs_karsila_fl` | bit |  | 1 if the delivery note is matched on acceptance |
| `efp_kabul_sip_karsila_fl` | bit |  | 1 if the order is matched on acceptance |
| `efp_carievrak_kilitle_fl` | bit |  | 1 if the account document is locked |
| `efp_irsaliye_belgeno_gonder_fl` | bit |  | 1 if the delivery note document number is sent |
| `efp_siparis_belgeno_gonder_fl` | bit |  | 1 if the order document number is sent |
| `efp_satis_fat_stokbirlestir_fl` | bit |  | 1 if equal items are merged on the sales invoice |
| `efp_ana_dovizle_gonder_fl` | bit |  | 1 if the invoice is sent in the main currency |
| `efp_satis_fat_hizmetbirlestir_fl` | bit |  | 1 if equal services are merged on the sales invoice |
| `efp_sevk_adresi_kullan_fl` | bit |  | 1 if the dispatch address is used |
| `efp_yetkili_eposta_kullan_fl` | bit |  | 1 if the contact e-mail is used |
| `efp_VarsayilanIstisna_aciklama` | nvarchar |  | Default exemption description |
| `efp_KDVFarkitutari` | float |  | VAT difference amount |
| `efp_EkMasraflarinKodu` | nvarchar |  | Account code of the additional expenses |
| `efp_varsayilan_araci_kodu` | nvarchar |  | Default intermediary code |
| `efp_SGK_cari_kodu` | nvarchar |  | Social security account code |
| `efp_subeye_gore_filtrele` | bit |  | 1 if filtered by branch |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `efp_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = efp_firmano |
| `efp_SGK_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = efp_SGK_cari_kodu |

## GTIP_TANIMLARI

Customs tariff (GTIP) number definitions

**Primary key:** `gtip_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `gtip_Guid` | uniqueidentifier |  | Key of the record |
| `gtip_kodu` | nvarchar |  | Code |
| `gtip_aciklama` | nvarchar |  | Description |
| `gtip_birimi` | nvarchar |  | Unit |
| `gtip_birimi2` | nvarchar |  | Second unit |
| `gtip_detaytanim` | nvarchar |  | Detail definition |
| `gtip_detaytanim2` | nvarchar |  | Second detail definition |
| `gtip_vergi_haddi` | float |  | Tax rate |

## YATIRIM_TESVIKLERI

Investment incentive certificates

**Primary key:** `YTTS_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `YTTS_Guid` | uniqueidentifier |  | Key of the record |
| `YTTS_kodu` | nvarchar |  | Code |
| `YTTS_ismi` | nvarchar |  | Name |
| `YTTS_muhkodartikeli` | nvarchar |  | Ledger code article |
| `YTTS_yurtici_muhartikeli` | nvarchar |  | Ledger article for domestic purchases |
| `YTTS_yurtdisi_muhartikeli` | nvarchar |  | Ledger article for foreign purchases |
| `YTTS_tarihi` | datetime |  | Date |
| `YTTS_sayisi` | nvarchar |  | Number |
| `YTTS_fobdoviz` | tinyint |  | FOB currency |

## DIIB_TANIMLARI

Inward processing permits

**Primary key:** `di_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `di_Guid` | uniqueidentifier |  | Key of the record |
| `di_nosu` | nvarchar |  | Document number |
| `di_tarih` | datetime |  | Date |
| `di_tipi` | tinyint |  | Type |
| `di_bitis_tarihi` | datetime |  | End date |

## SERVIS_HAREKETLERI

Technical service records

**Primary key:** `srvh_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `srvh_Guid` | uniqueidentifier |  | Key of the record |
| `srvh_firmano` | int |  | Company number |
| `srvh_subeno` | int |  | Branch number |
| `srvh_evrakno_seri` | nvarchar |  | Document series |
| `srvh_evrakno_sira` | int |  | Document sequence number |
| `srvh_belgeno` | nvarchar |  | Document number |
| `srvh_belge_tarih` | datetime |  | Document date |
| `srvh_isemri_uid` | uniqueidentifier |  | Key of the work order |
| `srvh_referans_no` | nvarchar |  | Reference number |
| `srvh_tarih` | datetime |  | Date |
| `srvh_yetkili_uid` | uniqueidentifier |  | Key of the account contact |
| `srvh_calisma_saati` | int |  | Working time |
| `srvh_yapilan_islemler1` | nvarchar |  | Operation performed 1 |
| `srvh_yapilan_islemler2` | nvarchar |  | Operation performed 2 |
| `srvh_yapilan_islemler3` | nvarchar |  | Operation performed 3 |
| `srvh_baslama_saati` | datetime |  | Start time of the leave |
| `srvh_bitis_saati` | datetime |  | End time |
| `srvh_arac_plaka` | nvarchar |  | Vehicle license plate |
| `srvh_toplam_yol` | float |  | Total distance travelled |
| `srvh_satirno` | int |  | Line number |
| `srvh_hareket_tipi` | tinyint |  | Movement type |
| `srvh_stok_hizmet_kodu` | nvarchar |  | Item or service code |
| `srvh_aciklama` | nvarchar |  | Description |
| `srvh_miktari` | float |  | Quantity |
| `srvh_fatura_garanti_tipi` | tinyint |  | Invoice warranty type |
| `srvh_durumu` | tinyint |  | Status |
| `srvh_depo_no` | int |  | Warehouse number |
| `srvh_sormerk` | nvarchar |  | Responsibility center |
| `srvh_projekodu` | nvarchar |  | Project code |
| `srvh_doviz_cinsi` | tinyint |  | Currency |
| `srvh_sip_uid` | uniqueidentifier |  | Key of the linked order line |
| `srvh_ariza_tespiti_yapan_ekip` | nvarchar |  | Team that found the fault |
| `srvh_ise_atanan_ekip` | nvarchar |  | Team assigned to the job |
| `srvh_isi_yapan_ekip` | nvarchar |  | Team that did the job |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `srvh_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = srvh_firmano |
| `srvh_isemri_uid` | [`SERVIS_ISEMIRLERI`](#servis_isemirleri) | sis_Guid = srvh_isemri_uid |
| `srvh_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | mye_Guid = srvh_yetkili_uid |
| `srvh_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = srvh_depo_no |
| `srvh_sormerk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = srvh_sormerk |
| `srvh_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = srvh_projekodu |
| `srvh_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | sip_Guid = srvh_sip_uid |

## SERVIS_ISEMIRLERI

Technical service work orders

**Primary key:** `sis_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sis_Guid` | uniqueidentifier |  | Key of the record |
| `sis_kodu` | nvarchar |  | Code |
| `sis_adi` | nvarchar |  | Name |
| `sis_tarih` | datetime |  | Date |
| `sis_tuketici_kodu` | nvarchar |  | End customer code |
| `sis_cihaz_serino` | nvarchar |  | Device serial number |
| `sis_stok_kodu` | nvarchar |  | Stock code |
| `sis_servis_tarihi` | datetime |  | Service date |
| `sis_servis_bitis_tarihi` | datetime |  | Service end date |
| `sis_yetkili` | nvarchar |  | Contact |
| `sis_servis_yeri` | tinyint |  | Service place |
| `sis_servis_turu` | tinyint |  | Service type |
| `sis_istek_gelis_sekli` | tinyint |  | Request arrival method |
| `sis_isemri_kapanis_tarihi` | datetime |  | Work order closing date |
| `sis_ariza_tespiti_yapan_ekip` | nvarchar |  | Team that found the fault |
| `sis_ise_atanan_ekip` | nvarchar |  | Team assigned to the job |
| `sis_isi_yapan_ekip` | nvarchar |  | Team that did the job |
| `sis_isemri_durumu` | tinyint |  | Work order status |
| `sis_bakim_kabul_evrak_seri` | nvarchar |  | Maintenance acceptance document series |
| `sis_bakim_kabul_evrak_sira` | int |  | Maintenance acceptance document number |
| `sis_incelemede_tarihi` | datetime |  | Date the review started |
| `sis_onay_bekliyor_tarihi` | datetime |  | Date sent for approval |
| `sis_onaylandi_tarihi` | datetime |  | Approval date |
| `sis_servise_alindi_tarihi` | datetime |  | Date taken into service |
| `sis_tamamlandi_tarihi` | datetime |  | Completion date |
| `sis_kapatildi_tarihi` | datetime |  | Closing date |
| `sis_iptal_edildi_tarihi` | datetime |  | Cancellation date |
| `sis_isemri_iptal_nedeni` | nvarchar |  | Cancellation reason of the work order |
| `sis_aciklama1` | nvarchar |  | Description 1 |
| `sis_aciklama2` | nvarchar |  | Description 2 |
| `sis_aciklama3` | nvarchar |  | Description 3 |
| `sis_ariza_kodu1` | nvarchar |  | Fault code 1 |
| `sis_ariza_kodu2` | nvarchar |  | Fault code 2 |
| `sis_ariza_kodu3` | nvarchar |  | Fault code 3 |
| `sis_ariza_kodu4` | nvarchar |  | Fault code 4 |
| `sis_ariza_kodu5` | nvarchar |  | Fault code 5 |
| `sis_ariza_kodu6` | nvarchar |  | Fault code 6 |
| `sis_ariza_kodu7` | nvarchar |  | Fault code 7 |
| `sis_ariza_kodu8` | nvarchar |  | Fault code 8 |
| `sis_ariza_kodu9` | nvarchar |  | Fault code 9 |
| `sis_ariza_kodu10` | nvarchar |  | Fault code 10 |
| `sis_ktlp_uid` | uniqueidentifier |  | Key of the rental request |
| `sis_adres_no` | int |  | Address number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sis_tuketici_kodu` | [`SON_KULLANICILAR`](12-dis-ticaret-ve-servis.md#son_kullanicilar) | tuk_kodu = sis_tuketici_kodu |
| `sis_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sis_stok_kodu |
| `sis_ktlp_uid` | [`KIRALAMA_TALEP_HAREKETLERI`](17-kira-avm-ve-istasyon.md#kiralama_talep_hareketleri) | ktlp_Guid = sis_ktlp_uid |

## ZIYARET_HAREKETLERI

Customer visit records

**Primary key:** `zyrt_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `zyrt_Guid` | uniqueidentifier |  | Key of the record |
| `zyrt_firmano` | int |  | Company number |
| `zyrt_subeno` | int |  | Branch number |
| `zyrt_bas_zamani` | datetime |  | Start time |
| `zyrt_bit_zamani` | datetime |  | End time |
| `zyrt_CariKodu` | nvarchar |  | Account code |
| `zyrt_PersonelKodu` | nvarchar |  | Employee code |
| `zyrt_tamamlandi_fl` | bit |  | 1 once completed |
| `zyrt_AdresNo` | smallint |  | Sequence number of the shipping address |
| `zyrt_Yetkili_ismi` | nvarchar |  | Contact name |
| `zyrt_Aciklama` | nvarchar |  | Description |
| `zyrt_kodu` | nvarchar |  | Code |
| `zyrt_Sor_MrkKodu` | nvarchar |  | Responsibility center code |
| `zyrt_ProjeKodu` | nvarchar |  | Project code |
| `zyrt_bkm_evrak_seri` | nvarchar |  | Maintenance document series |
| `zyrt_bkm_evrak_sira` | int |  | Maintenance document number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `zyrt_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = zyrt_firmano |
| `zyrt_CariKodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = zyrt_CariKodu |
| `zyrt_PersonelKodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = zyrt_PersonelKodu |
| `zyrt_Sor_MrkKodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = zyrt_Sor_MrkKodu |
| `zyrt_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = zyrt_ProjeKodu |

## KIRALAMA_SOZLESMELERI

Rental contracts

**Primary key:** `ksoz_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ksoz_Guid` | uniqueidentifier |  | Key of the record |
| `ksoz_kodu` | nvarchar |  | Code |
| `ksoz_tarihi` | datetime |  | Date |
| `ksoz_carikodu` | nvarchar |  | Account code |
| `ksoz_bastar` | datetime |  | Start date |
| `ksoz_bittar` | datetime |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ksoz_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ksoz_carikodu |

## KARGO_GONDERILERI

Courier shipment records

**Primary key:** `kargo_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kargo_Guid` | uniqueidentifier |  | Key of the record |
| `kargo_sirkettipi` | tinyint |  | Company type |
| `kargo_gonderitarihi` | datetime |  | Shipment date |
| `kargo_alicikodu` | nvarchar |  | Recipient code |
| `kargo_aliciadresno` | int |  | Recipient address number |
| `kargo_varisdepono` | int |  | Number of the arrival warehouse |
| `kargo_evraktabloid` | int |  | Table number of the document |
| `kargo_evraktipi` | tinyint |  | Document type |
| `kargo_evrakcinsi` | tinyint |  | Document type |
| `kargo_evraknoseri` | nvarchar |  | Document series |
| `kargo_evraknosira` | int |  | Document sequence number |
| `kargo_evrakbelgeno` | nvarchar |  | Document number |
| `kargo_evrakuid` | uniqueidentifier |  | Key of the document |
| `kargo_kargoadedi` | float |  | Cargo count |
| `kargo_evrakbedeli` | float |  | Document amount |
| `kargo_evrtahsilattipi` | tinyint |  | Document collection type |
| `kargo_ozelalan` | nvarchar |  | Custom field |
| `kargo_gonderiakibeti` | tinyint |  | Outcome of the shipment |
| `kargo_gonderitipi` | tinyint |  | Shipment type |
| `kargo_mastergonderino` | uniqueidentifier |  | Master shipment number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `kargo_varisdepono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = kargo_varisdepono |

## KARGO_TANIMLARI

Courier company definitions

**Primary key:** `krg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `krg_Guid` | uniqueidentifier |  | Key of the record |
| `krg_kodu` | nvarchar |  | Code |
| `krg_adi` | nvarchar |  | Name |
| `krg_tipi` | tinyint |  | Type |
| `krg_yetkili` | nvarchar |  | Contact |
| `krg_tel` | nvarchar |  | Phone |
| `krg_fax` | nvarchar |  | Fax |
| `krg_email` | nvarchar |  | E-mail |

## PERSONEL_GOREV_TANIMLARI

Employee job definitions

**Primary key:** `pgk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pgk_Guid` | uniqueidentifier |  | Key of the record |
| `pgk_gorev_kodu` | nvarchar |  | Job code |
| `pgk_gorev_adi` | nvarchar |  | Duty name |

## PERSONEL_UNVAN_TANIMLARI

Employee title definitions

**Primary key:** `un_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `un_Guid` | uniqueidentifier |  | Key of the record |
| `un_kod` | nvarchar |  | Code |
| `un_aciklama` | nvarchar |  | Description |

## PERSONEL_DEVAM_KONTROL

Employee entry and exit records

**Primary key:** `pdk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pdk_Guid` | uniqueidentifier |  | Key of the record |
| `pdk_kod` | nvarchar |  | Code |
| `pdk_zaman` | datetime |  | Time |
| `pdk_tip` | tinyint |  | Type |
| `pdk_takvimkodu` | nvarchar |  | Calendar code |
| `pdk_vardiyakodu` | nvarchar |  | Shift code |
| `pdk_vardiyano` | tinyint |  | Shift number |
| `pdk_projekodu` | nvarchar |  | Project code |
| `pdk_sormerkodu` | nvarchar |  | Responsibility center code |
| `pdk_nedenkodu` | nvarchar |  | Reason code |
| `pdk_ismerkezikodu` | nvarchar |  | Work center code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pdk_takvimkodu` | [`TAKVIMLER`](#takvimler) | takvim_kodu = pdk_takvimkodu |
| `pdk_vardiyakodu` | [`VARDIYALAR`](#vardiyalar) | vardiya_kodu = pdk_vardiyakodu |
| `pdk_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = pdk_projekodu |
| `pdk_sormerkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = pdk_sormerkodu |
| `pdk_nedenkodu` | [`PERSONEL_DEVAM_KONTROL_NEDENLERI`](16-insan-kaynaklari-ve-egitim.md#personel_devam_kontrol_nedenleri) | pdn_neden_kodu = pdk_nedenkodu |
| `pdk_ismerkezikodu` | [`IS_MERKEZLERI`](09-uretim.md#is_merkezleri) | IsM_Kodu = pdk_ismerkezikodu |

## PERSONEL_ICRA_TANIMLARI

Employees' wage garnishment files

**Primary key:** `pit_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pit_Guid` | uniqueidentifier |  | Key of the record |
| `pit_perkodu` | nvarchar |  | Employee code |
| `pit_sirano` | int |  | Sequence number |
| `pit_durumu` | tinyint |  | Status |
| `pit_tipi` | tinyint |  | Type |
| `pit_aciklama` | nvarchar |  | Description |
| `pit_tebligtarihi` | datetime |  | Notification date |
| `pit_icradairesi` | nvarchar |  | Enforcement office code |
| `pit_carikodu` | nvarchar |  | Account code |
| `pit_dosyano` | nvarchar |  | File number |
| `pit_onceliksirasi` | int |  | Priority order |
| `pit_kesintisekli` | tinyint |  | Deduction method |
| `pit_kesintiay` | smallint |  | Deduction month |
| `pit_kesintiyil` | int |  | Deduction year |
| `pit_toplamborctutari` | float |  | Total debt amount |
| `pit_pesinodenentutar` | float |  | Amount paid up front |
| `pit_ucrettenkesintiorani` | float |  | Deduction rate from wages |
| `pit_ekkazanctankesintiorani` | float |  | Deduction rate from additional earnings |
| `pit_tazminatkesintiorani` | float |  | Compensation deduction rate |
| `pit_aylikkesintitutari` | float |  | Monthly deduction amount |
| `pit_IBAN` | nvarchar |  | IBAN |
| `pit_banka_tcmb_kod` | nvarchar |  | Bank code |
| `pit_banka_tcmb_subekod` | nvarchar |  | Bank branch code |
| `pit_banka_hesapno` | nvarchar |  | Bank account number |
| `pit_taahhutlu_fl` | bit |  | 1 if there is a commitment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pit_perkodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = pit_perkodu |
| `pit_icradairesi` | [`ICRA_DAIRELERI`](19-muhasebe-vergi-ve-ufrs-ek.md#icra_daireleri) | id_kodu = pit_icradairesi |
| `pit_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = pit_carikodu |

## PERSONEL_AVANS_TALEPLERI

Employee advance requests

**Primary key:** `pat_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `pat_Guid` | uniqueidentifier |  | Key of the record |
| `pat_personelkod` | nvarchar |  | Employee code |
| `pat_maliyil` | int |  | Fiscal year |
| `pat_satir_no` | int |  | Line number |
| `pat_avansayi` | tinyint |  | Advance month |
| `pat_avanstutari` | float |  | Advance amount |
| `pat_aciklamasi` | nvarchar |  | Description |
| `pat_durum` | tinyint |  | Status |
| `pat_carihar_evraktip` | tinyint |  | Account movement document type |
| `pat_carihar_evrakseri` | nvarchar |  | Account movement document series |
| `pat_carihar_evraksira` | int |  | Account movement document number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `pat_personelkod` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = pat_personelkod |

## PERSONEL_AILE_TANIMLARI

Family members of employees

**Primary key:** `PA_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_Guid` | uniqueidentifier |  | Key of the record |
| `PA_PerKodu` | nvarchar |  | Employee code |
| `PA_Yakinlik` | tinyint |  | Relationship |
| `PA_CocukSiraNo` | smallint |  | Child sequence number |
| `PA_Ad` | nvarchar |  | Name |
| `PA_Soyad` | nvarchar |  | Surname |
| `PA_IlkSoyad` | nvarchar |  | Former surname |
| `PA_TcKimlik` | nvarchar |  | Turkish national ID number; personal data |
| `PA_Cinsiyet` | tinyint |  | Gender |
| `PA_DogumTar` | datetime |  | Date of birth |
| `PA_DogumYer` | nvarchar |  | Place of birth |
| `PA_Ucretli` | tinyint |  | 1 if in paid work |
| `PA_Tahsili` | tinyint |  | Education level |
| `PA_Sakatlik` | tinyint |  | Disability status |
| `PA_Cadde` | nvarchar |  | Street (cadde) |
| `PA_Mahalle` | nvarchar |  | Neighborhood |
| `PA_Sokak` | nvarchar |  | Side street (sokak) |
| `PA_Semt` | nvarchar |  | Quarter |
| `PA_Apt_No` | nvarchar |  | Building number |
| `PA_Daire_No` | nvarchar |  | Door number |
| `PA_Posta_Kodu` | nvarchar |  | Postal code |
| `PA_Ilce` | nvarchar |  | District |
| `PA_Il` | nvarchar |  | Province |
| `PA_Ulke` | nvarchar |  | Country |
| `PA_Adres_kodu` | nvarchar |  | Address code |
| `PA_TelUlkeKodu` | nvarchar |  | Telephone country code |
| `PA_TelBolgeKodu` | nvarchar |  | Phone region code |
| `PA_TelNo1` | nvarchar |  | First telephone number |
| `PA_EvlilikTarihi` | datetime |  | Wedding date |
| `PA_agine_tabii` | tinyint |  | Whether subject to the minimum living allowance |
| `PA_OgrenimeDevamEdiyor` | bit |  | 1 if still in education |
| `PA_banka_hesapno` | nvarchar |  | Bank account number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PA_PerKodu` | [`PERSONELLER`](13-personel.md#personeller) | per_kod = PA_PerKodu |

## GENEL_PARAMETRELER

General program settings

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Param_id` | smallint |  | Record number |
| `Param_item` | smallint |  | Parameter sequence number |
| `Param_size` | int |  | Data size |
| `Param_buf` | image |  | Binary data of the parameters |

## KULLANICI_GRUPLARI

User groups

**Primary key:** `kg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `kg_Guid` | uniqueidentifier |  | Key of the record |
| `kg_no` | int |  | Number |
| `kg_adi` | nvarchar |  | Name |
| `kg_aciklama` | nvarchar |  | Description |

## KULLANICI_ONAY_TANIMLARI

Users' approval authorizations

**Primary key:** `ko_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ko_Guid` | uniqueidentifier |  | Key of the record |
| `ko_kullanici_no` | int |  | User number |
| `ko_firma_no` | int |  | Company number |
| `ko_evrak_tip` | tinyint |  | Document type |
| `ko_evrak_onaylayabilir` | bit |  | 1 if the user can approve documents |
| `ko_evrak_limiti` | float |  | Document limit |
| `ko_evrak_yetki_tipi` | tinyint |  | Document authority type |
| `ko_evrak_min_onay_sayisi` | tinyint |  | Minimum number of approvals needed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ko_kullanici_no` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = ko_kullanici_no |
| `ko_firma_no` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = ko_firma_no |

## PERIYODIK_EVRAKLAR

Documents repeated at regular intervals

**Primary key:** `PE_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PE_Guid` | uniqueidentifier |  | Key of the record |
| `PE_firmano` | int |  | Company number |
| `PE_subeno` | int |  | Branch number |
| `PE_tip` | tinyint |  | Type |
| `PE_evraktarihi` | datetime |  | Document date |
| `PE_evrakseri` | nvarchar |  | Document series |
| `PE_evraksira` | int |  | Document sequence number |
| `PE_evraksatir` | int |  | Line number |
| `PE_belgeno` | nvarchar |  | Document number |
| `PE_belge_tarih` | datetime |  | Document date |
| `PE_carikodu` | nvarchar |  | Account code |
| `PE_carisrmmrk` | nvarchar |  | Account responsibility center |
| `PE_adresno` | int |  | Sequence number of the shipping address |
| `PE_sonrakifaturatarihi` | datetime |  | Next invoice date |
| `PE_periyot` | smallint |  | Period |
| `PE_periyottipi` | tinyint |  | Period type |
| `PE_adet` | int |  | Quantity |
| `PE_genelaciklama` | nvarchar |  | General description |
| `PE_harekettipi` | tinyint |  | Movement type |
| `PE_hareketkodu` | nvarchar |  | Movement code |
| `PE_satiraciklama` | nvarchar |  | Line description |
| `PE_miktari` | float |  | Quantity |
| `PE_fiyati` | float |  | Price |
| `PE_iskonto_1` | float |  | Amount of discount 1 |
| `PE_iskonto_2` | float |  | Amount of discount 2 |
| `PE_iskonto_3` | float |  | Amount of discount 3 |
| `PE_iskonto_4` | float |  | Amount of discount 4 |
| `PE_iskonto_5` | float |  | Amount of discount 5 |
| `PE_iskonto_6` | float |  | Amount of discount 6 |
| `PE_masraf_1` | float |  | Amount of expense 1 |
| `PE_masraf_2` | float |  | Amount of expense 2 |
| `PE_masraf_3` | float |  | Amount of expense 3 |
| `PE_masraf_4` | float |  | Amount of expense 4 |
| `PE_vergipntr` | tinyint |  | Tax index |
| `PE_opno` | int |  | Payment plan number |
| `PE_grupno` | tinyint |  | Group number |
| `PE_doviz_cins` | tinyint |  | Currency |
| `PE_doviz_kur` | float |  | Exchange rate |
| `PE_karsidcinsi` | tinyint |  | Currency of the offset account |
| `PE_karsid_kur` | float |  | Exchange rate of the offset account |
| `PE_faturalamakuru` | tinyint |  | Rate type used for invoicing |
| `PE_srmmrkkodu` | nvarchar |  | Responsibility center code |
| `PE_projekodu` | nvarchar |  | Project code |
| `PE_plasiyerkodu` | nvarchar |  | Salesperson code |
| `PE_pasif` | bit |  | 1 if inactive |
| `PE_Istisna` | nvarchar |  | Exemption |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PE_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = PE_firmano |
| `PE_carikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = PE_carikodu |
| `PE_carisrmmrk` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = PE_carisrmmrk |
| `PE_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = PE_opno |
| `PE_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = PE_srmmrkkodu |
| `PE_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = PE_projekodu |
| `PE_plasiyerkodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = PE_plasiyerkodu |

## ILLER

List of provinces

**Primary key:** `iller_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `iller_Guid` | uniqueidentifier |  | Key of the record |
| `iller_ilkodu` | nvarchar |  | Province code |
| `iller_iladi` | nvarchar |  | Province name |
| `iller_bolgekodu` | nvarchar |  | Region code |
| `iller_e_beyankod` | nvarchar |  | e-Declaration code |
| `iller_ulke` | nvarchar |  | Country |

## ULKELER

List of countries

**Primary key:** `ulke_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ulke_Guid` | uniqueidentifier |  | Key of the record |
| `ulke_ulkekodu` | nvarchar |  | Country code |
| `ulke_ulkeadi` | nvarchar |  | Country name |
| `ulke_ulkeingadi` | nvarchar |  | English name of the country |
| `ulke_ulkenumkodu` | nvarchar |  | Numeric country code |
| `ulke_ulkesureleri` | smallint |  | Delivery time to the country * |
| `ulke_ebeyanulkenumkodu` | nvarchar |  | e-Declaration country code |
| `ulke_efaturaulkekisakodu` | nvarchar |  | e-Invoice country short code |

## ALINAN_TEKLIFLER

Quotations received from vendors

**Primary key:** `altkl_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `altkl_Guid` | uniqueidentifier |  | Key of the record |
| `altkl_firmano` | int |  | Company number |
| `altkl_subeno` | int |  | Branch number |
| `altkl_teklif_kodu` | nvarchar |  | Quotation code |
| `altkl_sira_no` | int |  | Sequence number |
| `altkl_satirno` | int |  | Line number |
| `altkl_tarihi` | datetime |  | Date |
| `altkl_belge_no` | nvarchar |  | Document number |
| `altkl_belge_tarih` | datetime |  | Document date |
| `altkl_cari_kodu` | nvarchar |  | Account code |
| `altkl_cari_adres_no` | int |  | Account address number |
| `altkl_cari_yetkili_uid` | uniqueidentifier |  | Key of the account contact |
| `altkl_teslimat_tarihi` | datetime |  | Delivery date |
| `altkl_odeme_plani` | int |  | Payment plan number |
| `altkl_teslim_turu` | nvarchar |  | Delivery type |
| `altkl_proje_kodu` | nvarchar |  | Project code |
| `altkl_srmmrk_kodu` | nvarchar |  | Responsibility center code |
| `altkl_sorumlu_kodu` | nvarchar |  | Responsible person code |
| `altkl_hareket_tipi` | tinyint |  | Movement type |
| `altkl_hareket_kodu` | nvarchar |  | Movement code |
| `altkl_miktar` | float |  | Quantity |
| `altkl_birim_fiyati` | float |  | Unit price |
| `altkl_tutar` | float |  | Amount |
| `altkl_doviz_cins` | tinyint |  | Currency |
| `altkl_doviz_kur` | float |  | Exchange rate |
| `altkl_alt_doviz_kur` | float |  | Alternative currency exchange rate |
| `altkl_Iskonto1` | float |  | Amount of discount 1 |
| `altkl_Iskonto2` | float |  | Amount of discount 2 |
| `altkl_Iskonto3` | float |  | Amount of discount 3 |
| `altkl_Iskonto4` | float |  | Amount of discount 4 |
| `altkl_Iskonto5` | float |  | Amount of discount 5 |
| `altkl_Iskonto6` | float |  | Amount of discount 6 |
| `altkl_masraf1` | float |  | Amount of expense 1 |
| `altkl_masraf2` | float |  | Amount of expense 2 |
| `altkl_masraf3` | float |  | Amount of expense 3 |
| `altkl_masraf4` | float |  | Amount of expense 4 |
| `altkl_vergi_pntr` | tinyint |  | Tax index |
| `altkl_vergi` | float |  | VAT amount |
| `altkl_masraf_vergi_pnt` | tinyint |  | Index of the expense tax |
| `altkl_masraf_vergi` | float |  | VAT amount of the expense |
| `altkl_vergisiz_fl` | bit |  | 1 on a line without tax |
| `altkl_fiyat_liste_no` | int |  | Number of the list the price came from |
| `altkl_paket_kod` | nvarchar |  | Package code |
| `altkl_teslimdepo` | int |  | Delivery warehouse |
| `altkl_aciklama` | nvarchar |  | Description |
| `altkl_onaylayan_kullanici` | smallint |  | Approving user |
| `altkl_durumu` | tinyint |  | Status |
| `altkl_satal_talep_uid` | uniqueidentifier |  | Key of the purchase request |
| `altkl_siparis_uid` | uniqueidentifier |  | Key of the linked order line |
| `altkl_prosiparis_uId` | uniqueidentifier |  | Key of the linked proforma order line |
| `altkl_birim_pntr` | tinyint |  | Unit index |
| `altkl_cari_tipi` | tinyint |  | Account type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `altkl_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = altkl_firmano |
| `altkl_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = altkl_cari_kodu |
| `altkl_cari_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | mye_Guid = altkl_cari_yetkili_uid |
| `altkl_odeme_plani` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = altkl_odeme_plani |
| `altkl_teslim_turu` | [`TESLIM_TURLERI`](06-siparis-ve-teklif.md#teslim_turleri) | tslt_kod = altkl_teslim_turu |
| `altkl_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = altkl_proje_kodu |
| `altkl_srmmrk_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = altkl_srmmrk_kodu |
| `altkl_fiyat_liste_no` | [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](05-fiyat-ve-kosullar.md#stok_satis_fiyat_liste_tanimlari) | sfl_sirano = altkl_fiyat_liste_no |
| `altkl_teslimdepo` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = altkl_teslimdepo |
| `altkl_onaylayan_kullanici` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = altkl_onaylayan_kullanici |
| `altkl_satal_talep_uid` | [`SATINALMA_TALEPLERI`](06-siparis-ve-teklif.md#satinalma_talepleri) | stl_Guid = altkl_satal_talep_uid |
| `altkl_siparis_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | sip_Guid = altkl_siparis_uid |

## BAKIM_HAREKETLERI

Service and maintenance operations

## BAKIM_KABUL_HAREKETLERI

Devices accepted for service

**Primary key:** `bkmkb_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bkmkb_Guid` | uniqueidentifier |  | Key of the record |
| `bkmkb_firmano` | int |  | Company number |
| `bkmkb_subeno` | int |  | Branch number |
| `bkmkb_tarihi` | datetime |  | Date |
| `bkmkb_evrakno_seri` | nvarchar |  | Document series |
| `bkmkb_evrakno_sira` | int |  | Document sequence number |
| `bkmkb_satirno` | int |  | Line number |
| `bkmkb_belgeno` | nvarchar |  | Document number |
| `bkmkb_belge_tarihi` | datetime |  | Document date |
| `bkmkb_cihaz_serino` | nvarchar |  | Device serial number |
| `bkmkb_fis_stok_kodu` | nvarchar |  | Slip item code |
| `bkmkb_tuketici_kodu` | nvarchar |  | End customer code |
| `bkmkb_talep_gelis_sekli` | tinyint |  | Request arrival method |
| `bkmkb_gelis_kargo_kodu` | nvarchar |  | Arrival cargo code |
| `bkmkb_gelis_kargo_belgeno` | nvarchar |  | Arrival cargo document number |
| `bkmkb_gelis_irsaliyeno` | nvarchar |  | Arrival delivery note number |
| `bkmkb_servis_turu` | tinyint |  | Service type |
| `bkmkb_servis_yeri` | tinyint |  | Service place |
| `bkmkb_aksesuarlar` | nvarchar |  | Accessories |
| `bkmkb_bildirilen_arizalar` | nvarchar |  | Reported faults |
| `bkmkb_teslim_alinma_tarihi` | datetime |  | Date received |
| `bkmkb_teslim_edilme_tarihi` | datetime |  | Date handed over |
| `bkmkb_teslim_edilme_sekli` | tinyint |  | Handover method |
| `bkmkb_ariza_kodu1` | nvarchar |  | Fault code 1 |
| `bkmkb_ariza_kodu2` | nvarchar |  | Fault code 2 |
| `bkmkb_ariza_kodu3` | nvarchar |  | Fault code 3 |
| `bkmkb_ariza_kodu4` | nvarchar |  | Fault code 4 |
| `bkmkb_ariza_kodu5` | nvarchar |  | Fault code 5 |
| `bkmkb_ariza_kodu6` | nvarchar |  | Fault code 6 |
| `bkmkb_ariza_kodu7` | nvarchar |  | Fault code 7 |
| `bkmkb_ariza_kodu8` | nvarchar |  | Fault code 8 |
| `bkmkb_ariza_kodu9` | nvarchar |  | Fault code 9 |
| `bkmkb_ariza_kodu10` | nvarchar |  | Fault code 10 |
| `bkmkb_bilgilendirme_sekli` | tinyint |  | Notification method |
| `bkmkb_inceleyecek_ekip_kodu` | nvarchar |  | Inspecting team code |
| `bkmkb_depono` | int |  | Warehouse number |
| `bkmkb_aciklama` | nvarchar |  | Description |
| `bkmkb_hareket_tipi` | tinyint |  | Movement type |
| `bkmkb_stok_hizmet_kodu` | nvarchar |  | Item or service code |
| `bkmkb_operasyon_suresi` | int |  | Operation duration |
| `bkmkb_miktari` | float |  | Quantity |
| `bkmkb_satir_aciklama` | nvarchar |  | Line description |
| `bkmkb_planlandi_fl` | bit |  | 1 once planned |
| `bkmkb_adres_no` | int |  | Address number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bkmkb_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = bkmkb_firmano |
| `bkmkb_fis_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = bkmkb_fis_stok_kodu |
| `bkmkb_tuketici_kodu` | [`SON_KULLANICILAR`](12-dis-ticaret-ve-servis.md#son_kullanicilar) | tuk_kodu = bkmkb_tuketici_kodu |
| `bkmkb_gelis_kargo_kodu` | [`KARGO_TANIMLARI`](#kargo_tanimlari) | krg_kodu = bkmkb_gelis_kargo_kodu |
| `bkmkb_inceleyecek_ekip_kodu` | [`EKIP_TANIMLARI`](18-uretim-bakim-ve-servis-ek.md#ekip_tanimlari) | ekp_kodu = bkmkb_inceleyecek_ekip_kodu |
| `bkmkb_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = bkmkb_depono |

## BAKIM_SOZLESME_HAREKETLERI

Maintenance contracts

**Primary key:** `bsoz_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bsoz_Guid` | uniqueidentifier |  | Key of the record |
| `bsoz_firmano` | int |  | Company number |
| `bsoz_subeno` | int |  | Branch number |
| `bsoz_tarihi` | datetime |  | Date |
| `bsoz_evrakno_seri` | nvarchar |  | Document series |
| `bsoz_evrakno_sira` | int |  | Document sequence number |
| `bsoz_satirno` | int |  | Line number |
| `bsoz_belgeno` | nvarchar |  | Document number |
| `bsoz_belge_tarihi` | datetime |  | Document date |
| `bsoz_cari_kodu` | nvarchar |  | Account code |
| `bsoz_doviz_cinsi` | tinyint |  | Currency |
| `bsoz_baslangic_tarihi` | datetime |  | Start date |
| `bsoz_bitis_tarihi` | datetime |  | End date |
| `bsoz_iscilik_bedeli` | float |  | Labour price |
| `bsoz_km_yol_bedeli` | float |  | Travel price per kilometre |
| `bsoz_kontrol_bedeli` | float |  | Check price |
| `bsoz_aciklama` | nvarchar |  | Description |
| `bsoz_stok_kodu` | nvarchar |  | Stock code |
| `bsoz_seri_no` | nvarchar |  | Serial number |
| `bsoz_bakim_recete_kodu` | nvarchar |  | Maintenance recipe code |
| `bsoz_bakim_bedeli` | float |  | Maintenance price |
| `bsoz_bakim_peryodu` | tinyint |  | Maintenance period |
| `bsoz_bakim_tipi` | tinyint |  | Maintenance type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bsoz_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = bsoz_firmano |
| `bsoz_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = bsoz_cari_kodu |
| `bsoz_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = bsoz_stok_kodu |

## BAKIM_SARFIYATLARI

Materials and labor used in maintenance

**Primary key:** `bsrf_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bsrf_Guid` | uniqueidentifier |  | Key of the record |
| `bsrf_firmano` | int |  | Company number |
| `bsrf_subeno` | int |  | Branch number |
| `bsrf_evraktarihi` | datetime |  | Document date |
| `bsrf_evrakseri` | nvarchar |  | Document series |
| `bsrf_evraksira` | int |  | Document sequence number |
| `bsrf_evraksatir` | int |  | Line number |
| `bsrf_belgeno` | nvarchar |  | Document number |
| `bsrf_belge_tarih` | datetime |  | Document date |
| `bsrf_isemri` | nvarchar |  | Work order code |
| `bsrf_StokKodu` | nvarchar |  | Stock code |
| `bsrf_Miktar` | float |  | Quantity |
| `bsrf_birim_pntr` | tinyint |  | Unit index |
| `bsrf_aciklama` | nvarchar |  | Description |
| `bsrf_proje` | nvarchar |  | Project |
| `bsrf_srmmrkkodu` | nvarchar |  | Responsibility center code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bsrf_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = bsrf_firmano |
| `bsrf_isemri` | [`ISEMIRLERI`](09-uretim.md#isemirleri) | is_Kod = bsrf_isemri |
| `bsrf_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = bsrf_StokKodu |
| `bsrf_proje` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = bsrf_proje |
| `bsrf_srmmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = bsrf_srmmrkkodu |

## E_IRSALIYE_DETAYLARI

E-delivery note, vehicle and driver details of delivery notes

## CIHAZ_GRUPLARI

Groups of serial-numbered devices

**Primary key:** `cg_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `cg_Guid` | uniqueidentifier |  | Key of the record |
| `cg_kod` | nvarchar |  | Code |
| `cg_aciklama` | nvarchar |  | Description |

## STOK_BAG_TANIMLARI

Bundle definitions of items tracked by bundle

**Primary key:** `bag_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `bag_Guid` | uniqueidentifier |  | Key of the record |
| `bag_kodu` | nvarchar |  | Code |
| `bag_stokkodu` | nvarchar |  | Stock code |
| `bag_partikodu` | nvarchar |  | Batch code |
| `bag_lotno` | int |  | Lot number |
| `bag_aciklama1` | nvarchar |  | Description 1 |
| `bag_aciklama2` | nvarchar |  | Description 2 |
| `bag_miktar` | float |  | Quantity |
| `bag_miktar2` | float |  | Second quantity |
| `bag_Har_uid` | uniqueidentifier |  | Key of the linked movement |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `bag_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = bag_stokkodu |
| `bag_partikodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | pl_partikodu = bag_partikodu |

## PROMOPUAN_TANIMLARI

Promotion point definitions

**Primary key:** `Puan_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Puan_Guid` | uniqueidentifier |  | Key of the record |
| `Puan_tipi` | tinyint |  | Type |
| `Puan_kodu` | nvarchar |  | Code |
| `Puan_ismi` | nvarchar |  | Name |
| `Puan_BagliPosOdemeTipi` | tinyint |  | Linked POS payment type |
| `Puan_bazpuan_kodu` | nvarchar |  | Base points code |
| `Puan_kampanya_kodu` | nvarchar |  | Campaign code |
| `Puan_satis_hizmet_kodu` | nvarchar |  | Sales service code |
| `Puan_ilk_kullanim_tarihi` | datetime |  | First usage date |
| `Puan_kullanim_baslangici` | int |  | Usage start |
| `Puan_son_kullanma_tarihi` | datetime |  | Expiry date |
| `Puan_gecerlilik_suresi` | int |  | Validity duration |
| `Puan_deger` | float |  | Value |
| `Puan_evrakta_max_kullanim` | float |  | Maximum points usable on one document |
| `Puan_harcama_min_evrak_tutari` | float |  | Minimum document amount for spending |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Puan_satis_hizmet_kodu` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | hiz_kod = Puan_satis_hizmet_kodu |

## KIRALAMA_HAREKETLERI

Transactions of rental operations

**Primary key:** `khar_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `khar_Guid` | uniqueidentifier |  | Key of the record |
| `khar_firmano` | int |  | Company number |
| `khar_subeno` | int |  | Branch number |
| `khar_kodu` | nvarchar |  | Code |
| `khar_tarihi` | datetime |  | Date |
| `khar_cari_kodu` | nvarchar |  | Account code |
| `khar_doviz_cinsi` | tinyint |  | Currency |
| `khar_fat_doviz_cinsi` | tinyint |  | Invoice currency |
| `khar_aciklama` | nvarchar |  | Description |
| `khar_aciklama2` | nvarchar |  | Second description |
| `khar_fat_adres_no` | int |  | Invoice address number |
| `khar_sevk_adres_no` | int |  | Sequence number of the shipping address |
| `khar_depono` | int |  | Warehouse number |
| `khar_temsilci_kodu` | nvarchar |  | Representative code |
| `khar_yetkili_uid` | uniqueidentifier |  | Key of the account contact |
| `khar_srm_merkezi_kodu` | nvarchar |  | Responsibility center code |
| `khar_proje_kodu` | nvarchar |  | Project code |
| `khar_opno` | int |  | Payment plan number |
| `khar_baslangic_tarihi` | datetime |  | Start date |
| `khar_fatura_peryodu` | tinyint |  | Invoice period |
| `khar_fatura_gunu` | smallint |  | Invoice day |
| `khar_kiralama_cinsi` | tinyint |  | Rental type |
| `khar_son_faturano_seri` | nvarchar |  | Last invoice series |
| `khar_son_faturano_sira` | int |  | Last invoice number |
| `khar_satirno` | int |  | Line number |
| `khar_hareket_tipi` | tinyint |  | Movement type |
| `khar_hareket_kodu` | nvarchar |  | Movement code |
| `khar_seri_no` | nvarchar |  | Serial number |
| `khar_kiralama_suresi` | int |  | Rental duration |
| `khar_isk_tutari` | float |  | Discount amount |
| `khar_tutar` | float |  | Amount |
| `khar_satir_aciklama` | nvarchar |  | Line description |
| `khar_durumu` | tinyint |  | Status |
| `khar_revize_sure` | int |  | Revised duration |
| `khar_revize_tutar` | float |  | Revised amount |
| `khar_bitis_tarihi` | datetime |  | End date |
| `khar_tahmini_donus_tarihi` | datetime |  | Estimated return date |
| `khar_faturalanan_son_tarih` | datetime |  | Last date invoiced |
| `khar_ktkf_uid` | uniqueidentifier |  | Key of the rental quotation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `khar_firmano` | [`FIRMALAR`](14-genel-tanimlar.md#firmalar) | fir_sirano = khar_firmano |
| `khar_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = khar_cari_kodu |
| `khar_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = khar_depono |
| `khar_temsilci_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = khar_temsilci_kodu |
| `khar_yetkili_uid` | [`CARI_HESAP_YETKILILERI`](01-cari-hesaplar.md#cari_hesap_yetkilileri) | mye_Guid = khar_yetkili_uid |
| `khar_srm_merkezi_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = khar_srm_merkezi_kodu |
| `khar_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = khar_proje_kodu |
| `khar_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = khar_opno |
| `khar_ktkf_uid` | [`KIRALAMA_TEKLIF_HAREKETLERI`](17-kira-avm-ve-istasyon.md#kiralama_teklif_hareketleri) | ktkf_Guid = khar_ktkf_uid |

## TAKVIMLER

Working calendars

**Primary key:** `takvim_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `takvim_Guid` | uniqueidentifier |  | Key of the record |
| `takvim_kodu` | nvarchar |  | Code |
| `takvim_ismi` | nvarchar |  | Name |

## YUKLEME_KABUL

Vehicle loading and acceptance documents

**Primary key:** `yk_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `yk_Guid` | uniqueidentifier |  | Key of the record |
| `yk_tipi` | tinyint |  | Type |
| `yk_kodu` | nvarchar |  | Code |
| `yk_plaka` | nvarchar |  | License plate |
| `yk_aciklama` | nvarchar |  | Description |
| `yk_tarihi` | datetime |  | Date |
| `yk_sevktarihi` | datetime |  | Dispatch date |

## YUKLEME_KABUL_DETAY

Lines of loading and acceptance documents

**Primary key:** `ykd_Guid`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ykd_Guid` | uniqueidentifier |  | Key of the record |
| `ykd_tipi` | tinyint |  | Type |
| `ykd_yukleme_kabul_kodu` | nvarchar |  | Loading acceptance code |
| `ykd_siparis_uid` | uniqueidentifier |  | Key of the linked order line |
| `ykd_miktar` | float |  | Quantity |
| `ykd_parti_kodu` | nvarchar |  | Batch code |
| `ykd_lot_no` | int |  | Lot number |
| `ykd_aciklama` | nvarchar |  | Description |
| `ykd_onaylayan_kullanici` | int |  | Approving user |
| `ykd_durumu` | tinyint |  | Status |
| `ykd_depono` | int |  | Warehouse number |
| `ykd_teslim_miktar` | float |  | Quantity delivered |
| `ykd_sirano` | int |  | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ykd_yukleme_kabul_kodu` | [`YUKLEME_KABUL`](#yukleme_kabul) | yk_kodu = ykd_yukleme_kabul_kodu |
| `ykd_siparis_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | sip_Guid = ykd_siparis_uid |
| `ykd_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | pl_partikodu = ykd_parti_kodu |
| `ykd_onaylayan_kullanici` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = ykd_onaylayan_kullanici |
| `ykd_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = ykd_depono |
