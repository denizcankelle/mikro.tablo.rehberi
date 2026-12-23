# Cari Hareketler ve Ödeme Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`CARI_HESAP_HAREKETLERI`](#cari_hesap_hareketleri) | Cari, kasa, banka, hizmet ve masraf hesaplarının bütün hareketleri: fatura başlıkları, tahsilat, tediye, dekont, çek ve senet işlemleri | 150 |
| [`CARI_HESAP_HAREKETLERI_OZET`](#cari_hesap_hareketleri_ozet) | Cari hareketlerin döneme göre özetlenmiş toplamları | 11 |
| [`CARI_HESAP_HAREKETLERI_EK`](#cari_hesap_hareketleri_ek) | Cari hareketlerinin ek bilgileri; ana kayda anahtarla bağlanır | 3 |
| [`CARI_HAREKET_BORC_ALACAK_ESLEME`](#cari_hareket_borc_alacak_esleme) | Borç hareketleriyle onları kapatan alacak hareketlerinin eşleştirilmesi | 13 |
| [`ODEME_EMIRLERI`](#odeme_emirleri) | Çek, senet, havale, ödeme emri ve kredi kartı kayıtları | 64 |
| [`ODEME_PLANLARI`](#odeme_planlari) | Ödeme planı tanımları (vade ve taksit düzeni) | 2 |
| [`CARI_HAREKET_ODEME_VADELERI`](#cari_hareket_odeme_vadeleri) | Bir evrakın ödeme planına göre taksitlere bölünmüş vadeleri | 5 |

## CARI_HESAP_HAREKETLERI

Cari, kasa, banka, hizmet ve masraf hesaplarının bütün hareketleri: fatura başlıkları, tahsilat, tediye, dekont, çek ve senet işlemleri

**Birincil anahtar:** `cha_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cha_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `cha_RECno` bulunur |
| `cha_firmano` | int |  | Firma numarası |
| `cha_subeno` | int |  | Şube numarası |
| `cha_evrak_tip` | tinyint |  | Evrakın türü: 0 alış faturası, 1 tahsilat makbuzu, 63 satış faturası, 64 tediye makbuzu gibi |
| `cha_evrakno_seri` | nvarchar |  | Evrak serisi |
| `cha_evrakno_sira` | int |  | Evrak sıra numarası |
| `cha_satir_no` | int |  | Evraktaki satır numarası; 0'dan başlar |
| `cha_tarihi` | datetime |  | Hareket tarihi |
| `cha_tip` | tinyint |  | 0 borç, 1 alacak |
| `cha_cinsi` | tinyint |  | Hareketin cinsi: 0 nakit, 1 müşteri çeki, 5 dekont, 6 toptan fatura gibi |
| `cha_normal_Iade` | tinyint |  | 0 normal, 1 iade |
| `cha_tpoz` | tinyint |  | 0 açık (carinin hesabına işlenen), 1 kapalı (peşin, karşı hesaba işlenen) |
| `cha_ticaret_turu` | tinyint |  | Yurt içi, ihraç kayıtlı veya yurt dışı ticaret ayrımı |
| `cha_belge_no` | nvarchar |  | Kağıt belge ya da e-belge numarası |
| `cha_belge_tarih` | datetime |  | Belge tarihi |
| `cha_aciklama` | nvarchar |  | Açıklama |
| `cha_satici_kodu` | nvarchar |  | Satıcı (temsilci) kodu |
| `cha_EXIMkodu` | nvarchar |  | İthalat veya ihracat dosya kodu |
| `cha_projekodu` | nvarchar |  | Proje kodu |
| `cha_yat_tes_kodu` | nvarchar |  | Yatırım teşvik belgesi kodu |
| `cha_cari_cins` | tinyint |  | cha_kod alanının neyin kodu olduğu: 0 cari, 2 banka, 3 hizmet, 4 kasa, 5 gider gibi |
| `cha_kod` | nvarchar |  | Hareketin işlendiği hesabın kodu; türünü cha_cari_cins belirler |
| `cha_ciro_cari_kodu` | nvarchar |  | Kapalı faturada veya çek cirosunda asıl carinin kodu |
| `cha_d_cins` | tinyint |  | Hareketin döviz cinsi |
| `cha_d_kur` | float |  | Hareket dövizinin ana dövize çevrim kuru |
| `cha_altd_kur` | float |  | Alternatif döviz kuru |
| `cha_grupno` | tinyint |  | Carinin hangi döviz hesabına işlendiği |
| `cha_srmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `cha_kasa_hizmet` | tinyint |  | Karşı hesabın cinsi; kodları cha_cari_cins ile aynıdır |
| `cha_kasa_hizkod` | nvarchar |  | Karşı hesabın kodu (kasa, banka, hizmet, masraf) |
| `cha_karsidcinsi` | tinyint |  | Karşı hesabın döviz cinsi |
| `cha_karsid_kur` | float |  | Karşı hesabın döviz kuru |
| `cha_karsidgrupno` | tinyint |  | Karşı hesabın döviz grubu numarası |
| `cha_karsisrmrkkodu` | nvarchar |  | Karşı hesabın sorumluluk merkezi |
| `cha_miktari` | float |  | Hizmet faturasında miktar |
| `cha_meblag` | float |  | Hareketin toplam tutarı, hareket dövizi cinsinden |
| `cha_aratoplam` | float |  | İskonto ve vergi öncesi ara toplam |
| `cha_vade` | int |  | Vade: YYYYMMDD biçiminde tarih ya da eksi işaretli gün sayısı |
| `cha_Vade_Farki_Yuz` | float |  | Vade farkı yüzdesi |
| `cha_ft_iskonto1` | float |  | 1. fatura iskontosunun tutarı |
| `cha_ft_iskonto2` | float |  | 2. fatura iskontosunun tutarı |
| `cha_ft_iskonto3` | float |  | 3. fatura iskontosunun tutarı |
| `cha_ft_iskonto4` | float |  | 4. fatura iskontosunun tutarı |
| `cha_ft_iskonto5` | float |  | 5. fatura iskontosunun tutarı |
| `cha_ft_iskonto6` | float |  | 6. fatura iskontosunun tutarı |
| `cha_ft_masraf1` | float |  | 1. fatura masrafının tutarı |
| `cha_ft_masraf2` | float |  | 2. fatura masrafının tutarı |
| `cha_ft_masraf3` | float |  | 3. fatura masrafının tutarı |
| `cha_ft_masraf4` | float |  | 4. fatura masrafının tutarı |
| `cha_yuvarlama` | float |  | Yuvarlama tutarı |
| `cha_stopaj` | float |  | Stopaj tutarı |
| `cha_savsandesfonu` | float |  | Savunma sanayii destekleme fonu tutarı |
| `cha_avansmak_damgapul` | float |  | Avans makbuzu damga pulu tutarı |
| `cha_vergipntr` | tinyint |  | Hizmet hareketinde verginin sıra numarası |
| `cha_vergi1` | float |  | 1. vergi sırasına düşen KDV tutarı |
| `cha_vergi2` | float |  | 2. vergi sırasına düşen KDV tutarı |
| `cha_vergi3` | float |  | 3. vergi sırasına düşen KDV tutarı |
| `cha_vergi4` | float |  | 4. vergi sırasına düşen KDV tutarı |
| `cha_vergi5` | float |  | 5. vergi sırasına düşen KDV tutarı |
| `cha_vergi6` | float |  | 6. vergi sırasına düşen KDV tutarı |
| `cha_vergi7` | float |  | 7. vergi sırasına düşen KDV tutarı |
| `cha_vergi8` | float |  | 8. vergi sırasına düşen KDV tutarı |
| `cha_vergi9` | float |  | 9. vergi sırasına düşen KDV tutarı |
| `cha_vergi10` | float |  | 10. vergi sırasına düşen KDV tutarı |
| `cha_vergisiz_fl` | bit |  | KDV uygulanmıyorsa 1 |
| `cha_otvtutari` | float |  | ÖTV tutarı |
| `cha_oivtutari` | float |  | Özel iletişim vergisi tutarı |
| `cha_fis_tarih` | datetime |  | Aktarıldığı muhasebe fişinin tarihi |
| `cha_fis_sirano` | int |  | Aktarıldığı muhasebe fişinin sıra numarası; 0 ise aktarılmamıştır |
| `cha_trefno` | nvarchar |  | Çek, senet, havale veya kart işleminin referans numarası |
| `cha_sntck_poz` | tinyint |  | İşlem sonrasında çek veya senedin pozisyonu |
| `cha_reftarihi` | datetime |  | Referans tarihi |
| `cha_istisnakodu` | tinyint |  | KDV istisna kodu |
| `cha_pos_hareketi` | tinyint |  | Hareketin satış noktasından gelip gelmediği |
| `cha_e_islem_turu` | tinyint |  | e-belge işlem türü |
| `cha_fatura_belge_turu` | tinyint |  | Fatura belgesinin türü |
| `cha_tevkifat_toplam` | float |  | Toplam tevkifat tutarı |
| `cha_ebelge_cinsi` | tinyint |  | e-belgenin cinsi |
| `cha_uuid` | nvarchar |  | e-belgenin tekil kimliği (ETTN) |
| `cha_sip_uid` | uniqueidentifier |  | Bağlı siparişin anahtarı (v16 ve sonrası) |
| `cha_sip_recid_recno` | int |  | Bağlı siparişin numarası (yalnızca v15) |
| `cha_RECno` | int |  | Kaydın satır numarası (yalnızca v15) |
| `cha_RECid_DBCno` | smallint |  | Kaydın açıldığı veritabanının numarası (yalnızca v15) |
| `cha_RECid_RECno` | int |  | Kaydın açıldığı veritabanındaki satır numarası (yalnızca v15) |
| `cha_sip_recid_dbcno` | smallint |  | Bağlı siparişin veritabanı numarası (yalnızca v15) |
| `cha_special1` | nvarchar |  | Birinci özel alan; entegrasyonlar işaret koymak için kullanır |
| `cha_special2` | nvarchar |  | İkinci özel alan |
| `cha_special3` | nvarchar |  | Üçüncü özel alan |
| `cha_adres_no` | int |  | Carinin adres sıra numarası |
| `cha_isk_mas1` | tinyint |  | 1. iskonto veya masrafın hesaplama biçimi |
| `cha_isk_mas2` | tinyint |  | 2. iskonto veya masrafın hesaplama biçimi |
| `cha_isk_mas3` | tinyint |  | 3. iskonto veya masrafın hesaplama biçimi |
| `cha_isk_mas4` | tinyint |  | 4. iskonto veya masrafın hesaplama biçimi |
| `cha_isk_mas5` | tinyint |  | 5. iskonto veya masrafın hesaplama biçimi |
| `cha_isk_mas6` | tinyint |  | 6. iskonto veya masrafın hesaplama biçimi |
| `cha_isk_mas7` | tinyint |  | 7. iskonto veya masrafın hesaplama biçimi |
| `cha_isk_mas8` | tinyint |  | 8. iskonto veya masrafın hesaplama biçimi |
| `cha_isk_mas9` | tinyint |  | 9. iskonto veya masrafın hesaplama biçimi |
| `cha_isk_mas10` | tinyint |  | 10. iskonto veya masrafın hesaplama biçimi |
| `cha_sat_iskmas1` | bit |  | 1. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `cha_sat_iskmas2` | bit |  | 2. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `cha_sat_iskmas3` | bit |  | 3. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `cha_sat_iskmas4` | bit |  | 4. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `cha_sat_iskmas5` | bit |  | 5. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `cha_sat_iskmas6` | bit |  | 6. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `cha_sat_iskmas7` | bit |  | 7. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `cha_sat_iskmas8` | bit |  | 8. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `cha_sat_iskmas9` | bit |  | 9. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `cha_sat_iskmas10` | bit |  | 10. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `cha_StFonPntr` | tinyint |  | Stopaj ve fon oranının sıra numarası |
| `cha_otvvergisiz_fl` | bit |  | ÖTV uygulanmıyorsa 1 |
| `cha_oiv_pntr` | tinyint |  | Özel iletişim vergisinin sıra numarası |
| `cha_oiv_vergi` | float |  | Özel iletişim vergisinin KDV'si |
| `cha_oivergisiz_fl` | bit |  | Özel iletişim vergisi uygulanmıyorsa 1 |
| `cha_ilave_edilecek_kdv1` | float |  | 1. vergi sırasında ilave edilecek KDV |
| `cha_ilave_edilecek_kdv2` | float |  | 2. vergi sırasında ilave edilecek KDV |
| `cha_ilave_edilecek_kdv3` | float |  | 3. vergi sırasında ilave edilecek KDV |
| `cha_ilave_edilecek_kdv4` | float |  | 4. vergi sırasında ilave edilecek KDV |
| `cha_ilave_edilecek_kdv5` | float |  | 5. vergi sırasında ilave edilecek KDV |
| `cha_ilave_edilecek_kdv6` | float |  | 6. vergi sırasında ilave edilecek KDV |
| `cha_ilave_edilecek_kdv7` | float |  | 7. vergi sırasında ilave edilecek KDV |
| `cha_ilave_edilecek_kdv8` | float |  | 8. vergi sırasında ilave edilecek KDV |
| `cha_ilave_edilecek_kdv9` | float |  | 9. vergi sırasında ilave edilecek KDV |
| `cha_ilave_edilecek_kdv10` | float |  | 10. vergi sırasında ilave edilecek KDV |
| `cha_vergifon_toplam` | float |  | Vergi ve fonların toplamı |
| `cha_meblag_ana_doviz_icin_gecersiz_fl` | tinyint |  | Tutar ana döviz bakiyesine katılmıyorsa 1 (kur farkı kayıtları gibi) |
| `cha_meblag_alt_doviz_icin_gecersiz_fl` | tinyint |  | Tutar alternatif döviz bakiyesine katılmıyorsa 1 |
| `cha_meblag_orj_doviz_icin_gecersiz_fl` | tinyint |  | Tutar hareket dövizi bakiyesine katılmıyorsa 1 |
| `cha_kirahar_uid` | uniqueidentifier |  | Bağlı kiralama hareketinin anahtarı (v16 ve sonrası) |
| `cha_kirahar_recid_dbcno` | smallint |  | Bağlı kiralama hareketinin veritabanı numarası (yalnızca v15) |
| `cha_kirahar_recid_recno` | int |  | Bağlı kiralama hareketinin numarası (yalnızca v15) |
| `cha_vardiya_tarihi` | datetime |  | Hareketin ait olduğu vardiyanın tarihi |
| `cha_vardiya_no` | tinyint |  | Vardiya numarası |
| `cha_vardiya_evrak_ti` | tinyint |  | Vardiya evrakının türü |
| `cha_diger_belge_adi` | nvarchar |  | Belge türü "diğer" ise belgenin adı |
| `cha_ebelge_turu` | tinyint |  | e-belgenin türü |
| `cha_ebelgeno_seri` | nvarchar |  | e-belge numarasının seri bölümü |
| `cha_ebelgeno_sira` | int |  | e-belge numarasının sıra bölümü |
| `cha_bsba_e_belge_mi` | tinyint |  | BA ve BS bildiriminde e-belge sayılıp sayılmadığı |
| `cha_ilk_belge_tarihi` | datetime |  | İlk belgenin tarihi |
| `cha_ilk_belge_doviz_kuru` | float |  | İlk belgenin döviz kuru |
| `cha_eticaret_kanal_kodu` | nvarchar |  | Satışın geldiği e-ticaret kanalı |
| `cha_HareketGrupKodu1` | nvarchar |  | 1. hareket grup kodu |
| `cha_HareketGrupKodu2` | nvarchar |  | 2. hareket grup kodu |
| `cha_HareketGrupKodu3` | nvarchar |  | 3. hareket grup kodu |
| `cha_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `cha_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `cha_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `cha_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `cha_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cha_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = cha_kod ve cha_cari_cins = 0 |
| `cha_kod` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | ban_kod = cha_kod ve cha_cari_cins = 2 |
| `cha_kod` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | hiz_kod = cha_kod ve cha_cari_cins = 3 |
| `cha_kod` | [`KASALAR`](07-kasa-ve-banka.md#kasalar) | kas_kod = cha_kod ve cha_cari_cins = 4 |
| `cha_kasa_hizkod` | [`KASALAR`](07-kasa-ve-banka.md#kasalar) | kas_kod = cha_kasa_hizkod ve cha_kasa_hizmet = 4 |
| `cha_kasa_hizkod` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | ban_kod = cha_kasa_hizkod ve cha_kasa_hizmet = 2 |
| `cha_satici_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = cha_satici_kodu |
| `cha_trefno` | [`ODEME_EMIRLERI`](#odeme_emirleri) | sck_refno = cha_trefno |
| `cha_srmrkkodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = cha_srmrkkodu |
| `cha_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = cha_projekodu |
| `cha_ciro_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = cha_ciro_cari_kodu |

> Kapalı (peşin) faturada `cha_kod` kasa ya da banka kodudur, müşteri `cha_ciro_cari_kodu` alanındadır. Cari bakiyesi alırken `cha_cari_cins = 0` koşulu unutulmamalıdır.

> Stoklu faturada mal satırları `STOK_HAREKETLERI` tablosundadır; başlık ile satır `sth_fat_uid = cha_Guid` ile bağlanır.

> Bakiye toplarken `cha_meblag_ana_doviz_icin_gecersiz_fl = 1` olan satırların ana döviz tutarını, `cha_meblag_orj_doviz_icin_gecersiz_fl = 1` olanların hareket dövizi tutarını dışarıda bırakın.

## CARI_HESAP_HAREKETLERI_OZET

Cari hareketlerin döneme göre özetlenmiş toplamları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cho_Cinsi` | tinyint |  | Hesabın cinsi; kodları cha_cari_cins ile aynıdır |
| `cho_CariKodu` | nvarchar |  | Hesap kodu |
| `cho_MaliYil` | int |  | Mali yıl |
| `cho_Donem` | smallint |  | Dönem (ay) |
| `cho_GrupNo` | tinyint |  | Döviz grubu numarası |
| `cho_HareketCins` | tinyint |  | Hareketin cinsi |
| `cho_Ana_Borc` | float |  | Ana döviz borç toplamı |
| `cho_Ana_Alacak` | float |  | Ana döviz alacak toplamı |
| `cho_Alt_Borc` | float |  | Alternatif döviz borç toplamı |
| `cho_Orj_Borc` | float |  | Hesap dövizi borç toplamı |
| `cho_Orj_Alacak` | float |  | Hesap dövizi alacak toplamı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cho_CariKodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = cho_CariKodu ve cho_Cinsi = 0 |

## CARI_HESAP_HAREKETLERI_EK

Cari hareketlerinin ek bilgileri; ana kayda anahtarla bağlanır

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `chaek_related_uid` | uniqueidentifier |  | Ait olduğu cari hareketin anahtarı |
| `chaek_related_DBCno` | smallint |  | Ait olduğu cari hareketin veritabanı numarası (yalnızca v15) |
| `chaek_related_RECno` | int |  | Ait olduğu cari hareketin numarası (yalnızca v15) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `chaek_related_uid` | [`CARI_HESAP_HAREKETLERI`](#cari_hesap_hareketleri) | cha_Guid = chaek_related_uid |

## CARI_HAREKET_BORC_ALACAK_ESLEME

Borç hareketleriyle onları kapatan alacak hareketlerinin eşleştirilmesi

**Birincil anahtar:** `chk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `chk_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `chk_RECno` bulunur |
| `chk_Borc_uid` | uniqueidentifier |  | Eşleştirilen borç hareketinin anahtarı |
| `chk_Alc_uid` | uniqueidentifier |  | Eşleştirilen alacak hareketinin anahtarı |
| `chk_Tutar` | float |  | Eşleştirilen tutar |
| `chk_OrjBorcTutar` | float |  | Borç hareketinin dövizi cinsinden tutar |
| `chk_OrjAlacakTutar` | float |  | Alacak hareketinin dövizi cinsinden tutar |
| `chk_BorcVade` | - |  | Borç hareketinin vadesi |
| `chk_Alacakvade` | - |  | Alacak hareketinin vadesi |
| `chk_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `chk_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `chk_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `chk_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `chk_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `chk_Borc_uid` | [`CARI_HESAP_HAREKETLERI`](#cari_hesap_hareketleri) | cha_Guid = chk_Borc_uid |
| `chk_Alc_uid` | [`CARI_HESAP_HAREKETLERI`](#cari_hesap_hareketleri) | cha_Guid = chk_Alc_uid |

## ODEME_EMIRLERI

Çek, senet, havale, ödeme emri ve kredi kartı kayıtları

**Birincil anahtar:** `sck_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sck_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sck_RECno` bulunur |
| `sck_firmano` | int |  | Firma numarası |
| `sck_subeno` | int |  | Şube numarası |
| `sck_tip` | tinyint |  | Kıymetin türü: 0 müşteri çeki, 1 müşteri senedi, 2 firma çeki, 3 firma senedi, 6 müşteri kredi kartı gibi |
| `sck_refno` | nvarchar |  | Programın verdiği referans numarası; tipiyle birlikte kaydı tanımlar |
| `sck_bankano` | nvarchar |  | Banka kodu |
| `sck_borclu` | nvarchar |  | Borçlunun adı |
| `sck_vdaire_no` | nvarchar |  | Borçlunun vergi dairesi ve numarası |
| `sck_vade` | datetime |  | Vade tarihi |
| `sck_tutar` | float |  | Tutar |
| `sck_doviz` | tinyint |  | Döviz cinsi |
| `sck_odenen` | float |  | Ödenen kısım |
| `sck_degerleme_islendi` | tinyint |  | Değerlemesinin yapılıp yapılmadığı |
| `sck_banka_adres1` | nvarchar |  | Banka adı |
| `sck_sube_adres2` | nvarchar |  | Banka şubesi |
| `sck_borclu_tel` | nvarchar |  | Borçlunun telefonu |
| `sck_hesapno_sehir` | nvarchar |  | Hesap numarası veya şehir |
| `sck_no` | nvarchar |  | Çek veya senedin üzerindeki numara |
| `sck_duzen_tarih` | datetime |  | Düzenlenme tarihi |
| `sck_sahip_cari_cins` | tinyint |  | Kıymeti veren hesabın cinsi |
| `sck_sahip_cari_kodu` | nvarchar |  | Kıymeti veren carinin kodu |
| `sck_sahip_cari_grupno` | tinyint |  | Kıymeti veren carinin döviz grubu |
| `sck_nerede_cari_cins` | tinyint |  | Kıymetin şu an bulunduğu hesabın cinsi |
| `sck_nerede_cari_kodu` | nvarchar |  | Kıymetin şu an bulunduğu hesabın kodu (kasa, banka veya ciro edilen cari) |
| `sck_nerede_cari_grupno` | tinyint |  | Bulunduğu hesabın döviz grubu |
| `sck_ilk_hareket_tarihi` | datetime |  | İlk hareketinin tarihi |
| `sck_ilk_evrak_seri` | nvarchar |  | İlk evrakının serisi |
| `sck_ilk_evrak_sira_no` | int |  | İlk evrakının sıra numarası |
| `sck_ilk_evrak_satir_no` | int |  | İlk evrakındaki satır numarası |
| `sck_son_hareket_tarihi` | datetime |  | Son hareketinin tarihi |
| `sck_doviz_kur` | float |  | Döviz kuru |
| `sck_sonpoz` | tinyint |  | Son pozisyon: 0 portföyde, 1 ciro edildi, 2 tahsilde, 3 teminatta, 10 ödendi gibi |
| `sck_imza` | tinyint |  | Çekin kendi çeki mi müşterisinin çeki mi olduğu * |
| `sck_srmmrk` | nvarchar |  | Sorumluluk merkezi kodu |
| `sck_kesideyeri` | nvarchar |  | Keşide yeri |
| `Sck_TCMB_Banka_kodu` | nvarchar |  | Bankanın Merkez Bankası kodu |
| `Sck_TCMB_Sube_kodu` | nvarchar |  | Şubenin Merkez Bankası kodu |
| `Sck_TCMB_il_kodu` | nvarchar |  | Şubenin il kodu |
| `sck_projekodu` | nvarchar |  | Proje kodu |
| `sck_masraf1` | float |  | Birinci masraf tutarı |
| `sck_masraf2` | float |  | İkinci masraf tutarı |
| `sck_odul_katkisi_tutari` | float |  | Kart işleminde ödül katkısı tutarı |
| `sck_servis_komisyon_tutari` | float |  | Kart işleminde komisyon tutarı |
| `sck_kredi_karti_tipi` | tinyint |  | Kredi kartının türü |
| `sck_taksit_sayisi` | smallint |  | Toplam taksit sayısı |
| `sck_kacinci_taksit` | smallint |  | Kaçıncı taksit olduğu |
| `sck_uye_isyeri_no` | nvarchar |  | Üye iş yeri numarası |
| `sck_kredi_karti_no` | nvarchar |  | Kart numarası; raporlara alınmamalıdır |
| `sck_provizyon_kodu` | nvarchar |  | Provizyon kodu |
| `sck_RECno` | int |  | Kaydın satır numarası (yalnızca v15) |
| `sck_special1` | nvarchar |  | Birinci özel alan; entegrasyonlar işaret koymak için kullanır |
| `sck_special2` | nvarchar |  | İkinci özel alan |
| `sck_special3` | nvarchar |  | Üçüncü özel alan |
| `sck_masraf1_isleme` | tinyint |  | Birinci masrafın işlenip işlenmediği |
| `sck_masraf2_isleme` | tinyint |  | İkinci masrafın işlenip işlenmediği |
| `sck_erken_odeme_faiz_tutari` | float |  | Kart işleminde erken ödeme faizi tutarı |
| `sck_odul_katkisi_tutari_islendi_fl` | bit |  | Ödül katkısı işlendiyse 1 |
| `sck_servis_komisyon_tutari_islendi_fl` | bit |  | Komisyon işlendiyse 1 |
| `sck_erken_odeme_faiz_tutari_islendi_fl` | bit |  | Erken ödeme faizi işlendiyse 1 |
| `sck_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sck_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sck_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sck_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sck_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sck_sahip_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sck_sahip_cari_kodu ve sck_sahip_cari_cins = 0 |
| `sck_nerede_cari_kodu` | [`BANKALAR`](07-kasa-ve-banka.md#bankalar) | ban_kod = sck_nerede_cari_kodu ve sck_nerede_cari_cins = 2 |
| `sck_nerede_cari_kodu` | [`KASALAR`](07-kasa-ve-banka.md#kasalar) | kas_kod = sck_nerede_cari_kodu ve sck_nerede_cari_cins = 4 |

> Çek veya senedin giriş, ciro ve tahsil hareketleri `CARI_HESAP_HAREKETLERI` tablosunda aynı referans numarasıyla (`cha_trefno`) izlenir.

## ODEME_PLANLARI

Ödeme planı tanımları (vade ve taksit düzeni)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `odp_no` | int |  | Plan numarası; cari, sipariş ve hareketlerdeki ödeme planı alanları bunu gösterir |
| `odp_adi` | nvarchar |  | Plan adı |

## CARI_HAREKET_ODEME_VADELERI

Bir evrakın ödeme planına göre taksitlere bölünmüş vadeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cop_evrak_tip` | tinyint |  | Evrakın türü; cha_evrak_tip ile aynıdır |
| `cop_evrakno_seri` | nvarchar |  | Evrak serisi |
| `cop_evrakno_sira` | int |  | Evrak sıra numarası |
| `cop_vade` | - |  | Taksitin vadesi |
| `cop_tutar` | float |  | Taksit tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cop_evrakno_sira` | [`CARI_HESAP_HAREKETLERI`](#cari_hesap_hareketleri) | cha_evrak_tip = cop_evrak_tip, cha_evrakno_seri = cop_evrakno_seri, cha_evrakno_sira = cop_evrakno_sira |
