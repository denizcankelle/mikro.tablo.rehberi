# Table Relationships

[← Home](../README.md) · [Türkçe](../../mikro/iliski-semasi.md)

The diagrams show the logic of the links. Card tables are joined by code, transactions by `Guid`. The v15 equivalents are explained under [versions](versions.md).

## Sales and purchasing

```mermaid
erDiagram
    CARI_HESAPLAR ||--o{ CARI_HESAP_ADRESLERI : "cari_kod = adr_cari_kod"
    CARI_HESAPLAR ||--o{ VERILEN_TEKLIFLER : "cari_kod = tkl_cari_kod"
    CARI_HESAPLAR ||--o{ SIPARISLER : "cari_kod = sip_musteri_kod"
    VERILEN_TEKLIFLER ||--o{ SIPARISLER : "tkl_Guid = sip_teklif_uid"
    SIPARISLER ||--o{ STOK_HAREKETLERI : "sip_Guid = sth_sip_uid"
    CARI_HESAP_HAREKETLERI ||--o{ STOK_HAREKETLERI : "cha_Guid = sth_fat_uid"
    STOKLAR ||--o{ SIPARISLER : "sto_kod = sip_stok_kod"
    STOKLAR ||--o{ STOK_HAREKETLERI : "sto_kod = sth_stok_kod"
```

## Stock and warehouse

```mermaid
erDiagram
    STOK_ANA_GRUPLARI ||--o{ STOK_ALT_GRUPLARI : "san_kod = sta_ana_grup_kod"
    STOK_ANA_GRUPLARI ||--o{ STOKLAR : "san_kod = sto_anagrup_kod"
    STOK_MARKALARI ||--o{ STOKLAR : "mrk_kod = sto_marka_kodu"
    STOKLAR ||--o{ BARKOD_TANIMLARI : "sto_kod = bar_stokkodu"
    STOKLAR ||--o{ STOK_SATIS_FIYAT_LISTELERI : "sto_kod = sfiyat_stokkod"
    STOK_SATIS_FIYAT_LISTE_TANIMLARI ||--o{ STOK_SATIS_FIYAT_LISTELERI : "sfl_sirano = sfiyat_listesirano"
    DEPOLAR ||--o{ STOK_HAREKETLERI : "dep_no = sth_giris_depo_no, sth_cikis_depo_no"
    PARTILOT ||--o{ STOK_HAREKETLERI : "pl_partikodu, pl_lotno"
    STOKLAR ||--o{ SAYIM_SONUCLARI : "sto_kod = sym_Stokkodu"
```

## Finance

Which table `cha_kod` and `cha_kasa_hizkod` refer to depends on the kind of account.

```mermaid
erDiagram
    CARI_HESAPLAR ||--o{ CARI_HESAP_HAREKETLERI : "cha_cari_cins = 0"
    BANKALAR ||--o{ CARI_HESAP_HAREKETLERI : "kind 2"
    HIZMET_HESAPLARI ||--o{ CARI_HESAP_HAREKETLERI : "kind 3"
    KASALAR ||--o{ CARI_HESAP_HAREKETLERI : "kind 4"
    MASRAF_HESAPLARI ||--o{ CARI_HESAP_HAREKETLERI : "kind 5"
    ODEME_EMIRLERI ||--o{ CARI_HESAP_HAREKETLERI : "sck_refno = cha_trefno"
    CARI_HESAPLAR ||--o{ ODEME_EMIRLERI : "cari_kod = sck_sahip_cari_kodu"
    CARI_HESAP_HAREKETLERI ||--o{ CARI_HAREKET_ODEME_VADELERI : "document type, series, sequence"
    CARI_HESAP_HAREKETLERI ||--o| EBELGE_EVRAK_HAREKETLERI : "cha_Guid = ebh_related_uid"
    CARI_HESAP_HAREKETLERI ||--o{ CARI_HAREKET_BORC_ALACAK_ESLEME : "cha_Guid = chk_Borc_uid, chk_Alc_uid"
```

## Accounting

```mermaid
erDiagram
    MUHASEBE_HESAP_PLANI ||--o{ MUHASEBE_FISLERI : "muh_hesap_kod = fis_hesap_kod"
    SORUMLULUK_MERKEZLERI ||--o{ MUHASEBE_FISLERI : "som_kod = fis_sorumluluk_kodu"
    PROJELER ||--o{ MUHASEBE_FISLERI : "pro_kodu = fis_proje_kodu"
    CARI_HESAP_HAREKETLERI ||--o{ MUHASEBE_FISLERI : "cha_Guid = fis_ticari_uid (type 2)"
    STOK_HAREKETLERI ||--o{ MUHASEBE_FISLERI : "sth_Guid = fis_ticari_uid (type 1)"
```

## Production

```mermaid
erDiagram
    STOKLAR ||--o{ URUN_RECETELERI : "sto_kod = rec_anakod, rec_tuketim_kod"
    ISEMIRLERI ||--o{ URETIM_MALZEME_PLANLAMA : "is_Kod = upl_isemri"
    ISEMIRLERI ||--o{ ISEMRI_MALZEME_DURUMLARI : "is_Kod = ish_isemri"
    ISEMIRLERI ||--o{ URETIM_ROTA_PLANLARI : "is_Kod = RtP_IsEmriKodu"
    ISEMIRLERI ||--o{ URETIM_OPERASYON_HAREKETLERI : "is_Kod = OpT_IsEmriKodu"
    URETIM_OPERASYONLARI ||--o{ URETIM_ROTA_PLANLARI : "Op_Kodu = RtP_OperasyonKodu"
    URETIM_OPERASYON_HAREKETLERI ||--o{ URETIM_OPERASYON_GECIKMELERI : "OpT_Guid = opg_OpTamam_uid"
    URETIM_GECIKME_NEDENLERI ||--o{ URETIM_OPERASYON_GECIKMELERI : "GckNdn_kod = opg_GecikmeKodu"
    ISEMIRLERI ||--o{ STOK_HAREKETLERI : "is_Kod = sth_isemri_gider_kodu"
```
