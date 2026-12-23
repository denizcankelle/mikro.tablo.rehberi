# Kasa, Banka ve Kredi Modülü

[← Ana sayfa](../README.md) · 4 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`KASALAR`](#kasalar) | Kasa kartları; nakit dışında çek, senet ve kart kasaları da burada tutulur | 11 |
| [`BANKALAR`](#bankalar) | Banka hesap kartları | 36 |
| [`KREDI_SOZLESMESI_TANIMLARI`](#kredi_sozlesmesi_tanimlari) | Banka kredisi sözleşmeleri | 4 |
| [`KREDI_SOZLESMESI_TAKSIT_TANIMLARI`](#kredi_sozlesmesi_taksit_tanimlari) | Kredi sözleşmelerinin taksitleri | 7 |

## KASALAR

Kasa kartları; nakit dışında çek, senet ve kart kasaları da burada tutulur

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kas_kod` | nvarchar |  | Kasa kodu |
| `kas_isim` | nvarchar |  | Kasa adı |
| `kas_tip` | tinyint |  | Kasanın türü (nakit, çek, senet gibi) * |
| `kas_firma_no` | int |  | Bağlı olduğu firma |
| `kas_muh_kod` | nvarchar |  | Muhasebe hesap kodu |
| `kas_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `kas_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `kas_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `kas_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `kas_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `kas_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `kas_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = kas_muh_kod |

> Kasa hareketleri `CARI_HESAP_HAREKETLERI` tablosunda `cha_cari_cins = 4` veya `cha_kasa_hizmet = 4` koşuluyla bulunur.

## BANKALAR

Banka hesap kartları

**Birincil anahtar:** `ban_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ban_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `ban_RECno` bulunur |
| `ban_kod` | nvarchar |  | Banka hesabının kodu |
| `ban_ismi` | nvarchar |  | Banka hesabının adı |
| `ban_sube` | nvarchar |  | Şube adı |
| `ban_hesapno` | nvarchar |  | Hesap numarası |
| `ban_IBANKodu` | nvarchar |  | IBAN |
| `ban_firma_no` | int |  | Bağlı olduğu firma |
| `ban_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `ban_muh_kod` | nvarchar |  | Muhasebe hesap kodu |
| `ban_TCMB_Kodu` | nvarchar |  | Bankanın Merkez Bankası kodu |
| `ban_TCMB_Sube_Kodu` | nvarchar |  | Şubenin Merkez Bankası kodu |
| `ban_TCMB_Il_kodu` | nvarchar |  | Şubenin il kodu |
| `ban_SwiftKodu` | nvarchar |  | SWIFT kodu |
| `ban_adr_cadde` | nvarchar |  | Cadde |
| `ban_adr_sokak` | nvarchar |  | Sokak |
| `ban_adr_ilce` | nvarchar |  | İlçe |
| `ban_adr_il` | nvarchar |  | İl |
| `ban_adr_ulke` | nvarchar |  | Ülke |
| `ban_tel_no1` | nvarchar |  | Birinci telefon numarası |
| `ban_hesap_tip` | tinyint |  | Hesabın türü |
| `ban_musteri_no` | nvarchar |  | Bankadaki müşteri numarası |
| `ban_temsilci` | nvarchar |  | Bankadaki müşteri temsilcisi |
| `ban_adr_mahalle` | nvarchar |  | Mahalle |
| `ban_adr_Semt` | nvarchar |  | Semt |
| `ban_adr_posta_kodu` | nvarchar |  | Posta kodu |
| `ban_tel_no2` | nvarchar |  | İkinci telefon numarası |
| `ban_tel_faxno` | nvarchar |  | Faks numarası |
| `ban_tah_cek_muh_kod` | nvarchar |  | Tahsile verilen çeklerin muhasebe hesabı |
| `ban_tem_muh_kod` | nvarchar |  | Teminata verilen kıymetlerin muhasebe hesabı |
| `ban_ufrs_muh_kod` | nvarchar |  | UFRS muhasebe hesabı |
| `ban_vade_fark_yuzde` | float |  | Vade farkı yüzdesi |
| `ban_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `ban_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `ban_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `ban_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `ban_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ban_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = ban_muh_kod |

> Banka hareketleri `CARI_HESAP_HAREKETLERI` tablosunda `cha_cari_cins = 2` veya `cha_kasa_hizmet = 2` koşuluyla bulunur.

## KREDI_SOZLESMESI_TANIMLARI

Banka kredisi sözleşmeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `krsoz_kodu` | nvarchar |  | Sözleşme kodu |
| `krsoz_sozbankakodu` | nvarchar |  | Kredinin alındığı banka |
| `krsoz_kreditutari` | float |  | Kredi tutarı |
| `krsoz_iptal` | bit |  | Kayıt iptal edildiyse 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `krsoz_sozbankakodu` | [`BANKALAR`](#bankalar) | ban_kod = krsoz_sozbankakodu |

## KREDI_SOZLESMESI_TAKSIT_TANIMLARI

Kredi sözleşmelerinin taksitleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `krsoztaksit_sozkodu` | nvarchar |  | Sözleşme kodu |
| `krsoztaksit_vade` | datetime |  | Taksit vadesi |
| `krsoztaksit_anapara` | float |  | Anapara tutarı |
| `krsoztaksit_faiz` | float |  | Faiz tutarı |
| `krsoztaksit_bsmv` | float |  | BSMV tutarı |
| `krsoztaksit_kalananapara` | float |  | Kalan anapara |
| `krsoztaksit_faizorani` | float |  | Faiz oranı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `krsoztaksit_sozkodu` | [`KREDI_SOZLESMESI_TANIMLARI`](#kredi_sozlesmesi_tanimlari) | krsoz_kodu = krsoztaksit_sozkodu |
