# E-Belge Modülü

[← Ana sayfa](../README.md) · 2 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`E_FATURA_DETAYLARI`](#e_fatura_detaylari) | Faturanın e-fatura ve e-arşiv bilgileri | 5 |
| [`E_IRSALIYE_DETAYLARI`](#e_irsaliye_detaylari) | Sevk irsaliyelerinin e-irsaliye bilgileri: araç, şoför ve taşıyıcı | 7 |

## E_FATURA_DETAYLARI

Faturanın e-fatura ve e-arşiv bilgileri

**Birincil anahtar:** `efd_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `efd_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `efd_RECno` bulunur |
| `efd_uuid` | nvarchar |  | Faturanın tekil kimliği (ETTN) |
| `efd_gib_seri` | nvarchar |  | e-fatura numarasının seri bölümü |
| `efd_gib_sira` | int |  | e-fatura numarasının sıra bölümü |
| `efd_pozisyon` | tinyint |  | 0 gönderilen, 1 gelen fatura |

## E_IRSALIYE_DETAYLARI

Sevk irsaliyelerinin e-irsaliye bilgileri: araç, şoför ve taşıyıcı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `eir_sofor_adi` | nvarchar |  | Şoförün adı |
| `eir_sofor_soyadi` | nvarchar |  | Şoförün soyadı |
| `eir_sofor_tckn` | nvarchar |  | Şoförün T.C. kimlik numarası; kişisel veridir |
| `eir_tasiyici_arac_plaka` | nvarchar |  | Araç plakası |
| `eir_tasiyici_dorse_plaka1` | nvarchar |  | Birinci dorse plakası |
| `eir_tasiyici_dorse_plaka2` | nvarchar |  | İkinci dorse plakası |
| `eir_tasiyici_firma_kodu` | nvarchar |  | Taşıyıcı firmanın cari kodu |
