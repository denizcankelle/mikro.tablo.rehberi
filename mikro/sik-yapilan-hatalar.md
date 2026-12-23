# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## 1. Cari bakiyesine kasa ve banka hareketlerini katmak

`CARI_HESAP_HAREKETLERI` yalnızca carileri değil; kasa, banka, hizmet ve masraf hesaplarını da tutar. `cha_kod` alanının neyin kodu olduğunu `cha_cari_cins` söyler. Cari bakiyesi alırken `cha_cari_cins = 0` koşulunu yazın. Kapalı (peşin) hareketler için `cha_tpoz = 0` koşulunu da ekleyin.

## 2. Peşin faturada müşteriyi `cha_kod` alanında aramak

Kapalı faturada `cha_kod` kasa ya da bankanın kodudur. Müşteri `cha_ciro_cari_kodu` alanındadır.

```sql
SELECT CASE WHEN cha_tpoz = 1 THEN cha_ciro_cari_kodu ELSE cha_kod END AS MUSTERI,
       cha_belge_no, cha_meblag
FROM dbo.CARI_HESAP_HAREKETLERI
WHERE cha_evrak_tip = 63 AND cha_iptal = 0;
```

## 3. Vadeyi gün ya da tarih sanmak

`cha_vade` tamsayıdır ve üç farklı biçimde gelir: 0, eksi gün sayısı veya `YYYYMMDD`. `DATEADD(day, cha_vade, cha_tarihi)` yazan sorgu 20260215 değerini gün sayar ve taşma hatası verir.

```sql
SELECT CASE WHEN cha_vade >= 19000101 THEN CONVERT(date, CAST(cha_vade AS varchar(8)), 112)
            WHEN cha_vade < 0 THEN CAST(DATEADD(day, -cha_vade, cha_tarihi) AS date)
            ELSE CAST(cha_tarihi AS date) END AS VADE_TARIHI
FROM dbo.CARI_HESAP_HAREKETLERI;
```

## 4. Depo miktarında iki depo alanını birden saymak

Giriş ve çıkış satırlarında `sth_giris_depo_no` ve `sth_cikis_depo_no` alanlarının ikisi de dolu olabilir. Hangisinin geçerli olduğunu `sth_tip` belirler: girişte giriş deposu, çıkışta çıkış deposu, transferde ikisi. Transfer tek satırdır; atlanırsa depo bakiyeleri yanlış çıkar. Doğru örnek [stok durumu raporundadır](raporlar/03-stok-durumu.sql).

## 5. Değer farkı satırlarını miktara katmak

`sth_cins = 9` olan satırlar yalnızca tutarı düzeltir, mal hareketi değildir. Miktar toplarken dışarıda bırakın.

## 6. `sth_tutar` alanını net tutar sanmak

`sth_tutar` ve `sip_tutar` iskonto düşülmeden önceki tutardır ve KDV içermez. Net tutar için altı iskontoyu düşün, varsa masrafları ekleyin:

```sql
SELECT sth_tutar - (sth_iskonto1 + sth_iskonto2 + sth_iskonto3 + sth_iskonto4 + sth_iskonto5 + sth_iskonto6)
       + (sth_masraf1 + sth_masraf2 + sth_masraf3 + sth_masraf4) AS NET
FROM dbo.STOK_HAREKETLERI;
```

Tutar hareketin dövizindedir. TL için `sth_har_doviz_kuru` ile çarpın.

## 7. İadeyi yalnızca `sth_normal_iade` ile ayırmak

İade işareti hem müşteriden gelen hem satıcıya giden mal için 1'dir. Müşteri iadesinde mal girer (`sth_tip = 0`), satıcıya iadede mal çıkar (`sth_tip = 1`). `sth_tip = 1` olan her satırı satış saymak satıcı iadelerini satışa ekler.

## 8. `sip_tip` kodlarını ters kullanmak

0 müşteriden alınan, 1 satıcıya verilen siparişi gösterir. Açık siparişte yalnızca miktara bakmayın; `sip_kapat_fl = 1` olan satır eksik teslim edilmiş olsa da kapanmıştır.

## 9. KDV oranını doğrudan karttan okumak

`sto_perakende_vergi`, `sto_toptan_vergi`, `sth_vergi_pntr` ve `sip_vergi_pntr` oran değil, sıra numarasıdır. 3 değeri %3 anlamına gelmez. Oranı `fn_VergiYuzde` ile bulun ya da programdaki vergi tanımlarına bakın.

## 10. İptal kayıtlarını unutmak

İptal edilen kayıt silinmez, `_iptal` alanı 1 olur. Her tabloda kendi önekiyle süzün: `sth_iptal = 0`, `cha_iptal = 0`, `sip_iptal = 0`.

## 11. Bağlantısı olmayan satırı `NULL` ile aramak

v16 ve sonrasında boş bağlantı `NULL` değil, sıfırlardan oluşan `Guid` değeridir. Faturalanmamış irsaliyeyi bulmak için:

```sql
SELECT sth_evrakno_seri, sth_evrakno_sira, sth_stok_kod, sth_miktar
FROM dbo.STOK_HAREKETLERI
WHERE sth_iptal = 0 AND sth_tip = 1 AND sth_evraktip = 1
  AND sth_fat_uid = '00000000-0000-0000-0000-000000000000';
```

## 12. Boş tarihi gerçek tarih sanmak

Mikro boş tarihi çoğunlukla `1899-12-30` olarak yazar. `sck_duzen_tarih`, `fis_tarih` ve benzeri alanlarda bu değeri boş sayın.

## 13. Muhasebede borç ve alacak alanı aramak

`MUHASEBE_FISLERI` tablosunda tek tutar vardır: `fis_meblag0`. Artı değer borç, eksi değer alacaktır. Yıl sonu bakiyesinde kapanış fişini (`fis_tur = 4`) dışarıda bırakmazsanız bütün bakiyeler sıfır görünür.

## 14. Tablolara doğrudan yazmak

Mikro bir evrakı kaydederken stok, cari, sipariş ve özet tablolarını birlikte günceller. Yalnızca birine `INSERT` ya da `UPDATE` yapmak bakiyeleri bozar. Kayıt eklemek için Mikro'nun kendi API'sini kullanın; bu rehberdeki sorgular yalnızca okuma içindir.

## 15. Kur farkı kayıtlarını bakiyeye iki kez katmak

`CARI_HESAP_HAREKETLERI` satırları bazı dövizler için geçersiz sayılabilir. `cha_meblag_ana_doviz_icin_gecersiz_fl = 1` olan satır ana döviz bakiyesine, `cha_meblag_orj_doviz_icin_gecersiz_fl = 1` olan satır hareket dövizi bakiyesine katılmaz. Dövizli cari kullanıyorsanız bakiyeyi `fn_CariHesapAnaDovizBakiye` ile karşılaştırın.

## 16. Barkodu ya da fiyatı birim gözetmeden birleştirmek

Aynı stokun adet, koli ve palet barkodu olabilir; fiyat da birime göre değişebilir. `bar_birimpntr` ile `sfiyat_birim_pntr` alanlarını eşleştirmezseniz satırlar çoğalır.

```sql
SELECT b.bar_kodu, s.sto_kod, s.sto_isim, f.sfiyat_fiyati
FROM dbo.BARKOD_TANIMLARI b
JOIN dbo.STOKLAR s ON s.sto_kod = b.bar_stokkodu
LEFT JOIN dbo.STOK_SATIS_FIYAT_LISTELERI f
       ON f.sfiyat_stokkod = b.bar_stokkodu AND f.sfiyat_birim_pntr = b.bar_birimpntr
      AND f.sfiyat_listesirano = 1 AND f.sfiyat_deposirano = 0 AND f.sfiyat_odemeplan = 0
WHERE b.bar_iptal = 0;
```
