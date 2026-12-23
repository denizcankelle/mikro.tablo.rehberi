# Sürümler ve Veritabanları

[← Ana sayfa](../README.md)

## Ana veritabanı ve firma veritabanı

Mikro iki tür veritabanı kullanır:

| Veritabanı | Örnek ad | İçinde ne var |
|---|---|---|
| Ana veritabanı | `MikroDB_V16` | [`KULLANICILAR`](../moduller/14-genel-tanimlar.md#kullanicilar), [`VERI_TABANLARI`](../moduller/14-genel-tanimlar.md#veri_tabanlari), [`DOVIZ_KURLARI`](../moduller/14-genel-tanimlar.md#doviz_kurlari), [`KUR_ISIMLERI`](../moduller/14-genel-tanimlar.md#kur_isimleri) gibi ortak tablolar |
| Firma veritabanı | `MikroDB_V16_FIRMA` | [`CARI_HESAPLAR`](../moduller/01-cari-hesaplar.md#cari_hesaplar), [`STOKLAR`](../moduller/03-stok-kartlari.md#stoklar), [`STOK_HAREKETLERI`](../moduller/04-stok-hareketleri-ve-depo.md#stok_hareketleri) gibi firmaya ait bütün kayıtlar |

Adın sonundaki bölüm, programda firma veritabanına verilen koddur. Önek sürüme göre değişir: v15'te `MikroDB_V15`, v16'da `MikroDB_V16`, daha yeni kurulumlarda `MikroDesktop` görülür. Jump ve Fly aynı tablo adlarını kullanır.

Logo'dan farklı olarak firma ve dönem numarası tablo adına yazılmaz. Tablo adları her firmada aynıdır; firmayı bağlandığınız veritabanı belirler. Aynı veritabanında birden çok firma ve şube tutuluyorsa `cha_firmano`, `cha_subeno` gibi alanlar ayırır.

```sql
USE MikroDB_V16_FIRMA;

SELECT TOP 10 h.sth_tarih, h.sth_stok_kod, h.sth_miktar, k.User_name
FROM dbo.STOK_HAREKETLERI h
LEFT JOIN MikroDB_V16.dbo.KULLANICILAR k ON k.User_no = h.sth_create_user
ORDER BY h.sth_tarih DESC;
```

## v15 ile v16 ve sonrası arasındaki anahtar farkı

v15'te her satırın tamsayı bir numarası vardır. v16 ile birlikte bunun yerini `Guid` aldı. Eski sorgular bu yüzden yeni sürümde çalışmaz.

| Konu | v15 | v16 ve sonrası |
|---|---|---|
| Satırın anahtarı | `sth_RECno` | `sth_Guid` |
| Başka satıra bağlantı | `..._recid_dbcno` ve `..._recid_recno` çifti | `..._uid` |
| Stok satırından faturaya | `sth_fat_recid_dbcno`, `sth_fat_recid_recno` | `sth_fat_uid` = `cha_Guid` |
| Stok satırından siparişe | `sth_sip_recid_dbcno`, `sth_sip_recid_recno` | `sth_sip_uid` = `sip_Guid` |
| Cari hareketten siparişe | `cha_sip_recid_dbcno`, `cha_sip_recid_recno` | `cha_sip_uid` = `sip_Guid` |
| Boş bağlantı | 0 | `00000000-0000-0000-0000-000000000000` |

v15'te bağlantı iki alanla kurulur: `RECid_DBCno` kaydın açıldığı veritabanının numarası, `RECid_RECno` oradaki satır numarasıdır.

```sql
-- v15
SELECT h.sth_stok_kod, c.cha_belge_no
FROM dbo.STOK_HAREKETLERI h
JOIN dbo.CARI_HESAP_HAREKETLERI c
  ON c.cha_RECid_DBCno = h.sth_fat_recid_dbcno AND c.cha_RECid_RECno = h.sth_fat_recid_recno;

-- v16 ve sonrası
SELECT h.sth_stok_kod, c.cha_belge_no
FROM dbo.STOK_HAREKETLERI h
JOIN dbo.CARI_HESAP_HAREKETLERI c ON c.cha_Guid = h.sth_fat_uid;
```

Hangi sürümde olduğunuzu anlamak için:

```sql
SELECT COL_LENGTH('dbo.STOKLAR', 'sto_Guid') AS GUID_VAR, COL_LENGTH('dbo.STOKLAR', 'sto_RECno') AS RECNO_VAR;
```

Dolu gelen sütun kullandığınız anahtarı gösterir.

## Her tabloda bulunan sistem alanları

Aşağıdaki alanlar tablonun kendi önekiyle hemen her tabloda bulunur (`sto_iptal`, `cha_iptal` gibi). Rehberdeki alan listelerinde en sık kullanılanlar yer alır.

| Alan | Anlamı |
|---|---|
| `_Guid` | Kaydın anahtarı (v16 ve sonrası) |
| `_RECno` | Satır numarası (v15) |
| `_DBCno` | Kaydın açıldığı veritabanının numarası |
| `_iptal` | Kayıt iptal edildiyse 1 |
| `_fileid` | Tablonun numarası (`STOKLAR` 13, `STOK_HAREKETLERI` 16, `CARI_HESAP_HAREKETLERI` 51 gibi) |
| `_hidden`, `_kilitli`, `_degisti` | Gizli, kilitli ve değişti işaretleri |
| `_checksum` | Denetim toplamı |
| `_create_user`, `_create_date` | Kaydı açan kullanıcı ve zaman |
| `_lastup_user`, `_lastup_date` | Son değiştiren kullanıcı ve zaman |
| `_special1`, `_special2`, `_special3` | Dört karakterlik özel alanlar; entegrasyonlar işaret koymak için kullanır |

## Kullanıcı tanımlı alanlar

Programda eklenen özel alanlar ana tabloya değil, sonu `_USER` ile biten eş tabloya yazılır: `CARI_HESAPLAR_USER`, `STOKLAR_USER`, `STOK_HAREKETLERI_USER`. Bu tabloda `Record_uid`, ana kaydın `Guid` değeridir. Sipariş, teklif, çek ve senet, barkod, fiyat listesi, cari adres ve temsilci tablolarının da `_USER` eşi vardır (`SIPARISLER_USER`, `ODEME_EMIRLERI_USER` gibi).

```sql
SELECT s.sto_kod, u.*
FROM dbo.STOKLAR s
LEFT JOIN dbo.STOKLAR_USER u ON u.Record_uid = s.sto_Guid;
```
