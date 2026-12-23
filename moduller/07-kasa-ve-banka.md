# Kasa, Banka ve Kredi Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`KASALAR`](#kasalar) | Kasa kartları; nakit dışında çek, senet ve kart kasaları da burada tutulur | 11 |
| [`BANKALAR`](#bankalar) | Banka hesap kartları | 36 |
| [`KREDI_SOZLESMESI_TANIMLARI`](#kredi_sozlesmesi_tanimlari) | Banka kredisi sözleşmeleri | 28 |
| [`KREDI_SOZLESMESI_TAKSIT_TANIMLARI`](#kredi_sozlesmesi_taksit_tanimlari) | Kredi sözleşmelerinin taksitleri | 15 |
| [`KREDI_KARTLARI`](#kredi_kartlari) | Kredi kartı kayıtları | 13 |
| [`FINANSAL_SOZLESMELER`](#finansal_sozlesmeler) | Finansal kiralama ve benzeri sözleşmeler | 18 |
| [`FINANSAL_SOZLESME_TAKSITLERI`](#finansal_sozlesme_taksitleri) | Finansal sözleşme taksitleri | 14 |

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
| `krsoz_aciklama` | nvarchar |  | Sözleşmenin açıklaması |
| `krsoz_firmano` | int |  | Firma numarası |
| `krsoz_subeno` | int |  | Şube numarası |
| `krsoz_dovizcinsi` | tinyint |  | Kredinin döviz cinsi |
| `krsoz_tipi` | tinyint |  | Kredi tipi * |
| `krsoz_kullanimtarihi` | datetime |  | Kredinin kullanım tarihi |
| `krsoz_kapanistarihi` | datetime |  | Kredinin kapanış tarihi |
| `krsoz_taksitsayisi` | smallint |  | Taksit sayısı |
| `krsoz_taksitaraligi` | smallint |  | Taksitler arasındaki süre |
| `krsoz_taksittipi` | tinyint |  | Taksit tipi * |
| `krsoz_faiztipi` | tinyint |  | Faiz tipi * |
| `krsoz_faizorani` | float |  | Faiz oranı |
| `krsoz_faiztutari` | float |  | Toplam faiz tutarı |
| `krsoz_bmsvorani` | float |  | BSMV oranı |
| `krsoz_kkdforani` | float |  | KKDF oranı |
| `krsoz_alinanucret` | float |  | Bankanın aldığı ücret |
| `krsoz_anaparamuhkodu` | nvarchar |  | Anapara hesabı |
| `krsoz_uvanaparamuhkodu` | nvarchar |  | Uzun vadeli anapara hesabı |
| `krsoz_faizmuhkodu` | nvarchar |  | Faiz gideri hesabı |
| `krsoz_bsmvmuhkodu` | nvarchar |  | BSMV hesabı |
| `krsoz_kkdfmuhkodu` | nvarchar |  | KKDF hesabı |
| `krsoz_ucretmuhkodu` | nvarchar |  | Banka ücreti hesabı |
| `krsoz_ftgecerliliktarihi1 … krsoz_ftgecerliliktarihi20` | datetime |  | Değişken faizde oranların geçerlilik tarihleri |
| `krsoz_ftfaizorani1 … krsoz_ftfaizorani20` | float |  | Değişken faizde bu tarihlerin faiz oranları |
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
| `krsoztaksit_taksitno` | smallint |  | Taksit numarası |
| `krsoztaksit_taksit` | float |  | Taksit tutarı |
| `krsoztaksit_kkdf` | float |  | KKDF tutarı |
| `krsoztaksit_odemeevrakseri` | nvarchar |  | Ödeme evrakının serisi |
| `krsoztaksit_odemeevraksira` | int |  | Ödeme evrakının sıra numarası |
| `krsoztaksit_odenen_ana` | float |  | Ödenen tutar, ana para birimiyle |
| `krsoztaksit_odenen_alt` | float |  | Ödenen tutar, alternatif para birimiyle |
| `krsoztaksit_odenen_orj` | float |  | Ödenen tutar, kredinin para birimiyle |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `krsoztaksit_sozkodu` | [`KREDI_SOZLESMESI_TANIMLARI`](#kredi_sozlesmesi_tanimlari) | krsoz_kodu = krsoztaksit_sozkodu |

## KREDI_KARTLARI

Kredi kartı kayıtları

**Birincil anahtar:** `kka_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `kka_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `kka_yetkili_uid` | uniqueidentifier |  | Kart sahibinin cari yetkili kaydı * |
| `kka_no` | nvarchar |  | Kart numarası |
| `kka_sonay` | nvarchar |  | Son kullanma ayı |
| `kka_sonyil` | nvarchar |  | Son kullanma yılı |
| `kka_tipi` | tinyint |  | Kart tipi * |
| `kka_isim` | nvarchar |  | Kart üzerindeki ad |
| `kka_BankaKodu` | nvarchar |  | Kartı veren bankanın kodu |
| `kka_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `kka_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `kka_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `kka_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `kka_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

> Kart bilgisi gizlidir; rapora, dışa aktarmaya veya deneme veritabanına almayın.

## FINANSAL_SOZLESMELER

Finansal kiralama ve benzeri sözleşmeler

**Birincil anahtar:** `FS_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FS_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `FS_firmano` | int |  | Firma numarası |
| `FS_subeno` | int |  | Şube numarası |
| `FS_sozkodu` | nvarchar |  | Sözleşme kodu |
| `FS_sozaciklama` | nvarchar |  | Sözleşmenin açıklaması |
| `FS_sozcarikodu` | nvarchar |  | Leasing şirketinin cari kodu |
| `FS_KVertfingidkodu` | nvarchar |  | Kısa vadeli ertelenmiş finansman gideri hesabı |
| `FS_UVertfingidkodu` | nvarchar |  | Uzun vadeli ertelenmiş finansman gideri hesabı |
| `FS_finasmangidkodu` | nvarchar |  | Finansman gideri hesabı |
| `FS_KVfinkiraborckodu` | nvarchar |  | Kısa vadeli finansal kiralama borcu hesabı |
| `FS_UVfinkiraborckodu` | nvarchar |  | Uzun vadeli finansal kiralama borcu hesabı |
| `FS_TaksitSayisi` | smallint |  | Taksit sayısı |
| `FS_dovizcinsi` | tinyint |  | Sözleşmenin döviz cinsi |
| `FS_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `FS_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `FS_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `FS_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `FS_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FS_sozcarikodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = FS_sozcarikodu |

## FINANSAL_SOZLESME_TAKSITLERI

Finansal sözleşme taksitleri

**Birincil anahtar:** `FST_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FST_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `FST_sozkodu` | nvarchar |  | Taksitin ait olduğu sözleşme |
| `FST_taksitno` | smallint |  | Taksit numarası |
| `FST_vade` | datetime |  | Taksitin vadesi |
| `FST_anapara` | float |  | Anapara tutarı |
| `FST_faiz` | float |  | Faiz tutarı |
| `FST_uzunvade` | bit |  | Taksit uzun vadeli borçtaysa 1 |
| `FST_faturaseri` | nvarchar |  | Taksit faturasının serisi |
| `FST_faturasira` | int |  | Taksit faturasının sıra numarası |
| `FST_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `FST_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `FST_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `FST_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `FST_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FST_sozkodu` | [`FINANSAL_SOZLESMELER`](#finansal_sozlesmeler) | FS_sozkodu = FST_sozkodu |
