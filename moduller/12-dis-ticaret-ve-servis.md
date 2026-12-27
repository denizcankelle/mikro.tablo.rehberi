# Dış Ticaret, Servis ve Bakım Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ITHALAT_DOSYALARI`](#ithalat_dosyalari) | İthalat dosyaları | 29 |
| [`IHRACAT_DOSYALARI`](#ihracat_dosyalari) | İhracat dosyaları | 24 |
| [`CIHAZ_HAREKETLERI`](#cihaz_hareketleri) | Seri numaralı ürünlerin stok hareketleriyle bağı | 5 |
| [`ITHALAT_MUHASEBE_GRUPLARI`](#ithalat_muhasebe_gruplari) | İthalat muhasebe grupları | 14 |
| [`SON_KULLANICILAR`](#son_kullanicilar) | Ürünün son kullanıcıları | 27 |
| [`CIHAZ_SORUNLARI`](#cihaz_sorunlari) | Servisteki cihaz sorunları | 13 |
| [`TCGB_EKKOD_TANIMLARI`](#tcgb_ekkod_tanimlari) | Gümrük beyannamesi ek kodları | 3 |

## ITHALAT_DOSYALARI

İthalat dosyaları

**Birincil anahtar:** `ith_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ith_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `ith_RECno` bulunur |
| `ith_kodu` | nvarchar |  | Dosya kodu |
| `ith_ismi` | nvarchar |  | Dosya adı |
| `ith_GGB_tarihi` | datetime |  | Gümrük giriş beyannamesinin tarihi |
| `ith_Araci_CariKodu` | nvarchar |  | Aracının cari kodu |
| `ith_dovizcinsi` | tinyint |  | Döviz cinsi |
| `ith_GGB_no` | nvarchar |  | Gümrük giriş beyannamesinin numarası |
| `ith_ulkekodu` | nvarchar |  | Ülke kodu |
| `ith_gumrukkodu` | nvarchar |  | Gümrük idaresinin kodu |
| `ith_gumrukmusaviri` | nvarchar |  | Gümrük müşaviri |
| `ith_teslimsekli` | tinyint |  | Teslim şekli |
| `ith_odemesekli` | tinyint |  | Ödeme şekli |
| `ith_nakliyeci` | nvarchar |  | Nakliyeci |
| `ith_Akreditif` | nvarchar |  | Akreditif bilgisi |
| `ith_firmano` | int |  | Firma numarası |
| `ith_subeno` | int |  | Şube numarası |
| `ith_satici` | nvarchar |  | Malın alındığı satıcı |
| `ith_Araci_Banka` | nvarchar |  | Aracı banka |
| `ith_tasimasekli` | tinyint |  | Taşıma şekli * |
| `ith_vasitano` | nvarchar |  | Taşıtın plakası veya numarası |
| `ith_MalBedeliMuhKodu` | nvarchar |  | Mal bedeli hesabı |
| `ith_MuhGrupKodu` | nvarchar |  | İthalat muhasebe grubu |
| `ith_MuhKodu_1 … ith_MuhKodu_20` | nvarchar |  | Masraf kalemlerinin hesapları |
| `ith_Mense_ulkekodu` | nvarchar |  | Menşe ülkenin kodu |
| `ith_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `ith_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `ith_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `ith_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `ith_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ith_satici` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ith_satici |
| `ith_MuhGrupKodu` | [`ITHALAT_MUHASEBE_GRUPLARI`](#ithalat_muhasebe_gruplari) | IthMuh_kod = ith_MuhGrupKodu |

## IHRACAT_DOSYALARI

İhracat dosyaları

**Birincil anahtar:** `ihr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ihr_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `ihr_RECno` bulunur |
| `ihr_GCB_Tarihi` | datetime |  | Gümrük çıkış beyannamesinin tarihi |
| `ihr_GCB_No` | nvarchar |  | Gümrük çıkış beyannamesinin numarası |
| `ihr_kodu` | nvarchar |  | İhracat dosyası kodu |
| `ihr_ismi` | nvarchar |  | İhracat dosyasının adı |
| `ihr_firmano` | int |  | Firma numarası |
| `ihr_subeno` | int |  | Şube numarası |
| `ihr_Satici` | nvarchar |  | Dosyanın ait olduğu cari * |
| `ihr_UlkeKodu` | nvarchar |  | Ülke kodu |
| `ihr_GumrukKodu` | nvarchar |  | Gümrük kodu |
| `ihr_TeslimSekli` | tinyint |  | Teslim şekli * |
| `ihr_OdemeSekli` | tinyint |  | Ödeme şekli * |
| `ihr_DovizCinsi` | tinyint |  | Dosyanın döviz cinsi |
| `ihr_AraciBanka` | nvarchar |  | Aracı banka |
| `ihr_Tasima` | tinyint |  | Taşıma şekli * |
| `ihr_VasitaNo` | nvarchar |  | Taşıtın plakası veya numarası |
| `ihr_Nakliyeci` | nvarchar |  | Nakliyeci |
| `ihr_GumrukMusaviri` | nvarchar |  | Gümrük müşaviri |
| `ihr_Intac_Tarihi` | datetime |  | İntaç tarihi; malın fiilen ihraç edildiği gün |
| `ihr_Cikis_ulkekodu` | nvarchar |  | Çıkış ülkesinin kodu |
| `ihr_Mense_ulkekodu` | nvarchar |  | Menşe ülkenin kodu |
| `ihr_Araci_CariKodu` | nvarchar |  | Aracı carinin kodu |
| `ihr_Akreditif` | nvarchar |  | Akreditif numarası |
| `ihr_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ihr_Araci_CariKodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = ihr_Araci_CariKodu |

## CIHAZ_HAREKETLERI

Seri numaralı ürünlerin stok hareketleriyle bağı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ChHar_SeriNo` | nvarchar |  | Seri numarası |
| `ChHar_master_uid` | uniqueidentifier |  | Ait olduğu stok hareketinin anahtarı |
| `ChHar_StokKodu` | nvarchar |  | Cihazın stok kodu |
| `ChHar_master_tablo` | tinyint |  | Bağlı hareketin hangi tabloda olduğu * |
| `ChHar_rezerve_fl` | bit |  | Seri numarası ayrılmışsa 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ChHar_master_uid` | [`STOK_HAREKETLERI`](04-stok-hareketleri-ve-depo.md#stok_hareketleri) | sth_Guid = ChHar_master_uid |
| `ChHar_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = ChHar_StokKodu |

## ITHALAT_MUHASEBE_GRUPLARI

İthalat muhasebe grupları

**Birincil anahtar:** `IthMuh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IthMuh_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `IthMuh_kod` | nvarchar |  | İthalat muhasebe grubu kodu |
| `IthMuh_ismi` | nvarchar |  | İthalat muhasebe grubunun adı |
| `IthMuh_navlun_muh_kod` | nvarchar |  | Navlun hesabı |
| `IthMuh_sigorta_muh_kod` | nvarchar |  | Sigorta hesabı |
| `IthMuh_gumruk_muh_kod` | nvarchar |  | Gümrük hesabı |
| `IthMuh_banka_muh_kod` | nvarchar |  | Banka masrafı hesabı |
| `IthMuh_diger1_muh_kod … IthMuh_diger6_muh_kod` | nvarchar |  | Diğer masrafların hesapları |
| `IthMuh_MalBedeliMuhKodu` | nvarchar |  | Mal bedeli hesabı |
| `IthMuh_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `IthMuh_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `IthMuh_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `IthMuh_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `IthMuh_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IthMuh_navlun_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = IthMuh_navlun_muh_kod |

## SON_KULLANICILAR

Ürünün son kullanıcıları

**Birincil anahtar:** `tuk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `tuk_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `tuk_kodu` | nvarchar |  | Son kullanıcı kodu |
| `tuk_ismi` | nvarchar |  | Son kullanıcının adı |
| `tuk_Adr1_Cadde` | nvarchar |  | Birinci adresin caddesi |
| `tuk_Adr1_mahalle` | nvarchar |  | Birinci adresin mahallesi |
| `tuk_Adr1_Sokak` | nvarchar |  | Birinci adresin sokağı |
| `tuk_Adr1_Postakodu` | nvarchar |  | Birinci adresin posta kodu |
| `tuk_Adr1_Ilce` | nvarchar |  | Birinci adresin ilçesi |
| `tuk_Adr1_Il` | nvarchar |  | Birinci adresin ili |
| `tuk_Adr1_Ulke` | nvarchar |  | Birinci adresin ülkesi |
| `tuk_Tel1_Ulkekod` | nvarchar |  | Birinci telefonun ülke kodu |
| `tuk_Tel1_Bolgekod` | nvarchar |  | Birinci telefonun alan kodu |
| `tuk_Tel1_TelNo1` | nvarchar |  | Birinci telefon numarası |
| `tuk_yetkili1 … tuk_yetkili2` | nvarchar |  | İlgili kişiler |
| `tuk_ceptel1 … tuk_ceptel2` | nvarchar |  | Cep telefonları |
| `tuk_email1 … tuk_email2` | nvarchar |  | E-posta adresleri |
| `tuk_GrpKodu` | nvarchar |  | Grup kodu |
| `tuk_MuhKodu` | nvarchar |  | Muhasebe hesabı |
| `tuk_cari_kodu` | nvarchar |  | Bağlı olduğu cari |
| `tuk_sektor_kodu` | nvarchar |  | Sektör kodu |
| `tuk_bolge_kodu` | nvarchar |  | Bölge kodu |
| `tuk_kilitli_flg` | bit |  | Kayıt kilitliyse 1 |
| `tuk_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `tuk_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `tuk_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `tuk_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `tuk_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `tuk_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = tuk_cari_kodu |
| `tuk_bolge_kodu` | [`CARI_HESAP_BOLGELERI`](01-cari-hesaplar.md#cari_hesap_bolgeleri) | bol_kod = tuk_bolge_kodu |

> İkinci adres ve telefon için aynı alanlar `tuk_Adr2_` ve `tuk_Tel2_` ile başlar.

## CIHAZ_SORUNLARI

Servisteki cihaz sorunları

**Birincil anahtar:** `chs_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `chs_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `chs_kodu` | nvarchar |  | Sorun kodu |
| `chs_cihaz` | nvarchar |  | Sorunun ait olduğu cihaz |
| `chs_sorun` | nvarchar |  | Sorunun tanımı |
| `chs_stok_ana_grup_kodu` | nvarchar |  | Sorunun geçerli olduğu stok ana grubu |
| `chs_grup_kodu` | nvarchar |  | Sorun grubu kodu |
| `chs_sinif_kodu` | nvarchar |  | Sorun sınıfı kodu |
| `chs_sorun_giderme_suresi` | int |  | Sorunu giderme süresi * |
| `chs_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `chs_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `chs_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `chs_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `chs_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `chs_stok_ana_grup_kodu` | [`STOK_ANA_GRUPLARI`](03-stok-kartlari.md#stok_ana_gruplari) | san_kod = chs_stok_ana_grup_kodu |

## TCGB_EKKOD_TANIMLARI

Gümrük beyannamesi ek kodları

**Birincil anahtar:** `ediek_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ediek_Guid` | uniqueidentifier |  | Kaydın anahtarı |
| `ediek_ekkodu` | nvarchar |  | Ek kod |
| `ediek_ekaciklama` | nvarchar |  | Ek açıklama |
