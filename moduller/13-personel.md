# Personel ve Bordro Modülü

[← Ana sayfa](../README.md) · 9 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PERSONELLER`](#personeller) | Bordro personeli kartları | 49 |
| [`DEPARTMANLAR`](#departmanlar) | Departman tanımları | 2 |
| [`PERSONEL_IZINLERI`](#personel_izinleri) | Personelin kullandığı izinler | 16 |
| [`PERSONEL_IZIN_TALEPLERI`](#personel_izin_talepleri) | Personelin izin talepleri | 18 |
| [`PERSONEL_TAHAKKUKLARI`](#personel_tahakkuklari) | Aylık bordro sonuçları | 7 |
| [`PERSONEL_TAHAKKUK_OZETLERI`](#personel_tahakkuk_ozetleri) | Personelin yıllık bordro özeti ve devreden izin hakları | 10 |
| [`PERSONEL_BOLGELERI`](#personel_bolgeleri) | Personelin çalıştığı bölgeler | 8 |
| [`PERSONEL_BOLUM_TANIMLARI`](#personel_bolum_tanimlari) | Personel bölümleri | 8 |
| [`PERSONEL_MUHASEBE_GRUPLARI`](#personel_muhasebe_gruplari) | Personelin muhasebe grupları | 21 |

## PERSONELLER

Bordro personeli kartları

**Birincil anahtar:** `per_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `per_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `per_RECno` bulunur |
| `per_kod` | nvarchar |  | Personel kodu |
| `per_adi` | nvarchar |  | Adı |
| `per_soyadi` | nvarchar |  | Soyadı |
| `per_giris_tar` | datetime |  | İşe giriş tarihi |
| `per_cikis_tar` | datetime |  | İşten çıkış tarihi |
| `per_cikis_neden` | nvarchar |  | İşten çıkış nedeni |
| `per_ucret` | float |  | Ücret |
| `per_ucr_tip` | tinyint |  | Ücretin türü (saatlik, günlük, aylık) |
| `per_kim_gorev` | nvarchar |  | Görevi |
| `per_dept_kod` | nvarchar |  | Departman kodu |
| `per_sube_no` | int |  | Şube numarası |
| `per_firma_no` | int |  | Firma numarası |
| `per_unvan_kodu` | nvarchar |  | Ünvan kodu |
| `per_nuf_dogum_tarih` | datetime |  | Doğum tarihi |
| `Per_TcKimlikNo` | nvarchar |  | T.C. kimlik numarası; kişisel veridir |
| `per_tel_no1` | nvarchar |  | Telefon numarası |
| `per_tel_no2` | nvarchar |  | Cep telefonu |
| `Per_PersMailAddress` | nvarchar |  | E-posta adresi |
| `per_ucr_hesapno` | nvarchar |  | Ücretin yattığı hesap numarası |
| `per_sicil_no` | nvarchar |  | Sicil numarası |
| `per_tip` | tinyint |  | Personelin türü |
| `per_kim_gorev_kod` | tinyint |  | Görev kodu |
| `per_is_grup_kodu` | nvarchar |  | İş grubu kodu |
| `Per_Muh_Grup_Kodu` | nvarchar |  | Muhasebe grubu kodu |
| `per_calisma_kodu` | nvarchar |  | Çalışma şekli tanımının kodu |
| `per_okul_kodu` | nvarchar |  | Mezun olduğu okulun kodu |
| `per_proje_kodu` | nvarchar |  | Proje kodu |
| `per_Kidem_Tarih` | datetime |  | Kıdeme esas tarih |
| `per_adr_cadde` | nvarchar |  | Cadde |
| `per_adr_sokak` | nvarchar |  | Sokak |
| `per_adr_mahalle` | nvarchar |  | Mahalle |
| `per_adr_semt` | nvarchar |  | Semt |
| `per_adr_ilce` | nvarchar |  | İlçe |
| `per_KEP_adresi` | nvarchar |  | Kayıtlı elektronik posta (KEP) adresi |
| `per_tel_cepno` | nvarchar |  | Cep telefonu |
| `per_nuf_cinsiyet` | tinyint |  | Cinsiyet |
| `per_nuf_medeni_hal` | tinyint |  | Medeni hal |
| `per_nuf_dogum_yer` | nvarchar |  | Doğum yeri |
| `per_nuf_il` | nvarchar |  | Nüfusa kayıtlı olduğu il |
| `per_nuf_ilce` | nvarchar |  | Nüfusa kayıtlı olduğu ilçe |
| `per_Ehl_Sinif` | nvarchar |  | Sürücü belgesinin sınıfı |
| `per_Ehl_Bel_No` | nvarchar |  | Sürücü belgesinin numarası |
| `per_Ehl_Kart_No` | nvarchar |  | Sürücü kartının numarası |
| `per_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `per_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `per_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `per_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `per_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `per_dept_kod` | [`DEPARTMANLAR`](#departmanlar) | pdp_kodu = per_dept_kod |

> Ücret, kimlik ve iletişim alanları kişisel veridir. Sorgulama yetkisini sınırlayın.

## DEPARTMANLAR

Departman tanımları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pdp_kodu` | nvarchar |  | Departman kodu |
| `pdp_adi` | nvarchar |  | Departman adı |

## PERSONEL_IZINLERI

Personelin kullandığı izinler

**Birincil anahtar:** `pz_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pz_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `pz_RECno` bulunur |
| `pz_pers_kod` | nvarchar |  | Personel kodu |
| `pz_izin_yil` | smallint |  | İznin ait olduğu yıl |
| `pz_izin_tipi` | tinyint |  | İzin türü |
| `pz_gun_sayisi` | float |  | Gün sayısı |
| `pz_baslangictarih` | datetime |  | Başlangıç tarihi |
| `pz_bitistarihi` | datetime |  | Bitiş tarihi |
| `pz_BaslamaSaati` | float |  | Başlama saati |
| `pz_saat` | float |  | Saatlik izinde süre |
| `pz_yol_izni` | float |  | Yol izni |
| `pz_izin_aciklama` | nvarchar |  | Açıklama |
| `pz_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `pz_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `pz_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `pz_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `pz_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pz_pers_kod` | [`PERSONELLER`](#personeller) | per_kod = pz_pers_kod |

## PERSONEL_IZIN_TALEPLERI

Personelin izin talepleri

**Birincil anahtar:** `pit_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pit_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `pit_RECno` bulunur |
| `pit_pers_kod` | nvarchar |  | Personel kodu |
| `pit_talep_tarihi` | datetime |  | Talep tarihi |
| `pit_izin_tipi` | tinyint |  | İzin türü |
| `pit_gun_sayisi` | float |  | Gün sayısı |
| `pit_baslangictarih` | datetime |  | Başlangıç tarihi |
| `pit_BaslamaSaati` | float |  | Başlama saati |
| `pit_yol_izni` | float |  | Yol izni |
| `pit_izin_durum` | tinyint |  | Talebin durumu |
| `pit_onaylayan_kullanici` | int |  | Onaylayan kullanıcı |
| `pit_amac` | nvarchar |  | Açıklama |
| `pit_aciklama1` | nvarchar |  | Açıklama |
| `pit_aciklama2` | nvarchar |  | İkinci açıklama |
| `pit_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `pit_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `pit_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `pit_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `pit_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pit_pers_kod` | [`PERSONELLER`](#personeller) | per_kod = pit_pers_kod |

## PERSONEL_TAHAKKUKLARI

Aylık bordro sonuçları

**Birincil anahtar:** `pt_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pt_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `pt_RECno` bulunur |
| `pt_pkod` | nvarchar |  | Personel kodu |
| `pt_maliyil` | int |  | Mali yıl |
| `pt_tah_ay` | - |  | Ay |
| `pt_net` | float |  | Net ücret |
| `pt_brutucret` | float |  | Brüt ücret |
| `pt_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pt_pkod` | [`PERSONELLER`](#personeller) | per_kod = pt_pkod |

## PERSONEL_TAHAKKUK_OZETLERI

Personelin yıllık bordro özeti ve devreden izin hakları

**Birincil anahtar:** `pro_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pro_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `pro_RECno` bulunur |
| `pro_kodozet` | nvarchar |  | Personel kodu |
| `pro_ozetyili` | int |  | Yıl |
| `pro_gecyil_devir_izin` | float |  | Önceki yıldan devreden izin (gün) |
| `pro_gecyil_devir_saatlikizin` | float |  | Önceki yıldan devreden saatlik izin |
| `pro_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `pro_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `pro_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `pro_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `pro_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pro_kodozet` | [`PERSONELLER`](#personeller) | per_kod = pro_kodozet |

> `pro_` öneki burada özet anlamındadır; `PROJELER` ve `PROFORMA_SIPARISLER` tablolarıyla ilgisi yoktur.

## PERSONEL_BOLGELERI

Personelin çalıştığı bölgeler

**Birincil anahtar:** `pbl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pbl_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `pbl_bolge_kodu` | nvarchar |  | Bölge kodu |
| `pbl_bolge_adi` | nvarchar |  | Bölge adı |
| `pbl_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `pbl_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `pbl_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `pbl_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `pbl_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## PERSONEL_BOLUM_TANIMLARI

Personel bölümleri

**Birincil anahtar:** `bl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bl_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `bl_kod` | nvarchar |  | Bölüm kodu |
| `bl_adi` | nvarchar |  | Bölüm adı |
| `bl_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `bl_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `bl_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `bl_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `bl_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## PERSONEL_MUHASEBE_GRUPLARI

Personelin muhasebe grupları

**Birincil anahtar:** `pmg_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pmg_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `pmg_kodu` | nvarchar |  | Personel muhasebe grubu kodu |
| `pmg_adi` | nvarchar |  | Personel muhasebe grubunun adı |
| `pmg_alcnetkod` | nvarchar |  | Ödenecek net ücretin alacak hesabı |
| `pmg_alcgvkodu` | nvarchar |  | Gelir vergisinin alacak hesabı |
| `pmg_alcdvkodu` | nvarchar |  | Damga vergisinin alacak hesabı |
| `pmg_alcsskpaykod` | nvarchar |  | İşçi SGK payının alacak hesabı |
| `pmg_alcsskisvhkod` | nvarchar |  | İşveren SGK payının alacak hesabı * |
| `pmg_alcissigperpkod` | nvarchar |  | İşçi işsizlik sigortası payının alacak hesabı |
| `pmg_alcissigisvpkod` | nvarchar |  | İşveren işsizlik sigortası payının alacak hesabı |
| `pmg_brcnorkaz1kod … pmg_brcnorkaz6kod` | nvarchar |  | Normal kazançların borç hesapları |
| `pmg_brcekkaz1kod … pmg_brcekkaz11kod` | nvarchar |  | Ek kazançların borç hesapları |
| `pmg_brcsosyrd1kod … pmg_brcsosyrd32kod` | nvarchar |  | Sosyal yardımların borç hesapları |
| `pmg_brcsskisvgdkod` | nvarchar |  | İşveren SGK gider hesabı |
| `pmg_brcissigisvgkod` | nvarchar |  | İşveren işsizlik sigortası gider hesabı |
| `pmg_ozelalacakkod1 … pmg_ozelalacakkod24` | nvarchar |  | Özel kesintilerin alacak hesapları * |
| `pmg_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `pmg_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `pmg_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `pmg_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `pmg_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

> Tabloda 316 alan vardır; bordro fişinin hesaplarını taşıyan başlıca alanlar yazıldı. Aynı adın `cns` ile biteni hesabın cinsini, `grupno` ile biteni grup numarasını tutar *.
