# Personel ve Bordro Modülü

[← Ana sayfa](../README.md) · 5 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PERSONELLER`](#personeller) | Bordro personeli kartları | 25 |
| [`DEPARTMANLAR`](#departmanlar) | Departman tanımları | 2 |
| [`PERSONEL_IZINLERI`](#personel_izinleri) | Personelin kullandığı izinler | 11 |
| [`PERSONEL_IZIN_TALEPLERI`](#personel_izin_talepleri) | Personelin izin talepleri | 16 |
| [`PERSONEL_TAHAKKUKLARI`](#personel_tahakkuklari) | Aylık bordro sonuçları | 7 |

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
| `per_cikis_neden` | - |  | İşten çıkış nedeni |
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
