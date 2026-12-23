# Üretim Modülü

[← Ana sayfa](../README.md) · 12 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ISEMIRLERI`](#isemirleri) | İş emri kartları | 26 |
| [`URETIM_MALZEME_PLANLAMA`](#uretim_malzeme_planlama) | İş emrinin üreteceği ürünler ile tüketeceği malzemeler | 19 |
| [`ISEMRI_MALZEME_DURUMLARI`](#isemri_malzeme_durumlari) | İş emri malzemelerinin planlanan, sevk edilen ve tüketilen miktarları | 2 |
| [`URETIM_ROTA_PLANLARI`](#uretim_rota_planlari) | İş emrinin operasyon (rota) planı | 15 |
| [`URETIM_OPERASYON_HAREKETLERI`](#uretim_operasyon_hareketleri) | Operasyonlarda gerçekleşen çalışma ve üretim kayıtları | 14 |
| [`URETIM_OPERASYONLARI`](#uretim_operasyonlari) | Üretim operasyonu tanımları | 3 |
| [`IS_MERKEZLERI`](#is_merkezleri) | İş merkezi (makine veya hat) kartları | 4 |
| [`URUN_RECETELERI`](#urun_receteleri) | Ürün reçeteleri (ürün ağacı) satırları | 20 |
| [`URUN_ROTALARI`](#urun_rotalari) | Ürünlerin operasyon sırası (rota) tanımları | 11 |
| [`URETIM_GECIKME_NEDENLERI`](#uretim_gecikme_nedenleri) | Üretimde duruş ve gecikme nedenlerinin tanımları | 3 |
| [`URETIM_OPERASYON_GECIKMELERI`](#uretim_operasyon_gecikmeleri) | Operasyon kayıtlarındaki duruş ve gecikmeler | 4 |
| [`STOK_SARF_RECETELERI`](#stok_sarf_receteleri) | Stok sarf reçeteleri | 20 |

## ISEMIRLERI

İş emri kartları

**Birincil anahtar:** `is_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `is_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `is_RECno` bulunur |
| `is_Kod` | nvarchar |  | İş emri kodu |
| `is_Ismi` | nvarchar |  | İş emri adı |
| `is_BagliOlduguIsemri` | nvarchar |  | Bağlı olduğu üst iş emrinin kodu |
| `is_BaslangicTarihi` | datetime |  | Başlangıç tarihi |
| `is_KapanisTarihi` | datetime |  | Kapanış tarihi |
| `is_SiparisNo_Seri` | nvarchar |  | Kaynak siparişin serisi |
| `is_SiparisNo_Sira` | int |  | Kaynak siparişin sıra numarası |
| `is_EmriDurumu` | tinyint |  | 1 aktif; 0 planlandı ve 2 kapandı * |
| `is_Emri_PlanBitisTarihi` | datetime |  | Planlanan bitiş tarihi |
| `is_Emri_PlanBaslamaTarihi` | datetime |  | Planlanan başlama tarihi |
| `is_ProjeKodu` | nvarchar |  | Proje kodu |
| `is_SorumlulukMerkezi` | nvarchar |  | Sorumluluk merkezi kodu |
| `is_Onceligi` | tinyint |  | Öncelik |
| `is_emri_tipi` | - |  | İş emrinin türü |
| `is_firmano` | int |  | Firma numarası |
| `is_subeno` | int |  | Şube numarası |
| `is_Fason_Fl` | bit |  | İş emri fason ise 1 |
| `is_Emri_AktiflesmeTarihi` | datetime |  | İş emrinin aktif olduğu tarih |
| `is_SipSatirno` | int |  | Bağlı sipariş satırının numarası |
| `is_Aciklama` | nvarchar |  | Açıklama |
| `is_Onayli_fl` | bit |  | İş emri onaylıysa 1 |
| `is_OnaylayanKulNo` | smallint |  | Onaylayan kullanıcının numarası |
| `is_KaynakPlanlamaTerminTarihi` | datetime |  | Kaynak planlamadaki termin tarihi |
| `is_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `is_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `is_ProjeKodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = is_ProjeKodu |
| `is_BagliOlduguIsemri` | [`ISEMIRLERI`](#isemirleri) | is_Kod = is_BagliOlduguIsemri |

## URETIM_MALZEME_PLANLAMA

İş emrinin üreteceği ürünler ile tüketeceği malzemeler

**Birincil anahtar:** `upl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `upl_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `upl_RECno` bulunur |
| `upl_isemri` | nvarchar |  | İş emri kodu |
| `upl_satirno` | int |  | Satır numarası |
| `upl_kodu` | nvarchar |  | Stok kodu |
| `upl_miktar` | float |  | Planlanan miktar |
| `upl_uretim_tuket` | tinyint |  | Satırın yönü: 0 tüketim, 1 üretim |
| `upl_urstokkod` | nvarchar |  | Tüketim satırında üretilen ürünün kodu |
| `upl_uret_miktar` | float |  | Üretilen veya tüketilen miktar * |
| `upl_aciklama` | nvarchar |  | Açıklama |
| `upl_har_tarih` | datetime |  | Hareket tarihi |
| `upl_depno` | int |  | Depo numarası |
| `upl_parti_kod` | nvarchar |  | Parti kodu |
| `upl_lotno` | int |  | Lot numarası |
| `upl_safhano` | smallint |  | Rota safha numarası |
| `upl_sarfmiktari` | float |  | Sarf edilen miktar |
| `upl_rezervasyon_miktari` | float |  | Ayrılan miktar |
| `upl_rezerveden_teslim_edilen` | float |  | Ayrılan miktardan teslim edilen |
| `upl_fasoncukod` | nvarchar |  | Fasoncunun cari kodu |
| `upl_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `upl_isemri` | [`ISEMIRLERI`](#isemirleri) | is_Kod = upl_isemri |
| `upl_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = upl_kodu |
| `upl_depno` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = upl_depno |
| `upl_fasoncukod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = upl_fasoncukod |

## ISEMRI_MALZEME_DURUMLARI

İş emri malzemelerinin planlanan, sevk edilen ve tüketilen miktarları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ish_isemri` | nvarchar |  | İş emri kodu |
| `ish_uret_miktar` | float |  | Üretilen miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ish_isemri` | [`ISEMIRLERI`](#isemirleri) | is_Kod = ish_isemri |

## URETIM_ROTA_PLANLARI

İş emrinin operasyon (rota) planı

**Birincil anahtar:** `RtP_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RtP_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `rtp_RECno` bulunur |
| `RtP_IsEmriKodu` | nvarchar |  | İş emri kodu |
| `RtP_SatirNo` | int |  | Satır numarası |
| `RtP_UrunKodu` | nvarchar |  | Üretilen ürünün kodu |
| `RtP_OperasyonSafhaNo` | smallint |  | Operasyonun safha numarası |
| `RtP_OperasyonKodu` | nvarchar |  | Operasyon kodu |
| `RtP_PlanlananIsMerkezi` | nvarchar |  | Planlanan iş merkezinin kodu |
| `Rtp_PlanlananBaslamaTarihi` | datetime |  | Planlanan başlama tarihi |
| `Rtp_PlanlananBitisTarihi` | datetime |  | Planlanan bitiş tarihi |
| `RtP_PlanlananSure` | int |  | Planlanan süre |
| `RtP_PlanlananMiktar` | float |  | Planlanan miktar |
| `RtP_TamamlananMiktar` | float |  | Tamamlanan miktar |
| `RtP_TamamlananSure` | int |  | Gerçekleşen süre |
| `RtP_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `RtP_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `RtP_IsEmriKodu` | [`ISEMIRLERI`](#isemirleri) | is_Kod = RtP_IsEmriKodu |
| `RtP_UrunKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = RtP_UrunKodu |
| `RtP_OperasyonKodu` | [`URETIM_OPERASYONLARI`](#uretim_operasyonlari) | Op_Kodu = RtP_OperasyonKodu |
| `RtP_PlanlananIsMerkezi` | [`IS_MERKEZLERI`](#is_merkezleri) | IsM_Kodu = RtP_PlanlananIsMerkezi |

## URETIM_OPERASYON_HAREKETLERI

Operasyonlarda gerçekleşen çalışma ve üretim kayıtları

**Birincil anahtar:** `OpT_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OpT_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `OpT_RECno` bulunur |
| `OpT_EvrakSatirNo` | int |  | Satır numarası |
| `OpT_baslamatarihi` | datetime |  | Başlama zamanı |
| `OpT_bitis_tarihi` | datetime |  | Bitiş zamanı |
| `OpT_IsEmriKodu` | nvarchar |  | İş emri kodu |
| `OpT_UrunKodu` | nvarchar |  | Ürün kodu |
| `OpT_OperasyonSafhaNo` | smallint |  | Operasyonun safha numarası |
| `OpT_OperasyonKodu` | nvarchar |  | Operasyon kodu |
| `OpT_ismerkezi` | nvarchar |  | İş merkezinin kodu |
| `OpT_TamamlananMiktar` | float |  | Üretilen miktar |
| `Opt_BozukMiktar` | float |  | Bozuk miktar |
| `OpT_TamamlananSure` | int |  | Harcanan süre |
| `OpT_PersonelKodu` | nvarchar |  | Çalışan personelin kodu |
| `OpT_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OpT_IsEmriKodu` | [`ISEMIRLERI`](#isemirleri) | is_Kod = OpT_IsEmriKodu |
| `OpT_UrunKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = OpT_UrunKodu |
| `OpT_OperasyonKodu` | [`URETIM_OPERASYONLARI`](#uretim_operasyonlari) | Op_Kodu = OpT_OperasyonKodu |
| `OpT_ismerkezi` | [`IS_MERKEZLERI`](#is_merkezleri) | IsM_Kodu = OpT_ismerkezi |

## URETIM_OPERASYONLARI

Üretim operasyonu tanımları

**Birincil anahtar:** `Op_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Op_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `Op_RECno` bulunur |
| `Op_Kodu` | nvarchar |  | Operasyon kodu |
| `Op_Aciklama` | nvarchar |  | Operasyon adı |

## IS_MERKEZLERI

İş merkezi (makine veya hat) kartları

**Birincil anahtar:** `IsM_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IsM_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `IsM_RECno` bulunur |
| `IsM_Kodu` | nvarchar |  | İş merkezi kodu |
| `IsM_Aciklama` | nvarchar |  | İş merkezi adı |
| `IsM_iptal` | bit |  | Kayıt iptal edildiyse 1 |

## URUN_RECETELERI

Ürün reçeteleri (ürün ağacı) satırları

**Birincil anahtar:** `rec_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rec_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `rec_RECno` bulunur |
| `rec_anakod` | nvarchar |  | Üretilen ürünün stok kodu |
| `rec_anabirim` | tinyint |  | Ürünün birim sırası |
| `rec_anamiktar` | float |  | Reçetenin geçerli olduğu ürün miktarı |
| `rec_satirno` | int |  | Satır numarası |
| `rec_tuketim_kod` | nvarchar |  | Tüketilen stokun kodu |
| `rec_tuketim_birim` | tinyint |  | Tüketilen stokun birim sırası |
| `rec_tuketim_miktar` | float |  | Tüketim miktarı |
| `rec_uretim_tuketim` | tinyint |  | Satırın yönü (üretim veya tüketim) |
| `rec_depono` | int |  | Depo numarası |
| `rec_aciklama` | nvarchar |  | Açıklama |
| `rec_safha_no` | smallint |  | Malzemenin tüketildiği üretim safhası |
| `rec_fireyuzde` | float |  | Fire yüzdesi |
| `rec_baslama_tarihi` | datetime |  | Reçete satırının geçerlilik başlangıcı |
| `rec_bitis_tarihi` | datetime |  | Reçete satırının geçerlilik bitişi |
| `rec_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `rec_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `rec_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `rec_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `rec_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `rec_anakod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = rec_anakod |
| `rec_tuketim_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = rec_tuketim_kod |

> Yarı mamulün kendi reçetesi de aynı tabloda, `rec_anakod` alanında yarı mamul koduyla durur. Çok seviyeli ağaç için özyinelemeli sorgu gerekir.

## URUN_ROTALARI

Ürünlerin operasyon sırası (rota) tanımları

**Birincil anahtar:** `URt_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `URt_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `URt_RECno` bulunur |
| `URt_RotaUrunKodu` | nvarchar |  | Ürün kodu |
| `URt_OpKod` | nvarchar |  | Operasyon kodu |
| `URt_SabitHazirlikSuresi` | int |  | Sabit hazırlık süresi |
| `URt_DegiskenOperasyonSuresi` | int |  | Birim başına değişken süre |
| `URt_IsmerkeziveyaGrupKod` | nvarchar |  | İş merkezinin veya iş merkezi grubunun kodu |
| `URt_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `URt_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `URt_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `URt_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `URt_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `URt_RotaUrunKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = URt_RotaUrunKodu |
| `URt_OpKod` | [`URETIM_OPERASYONLARI`](#uretim_operasyonlari) | Op_Kodu = URt_OpKod |

## URETIM_GECIKME_NEDENLERI

Üretimde duruş ve gecikme nedenlerinin tanımları

**Birincil anahtar:** `GckNdn_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GckNdn_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `GckNdn_RECno` bulunur |
| `GckNdn_kod` | nvarchar |  | Neden kodu |
| `GckNdn_aciklama` | nvarchar |  | Nedenin açıklaması |

## URETIM_OPERASYON_GECIKMELERI

Operasyon kayıtlarındaki duruş ve gecikmeler

**Birincil anahtar:** `opg_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `opg_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `opg_RECno` bulunur |
| `opg_OpTamam_uid` | uniqueidentifier |  | Ait olduğu operasyon hareketinin anahtarı |
| `opg_GecikmeKodu` | nvarchar |  | Gecikme nedeninin kodu |
| `opg_GecikmeSuresi` | - |  | Gecikme süresi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `opg_OpTamam_uid` | [`URETIM_OPERASYON_HAREKETLERI`](#uretim_operasyon_hareketleri) | OpT_Guid = opg_OpTamam_uid |
| `opg_GecikmeKodu` | [`URETIM_GECIKME_NEDENLERI`](#uretim_gecikme_nedenleri) | GckNdn_kod = opg_GecikmeKodu |

## STOK_SARF_RECETELERI

Stok sarf reçeteleri

**Birincil anahtar:** `sr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sr_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `sr_anakod` | nvarchar |  | Reçetenin ait olduğu ana stok |
| `sr_tarih` | datetime |  | Reçete tarihi |
| `sr_aciklama` | nvarchar |  | Reçetenin açıklaması |
| `sr_recetecinsi` | tinyint |  | Reçetenin cinsi * |
| `sr_anabirim` | tinyint |  | Ana stokun birim numarası |
| `sr_anamiktar` | float |  | Reçetenin yazıldığı ana miktar |
| `sr_parti_miktari` | float |  | Parti miktarı |
| `sr_satirno` | int |  | Satır numarası |
| `sr_tuketim_kod` | nvarchar |  | Tüketilen stok |
| `sr_tuketim_miktar` | float |  | Tüketilen miktar |
| `sr_tuketim_birim` | tinyint |  | Tüketilen stokun birim numarası |
| `sr_depono` | int |  | Tüketimin yapılacağı depo |
| `sr_fireyuzde` | float |  | Fire yüzdesi |
| `sr_satir_acik` | nvarchar |  | Satır açıklaması |
| `sr_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sr_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sr_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sr_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sr_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sr_anakod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sr_anakod |
| `sr_tuketim_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sr_tuketim_kod |
| `sr_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = sr_depono |
