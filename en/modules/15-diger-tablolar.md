# Other Tables Without Field Lists

[← Home](../README.md) · [Türkçe](../../moduller/15-diger-tablolar.md) · 98 tables

| Table | Description |
|---|---|
| [`ODEME_LISTESI`](#odeme_listesi) | Prepared payment lists |
| [`ODEME_TANIMLARI`](#odeme_tanimlari) | Payment type definitions |
| [`ODEME_EMRI_ACILISLARI`](#odeme_emri_acilislari) | Opening checks and promissory notes entered at the start of use |
| [`CARI_HESAP_SOZLESMELERI`](#cari_hesap_sozlesmeleri) | Contracts made with accounts |
| [`CARI_HESAP_TASIT_PLAKALARI`](#cari_hesap_tasit_plakalari) | Vehicle license plates of accounts |
| [`CARI_MUSTAHSIL_TANIMLARI`](#cari_mustahsil_tanimlari) | Additional information for producer (müstahsil) accounts |
| [`CARI_HAREKETLER_SATIS_MALIYETLERI`](#cari_hareketler_satis_maliyetleri) | Cost of sales allocated to account transactions |
| [`STOK_BIRIMLERI`](#stok_birimleri) | Unit name definitions |
| [`STOK_ALTERNATIFLERI`](#stok_alternatifleri) | Items that can substitute for another item |
| [`STOK_PRIM_TANIMLARI`](#stok_prim_tanimlari) | Sales commission definitions |
| [`BARKOD_ETIKET_TANIMLARI`](#barkod_etiket_tanimlari) | Barcode label designs |
| [`ASORTI_TANIMLARI`](#asorti_tanimlari) | Assortment (color and size distribution) definitions |
| [`RAF_ADRESLERI`](#raf_adresleri) | Shelf addresses within the warehouse |
| [`KONSINYE_HAREKETLERI`](#konsinye_hareketleri) | Movements of goods given and received on consignment |
| [`STOK_REZERVASYONLARI`](#stok_rezervasyonlari) | Stock reserved for orders |
| [`TAMAMLAYICI_STOKLAR`](#tamamlayici_stoklar) | Items suggested together with another item |
| [`RAKIP_STOKLAR`](#rakip_stoklar) | Monitored competitor products |
| [`PROMOSYON_TANIMLARI`](#promosyon_tanimlari) | Promotion definitions |
| [`SIPARIS_ESLEME`](#siparis_esleme) | Matching of orders with each other and with other records |
| [`SIPARISLER_OZET`](#siparisler_ozet) | Order totals summarized by period |
| [`TEKLIF_TANIMLARI`](#teklif_tanimlari) | Definitions for quotation headers |
| [`KAPAMA_NEDENLERI_TANIMLARI`](#kapama_nedenleri_tanimlari) | Reasons for closing orders and quotations |
| [`TESLIM_TURLERI`](#teslim_turleri) | Delivery terms definitions |
| [`KREDI_KARTLARI`](#kredi_kartlari) | Credit card records |
| [`FIRMA_KREDI_KARTI_TANIMLARI`](#firma_kredi_karti_tanimlari) | The company's own credit cards |
| [`BUTCELENEN_NAKIT_AKIS`](#butcelenen_nakit_akis) | Cash flow budget |
| [`NAKIT_AKIS_TABLOSU`](#nakit_akis_tablosu) | Cash flow statement definition |
| [`FINANSAL_SOZLESMELER`](#finansal_sozlesmeler) | Finance leases and similar contracts |
| [`YEREL_BANKA_KODLARI`](#yerel_banka_kodlari) | Bank and branch codes |
| [`HESAP_OZETI_ISLEM_KODLARI`](#hesap_ozeti_islem_kodlari) | Transaction codes used when importing bank statements |
| [`MUHASEBE_FISLERI_OZET`](#muhasebe_fisleri_ozet) | Accounting slip totals summarized by period |
| [`MUHASEBE_HESAP_GRUPLARI`](#muhasebe_hesap_gruplari) | G/L account groups |
| [`MUHASEBE_FIS_GRUBU_TANIMLARI`](#muhasebe_fis_grubu_tanimlari) | Accounting slip groups |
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
| [`DONEMLERE_YAYILAN_HIZMETLER`](#donemlere_yayilan_hizmetler) | Income and expenses spread over future periods |
| [`DAGITIM_ANAHTARI_TANIMLARI`](#dagitim_anahtari_tanimlari) | Expense allocation keys |
| [`DEMIRBAS_GRUPLARI`](#demirbas_gruplari) | Fixed asset groups |
| [`DEMIRBAS_MALIYIL_TANIMLARI`](#demirbas_maliyil_tanimlari) | Value and depreciation of fixed assets by fiscal year |
| [`ZIMMET_YERLERI`](#zimmet_yerleri) | Locations of fixed assets assigned to custody |
| [`E_FATURA_ISLEMLERI`](#e_fatura_islemleri) | Records of e-invoice sending and receiving operations |
| [`E_FATURA_TANIMLARI`](#e_fatura_tanimlari) | Company settings for e-invoice use |
| [`GTIP_TANIMLARI`](#gtip_tanimlari) | Customs tariff (GTIP) number definitions |
| [`ITHALAT_MUHASEBE_GRUPLARI`](#ithalat_muhasebe_gruplari) | Import accounting groups |
| [`YATIRIM_TESVIKLERI`](#yatirim_tesvikleri) | Investment incentive certificates |
| [`DIIB_TANIMLARI`](#diib_tanimlari) | Inward processing permits |
| [`SON_KULLANICILAR`](#son_kullanicilar) | End users of the product |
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

## ODEME_TANIMLARI

Payment type definitions

## ODEME_EMRI_ACILISLARI

Opening checks and promissory notes entered at the start of use

## CARI_HESAP_SOZLESMELERI

Contracts made with accounts

## CARI_HESAP_TASIT_PLAKALARI

Vehicle license plates of accounts

## CARI_MUSTAHSIL_TANIMLARI

Additional information for producer (müstahsil) accounts

## CARI_HAREKETLER_SATIS_MALIYETLERI

Cost of sales allocated to account transactions

## STOK_BIRIMLERI

Unit name definitions

## STOK_ALTERNATIFLERI

Items that can substitute for another item

## STOK_PRIM_TANIMLARI

Sales commission definitions

## BARKOD_ETIKET_TANIMLARI

Barcode label designs

## ASORTI_TANIMLARI

Assortment (color and size distribution) definitions

## RAF_ADRESLERI

Shelf addresses within the warehouse

## KONSINYE_HAREKETLERI

Movements of goods given and received on consignment

## STOK_REZERVASYONLARI

Stock reserved for orders

## TAMAMLAYICI_STOKLAR

Items suggested together with another item

## RAKIP_STOKLAR

Monitored competitor products

## PROMOSYON_TANIMLARI

Promotion definitions

## SIPARIS_ESLEME

Matching of orders with each other and with other records

## SIPARISLER_OZET

Order totals summarized by period

## TEKLIF_TANIMLARI

Definitions for quotation headers

## KAPAMA_NEDENLERI_TANIMLARI

Reasons for closing orders and quotations

## TESLIM_TURLERI

Delivery terms definitions

## KREDI_KARTLARI

Credit card records

## FIRMA_KREDI_KARTI_TANIMLARI

The company's own credit cards

## BUTCELENEN_NAKIT_AKIS

Cash flow budget

## NAKIT_AKIS_TABLOSU

Cash flow statement definition

## FINANSAL_SOZLESMELER

Finance leases and similar contracts

## YEREL_BANKA_KODLARI

Bank and branch codes

## HESAP_OZETI_ISLEM_KODLARI

Transaction codes used when importing bank statements

## MUHASEBE_FISLERI_OZET

Accounting slip totals summarized by period

## MUHASEBE_HESAP_GRUPLARI

G/L account groups

## MUHASEBE_FIS_GRUBU_TANIMLARI

Accounting slip groups

## MALI_TABLOLAR

Definitions of financial statements such as the balance sheet and income statement

## ENFLASYON_ENDEKSLERI

Indices used for inflation adjustment

## E_DEFTER_HAREKETLERI

E-ledger submission records

## ISLETME_HAREKETLERI

Entries of the simplified business ledger (isletme defteri)

## ISLETME_HESAP_PLANI

Chart of accounts of the simplified business ledger

## VERGI_DAIRELERI

List of tax offices

## VERGI_TAHAKKUKLARI

Tax accrual records

## ISEMRI_STOK_TUKETIMLERI

Items consumed by work orders

## ISEMRI_MUHASEBE_GRUPLARI

Work order accounting groups

## ISMERKEZI_GRUPLARI

Work center groups

## URUN_ROTA_DETAYLARI

Detail lines of the product routing

## URUN_RECETE_REVIZYONLARI

Revisions of the product recipe

## URETIM_TALEPLERI

Production requests

## URETIM_HATALARI

Production defect definitions

## URETIM_OPERASYON_HATALARI

Defects that occurred in operations

## VARDIYALAR

Shift definitions

## KALIP_APARAT_TANIMLARI

Mold and fixture cards

## MAKINALAR

Machine cards

## MAKINA_HAREKETLERI

Machine maintenance and breakdown records

## HIZMET_MASRAF_TIPLERI

Service and expense type definitions

## HIZMET_MASRAF_GRUPLARI

Service and expense groups

## HIZMET_SATIS_SOZLESMELERI

Service sales contracts

## DONEMLERE_YAYILAN_HIZMETLER

Income and expenses spread over future periods

## DAGITIM_ANAHTARI_TANIMLARI

Expense allocation keys

## DEMIRBAS_GRUPLARI

Fixed asset groups

## DEMIRBAS_MALIYIL_TANIMLARI

Value and depreciation of fixed assets by fiscal year

## ZIMMET_YERLERI

Locations of fixed assets assigned to custody

## E_FATURA_ISLEMLERI

Records of e-invoice sending and receiving operations

## E_FATURA_TANIMLARI

Company settings for e-invoice use

## GTIP_TANIMLARI

Customs tariff (GTIP) number definitions

## ITHALAT_MUHASEBE_GRUPLARI

Import accounting groups

## YATIRIM_TESVIKLERI

Investment incentive certificates

## DIIB_TANIMLARI

Inward processing permits

## SON_KULLANICILAR

End users of the product

## SERVIS_HAREKETLERI

Technical service records

## SERVIS_ISEMIRLERI

Technical service work orders

## ZIYARET_HAREKETLERI

Customer visit records

## KIRALAMA_SOZLESMELERI

Rental contracts

## KARGO_GONDERILERI

Courier shipment records

## KARGO_TANIMLARI

Courier company definitions

## PERSONEL_GOREV_TANIMLARI

Employee job definitions

## PERSONEL_UNVAN_TANIMLARI

Employee title definitions

## PERSONEL_DEVAM_KONTROL

Employee entry and exit records

## PERSONEL_ICRA_TANIMLARI

Employees' wage garnishment files

## PERSONEL_AVANS_TALEPLERI

Employee advance requests

## PERSONEL_AILE_TANIMLARI

Family members of employees

## GENEL_PARAMETRELER

General program settings

## KULLANICI_GRUPLARI

User groups

## KULLANICI_ONAY_TANIMLARI

Users' approval authorizations

## PERIYODIK_EVRAKLAR

Documents repeated at regular intervals

## ILLER

List of provinces

## ULKELER

List of countries

## ALINAN_TEKLIFLER

Quotations received from vendors

## BAKIM_HAREKETLERI

Service and maintenance operations

## BAKIM_KABUL_HAREKETLERI

Devices accepted for service

## BAKIM_SOZLESME_HAREKETLERI

Maintenance contracts

## BAKIM_SARFIYATLARI

Materials and labor used in maintenance

## E_IRSALIYE_DETAYLARI

E-delivery note, vehicle and driver details of delivery notes

## CIHAZ_GRUPLARI

Groups of serial-numbered devices

## STOK_BAG_TANIMLARI

Bundle definitions of items tracked by bundle

## PROMOPUAN_TANIMLARI

Promotion point definitions

## KIRALAMA_HAREKETLERI

Transactions of rental operations

## TAKVIMLER

Working calendars

## YUKLEME_KABUL

Vehicle loading and acceptance documents

## YUKLEME_KABUL_DETAY

Lines of loading and acceptance documents
