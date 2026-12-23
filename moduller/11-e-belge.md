# E-Belge Modülü

[← Ana sayfa](../README.md) · 2 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`E_FATURA_DETAYLARI`](#e_fatura_detaylari) | Faturanın e-fatura ve e-arşiv bilgileri | 5 |
| [`EBELGE_EVRAK_HAREKETLERI`](#ebelge_evrak_hareketleri) | e-belgelere yazılan ek bilgiler: iade faturasının dayanağı, internet satışı, gönderi ve konaklama bilgileri | 31 |

## E_FATURA_DETAYLARI

Faturanın e-fatura ve e-arşiv bilgileri

**Birincil anahtar:** `efd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `efd_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `efd_RECno` bulunur |
| `efd_uuid` | - |  | Faturanın tekil kimliği (ETTN) |
| `efd_gib_seri` | nvarchar |  | e-fatura numarasının seri bölümü |
| `efd_gib_sira` | int |  | e-fatura numarasının sıra bölümü |
| `efd_pozisyon` | tinyint |  | e-faturanın yönünü veya aşamasını gösteren kod * |

## EBELGE_EVRAK_HAREKETLERI

e-belgelere yazılan ek bilgiler: iade faturasının dayanağı, internet satışı, gönderi ve konaklama bilgileri

**Birincil anahtar:** `ebh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ebh_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `ebh_RECno` bulunur |
| `ebh_related_uid` | uniqueidentifier |  | Ait olduğu evrakın anahtarı |
| `ebh_hareket_tipi` | tinyint |  | Ait olduğu hareketin türü |
| `ebh_iade_fat_no1` | nvarchar |  | İade edilen birinci faturanın numarası |
| `ebh_iade_fat_tarihi1` | datetime |  | İade edilen birinci faturanın tarihi |
| `ebh_Internet_satis_fl` | bit |  | İnternetten satışsa 1 |
| `ebh_satisin_webadresi` | nvarchar |  | Satışın yapıldığı internet adresi |
| `ebh_odeme_sekli` | - |  | Ödeme şekli |
| `ebh_odeme_aracisi` | nvarchar |  | Ödeme aracısı |
| `ebh_odeme_aciklama` | nvarchar |  | Ödeme açıklaması |
| `ebh_gonderi_tasiyan` | nvarchar |  | Gönderiyi taşıyan firma |
| `ebh_gonderi_tarihi` | datetime |  | Gönderi tarihi |
| `ebh_gonderi_no` | nvarchar |  | Gönderi numarası |
| `ebh_mukellefiyetdosyano` | nvarchar |  | Vergi mükellefiyeti dosya numarası |
| `ebh_mukellefiyetdonembasi` | datetime |  | Mükellefiyet döneminin başı |
| `ebh_mukellefiyetdonemsonu` | datetime |  | Mükellefiyet döneminin sonu |
| `ebh_konaklamafaturasi_fl` | bit |  | Konaklama vergisi içeren faturaysa 1 |
| `ebh_enerjifaturatipi` | tinyint |  | Enerji faturasının türü (elektrikli araç şarjı gibi) |
| `ebh_sarjunite_serino` | nvarchar |  | Şarj ünitesinin seri numarası |
| `ebh_sarj_baslama` | datetime |  | Şarjın başladığı zaman |
| `ebh_sarj_bitis` | datetime |  | Şarjın bittiği zaman |
| `ebh_arac_plakano` | nvarchar |  | Araç plakası |
| `ebh_esurapor_id` | nvarchar |  | Enerji satış raporunun kimliği |
| `ebh_esuRapor_tarihi` | datetime |  | Enerji satış raporunun tarihi |
| `ebh_ImeI_no` | nvarchar |  | Telefon satışında IMEI numarası |
| `ebh_ekli_dosya` | - |  | Belgeye eklenen dosya |
| `ebh_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `Ebh_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `ebh_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `ebh_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `ebh_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ebh_related_uid` | [`CARI_HESAP_HAREKETLERI`](02-cari-hareketler.md#cari_hesap_hareketleri) | cha_Guid = ebh_related_uid |

> Kesilen iade faturasının hangi faturaya dayandığı bu tabloda aranır.
