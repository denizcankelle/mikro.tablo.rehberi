# Stok Hareketleri ve Depo Modülü

[← Ana sayfa](../README.md) · 10 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`STOK_HAREKETLERI`](#stok_hareketleri) | Bütün stok giriş, çıkış ve transfer satırları: irsaliye, fatura, üretim, sayım ve depo fişleri | 121 |
| [`STOK_HAREKETLERI_EK`](#stok_hareketleri_ek) | Stok hareketinin ek bilgileri; ana kayda anahtarla bağlanır | 18 |
| [`STOK_HAREKETLERI_OZET`](#stok_hareketleri_ozet) | Stok hareketlerinin döneme göre özetlenmiş toplamları | 13 |
| [`DEPOLAR`](#depolar) | Depo tanımları | 45 |
| [`DEPO_GRUPLARI`](#depo_gruplari) | Depo grubu tanımları | 7 |
| [`STOK_DEPO_DETAYLARI`](#stok_depo_detaylari) | Stokun depoya özel ayarları (en az, en çok stok, raf yeri) | 28 |
| [`DEPOLAR_ARASI_SIPARISLER`](#depolar_arasi_siparisler) | Depoların birbirinden istediği mallar | 34 |
| [`SAYIM_SONUCLARI`](#sayim_sonuclari) | Depo sayım fişlerinin satırları | 26 |
| [`STOK_HAREKETTEN_ELDEKI_MIKTAR_VIEW`](#stok_hareketten_eldeki_miktar_view) | Eldeki miktarı stok hareketlerinden hesaplayan hazır görünüm (tablo değildir) | 8 |
| [`BEDEN_HAREKETLERI`](#beden_hareketleri) | Beden ve renk kırılımlı stok hareketleri | 15 |

## STOK_HAREKETLERI

Bütün stok giriş, çıkış ve transfer satırları: irsaliye, fatura, üretim, sayım ve depo fişleri

**Birincil anahtar:** `sth_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sth_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sth_RECno` bulunur |
| `sth_firmano` | int |  | Firma numarası |
| `sth_subeno` | int |  | Şube numarası |
| `sth_tarih` | datetime |  | Hareket tarihi |
| `sth_tip` | tinyint |  | 0 giriş, 1 çıkış, 2 depo transferi |
| `sth_cins` | tinyint |  | Hareketin cinsi: 0 toptan, 1 perakende, 2 dış ticaret, 7 üretim, 10 sayım gibi |
| `sth_normal_iade` | tinyint |  | 0 normal, 1 iade |
| `sth_evraktip` | tinyint |  | Evrakın türü: 1 çıkış irsaliyesi, 3 giriş faturası, 4 çıkış faturası, 13 giriş irsaliyesi gibi |
| `sth_evrakno_seri` | nvarchar |  | Evrak serisi |
| `sth_evrakno_sira` | int |  | Evrak sıra numarası |
| `sth_satirno` | int |  | Evraktaki satır numarası; 0'dan başlar |
| `sth_belge_no` | nvarchar |  | İrsaliye veya fatura numarası |
| `sth_belge_tarih` | datetime |  | Belge tarihi |
| `sth_stok_kod` | nvarchar |  | Stok kodu |
| `sth_isk_mas1` | tinyint |  | 1. iskonto veya masrafın hesaplama biçimi |
| `sth_isk_mas2` | tinyint |  | 2. iskonto veya masrafın hesaplama biçimi |
| `sth_isk_mas3` | tinyint |  | 3. iskonto veya masrafın hesaplama biçimi |
| `sth_isk_mas4` | tinyint |  | 4. iskonto veya masrafın hesaplama biçimi |
| `sth_isk_mas5` | tinyint |  | 5. iskonto veya masrafın hesaplama biçimi |
| `sth_isk_mas6` | tinyint |  | 6. iskonto veya masrafın hesaplama biçimi |
| `sth_isk_mas7` | tinyint |  | 7. iskonto veya masrafın hesaplama biçimi |
| `sth_isk_mas8` | tinyint |  | 8. iskonto veya masrafın hesaplama biçimi |
| `sth_isk_mas9` | tinyint |  | 9. iskonto veya masrafın hesaplama biçimi |
| `sth_isk_mas10` | tinyint |  | 10. iskonto veya masrafın hesaplama biçimi |
| `sth_sat_iskmas1` | bit |  | Birinci iskontonun satırda mı evrak altında mı verildiği * |
| `sth_pos_satis` | tinyint |  | Satış noktasından gelen hareketin türü |
| `sth_promosyon_fl` | bit |  | Promosyon satırıysa 1 |
| `sth_cari_cinsi` | tinyint |  | sth_cari_kodu alanının hangi hesaba ait olduğu; 0 cari |
| `sth_cari_kodu` | nvarchar |  | Cari kodu |
| `sth_cari_grup_no` | tinyint |  | Carinin döviz grubu |
| `sth_isemri_gider_kodu` | nvarchar |  | İş emri veya gider kodu |
| `sth_plasiyer_kodu` | nvarchar |  | Satış temsilcisinin kodu |
| `sth_har_doviz_cinsi` | tinyint |  | Hareketin döviz cinsi |
| `sth_har_doviz_kuru` | float |  | Hareket dövizinin kuru |
| `sth_alt_doviz_kuru` | float |  | Alternatif döviz kuru |
| `sth_stok_doviz_cinsi` | tinyint |  | Stokun döviz cinsi |
| `sth_stok_doviz_kuru` | float |  | Stok dövizinin kuru |
| `sth_miktar` | float |  | Birinci birim cinsinden miktar |
| `sth_miktar2` | float |  | İkinci miktar |
| `sth_birim_pntr` | tinyint |  | Evrakın girildiği birimin sırası (1-4) |
| `sth_tutar` | float |  | İskontolar düşülmeden önceki satır tutarı, hareket dövizi cinsinden |
| `sth_iskonto1` | float |  | 1. iskonto tutarı |
| `sth_iskonto2` | float |  | 2. iskonto tutarı |
| `sth_iskonto3` | float |  | 3. iskonto tutarı |
| `sth_iskonto4` | float |  | 4. iskonto tutarı |
| `sth_iskonto5` | float |  | 5. iskonto tutarı |
| `sth_iskonto6` | float |  | 6. iskonto tutarı |
| `sth_masraf1` | float |  | 1. masraf tutarı |
| `sth_masraf2` | float |  | 2. masraf tutarı |
| `sth_masraf3` | float |  | 3. masraf tutarı |
| `sth_masraf4` | float |  | 4. masraf tutarı |
| `sth_vergi_pntr` | tinyint |  | Uygulanan verginin sıra numarası |
| `sth_vergi` | float |  | KDV tutarı |
| `sth_masraf_vergi_pntr` | tinyint |  | Masrafa uygulanan verginin sıra numarası |
| `sth_masraf_vergi` | float |  | Masrafın KDV tutarı |
| `sth_netagirlik` | float |  | Net ağırlık |
| `sth_brutagirlik` | float |  | Brüt ağırlık |
| `sth_odeme_op` | int |  | Ödeme planı numarası veya vade bilgisi |
| `sth_aciklama` | nvarchar |  | Satır açıklaması |
| `sth_sip_uid` | uniqueidentifier |  | Karşıladığı siparişin anahtarı (v16 ve sonrası) |
| `sth_fat_uid` | uniqueidentifier |  | Bağlı olduğu faturanın (cari hareketin) anahtarı (v16 ve sonrası) |
| `sth_kons_uid` | uniqueidentifier |  | Bağlı konsinye hareketinin anahtarı (v16 ve sonrası) |
| `sth_sip_recid_recno` | int |  | Karşıladığı siparişin numarası (yalnızca v15) |
| `sth_fat_recid_recno` | int |  | Bağlı olduğu faturanın numarası (yalnızca v15) |
| `sth_giris_depo_no` | int |  | Malın girdiği depo |
| `sth_cikis_depo_no` | int |  | Malın çıktığı depo |
| `sth_malkbl_sevk_tarihi` | datetime |  | Mal kabul veya sevk tarihi |
| `sth_cari_srm_merkezi` | nvarchar |  | Cari tarafının sorumluluk merkezi |
| `sth_stok_srm_merkezi` | nvarchar |  | Stok tarafının sorumluluk merkezi |
| `sth_fis_tarihi` | datetime |  | Aktarıldığı muhasebe fişinin tarihi |
| `sth_fis_sirano` | int |  | Aktarıldığı muhasebe fişinin sıra numarası |
| `sth_vergisiz_fl` | bit |  | KDV uygulanmıyorsa 1 |
| `sth_maliyet_ana` | float |  | Ana döviz cinsinden maliyet |
| `sth_maliyet_alternatif` | float |  | Alternatif döviz cinsinden maliyet |
| `sth_maliyet_orjinal` | float |  | Stokun kendi dövizi cinsinden maliyet |
| `sth_adres_no` | int |  | Sevk adresinin sıra numarası |
| `sth_parti_kodu` | nvarchar |  | Parti kodu |
| `sth_lot_no` | int |  | Lot numarası |
| `sth_proje_kodu` | nvarchar |  | Proje kodu |
| `sth_exim_kodu` | nvarchar |  | İthalat veya ihracat dosya kodu |
| `sth_otv_pntr` | tinyint |  | ÖTV sıra numarası |
| `sth_otv_vergi` | float |  | ÖTV üzerinden hesaplanan KDV |
| `sth_otvtutari` | float |  | ÖTV tutarı |
| `sth_oivtutari` | float |  | Özel iletişim vergisi tutarı |
| `sth_disticaret_turu` | tinyint |  | Yurt içi, ihraç kayıtlı veya yurt dışı ticaret ayrımı |
| `sth_fiyat_liste_no` | int |  | Fiyatın alındığı listenin sıra numarası |
| `sth_Tevkifat_turu` | tinyint |  | KDV tevkifatı türü |
| `sth_nakliyedeposu` | int |  | Yoldaki malın izlendiği depo |
| `sth_nakliyedurumu` | tinyint |  | Nakliye durumu |
| `sth_taxfree_fl` | bit |  | Vergi iadeli (tax free) satışsa 1 |
| `sth_ilave_edilecek_kdv` | float |  | İlave edilecek KDV tutarı |
| `sth_RECno` | int |  | Kaydın satır numarası (yalnızca v15) |
| `sth_RECid_DBCno` | smallint |  | Kaydın açıldığı veritabanının numarası (yalnızca v15) |
| `sth_RECid_RECno` | int |  | Kaydın açıldığı veritabanındaki satır numarası (yalnızca v15) |
| `sth_sip_recid_dbcno` | smallint |  | Karşıladığı siparişin veritabanı numarası (yalnızca v15) |
| `sth_fat_recid_dbcno` | smallint |  | Bağlı olduğu faturanın veritabanı numarası (yalnızca v15) |
| `sth_special1` | nvarchar |  | Birinci özel alan; entegrasyonlar işaret koymak için kullanır |
| `sth_special2` | nvarchar |  | İkinci özel alan |
| `sth_special3` | nvarchar |  | Üçüncü özel alan |
| `sth_sat_iskmas2` | bit |  | 2. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `sth_sat_iskmas3` | bit |  | 3. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `sth_sat_iskmas4` | bit |  | 4. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `sth_sat_iskmas5` | bit |  | 5. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `sth_sat_iskmas6` | bit |  | 6. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `sth_sat_iskmas7` | bit |  | 7. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `sth_sat_iskmas8` | bit |  | 8. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `sth_sat_iskmas9` | bit |  | 9. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `sth_sat_iskmas10` | bit |  | 10. iskonto veya masrafın satırda mı evrak altında mı verildiği * |
| `sth_otvvergisiz_fl` | bit |  | ÖTV uygulanmıyorsa 1 |
| `sth_oiv_pntr` | tinyint |  | Özel iletişim vergisinin sıra numarası |
| `sth_oiv_vergi` | float |  | Özel iletişim vergisinin KDV'si |
| `sth_oivvergisiz_fl` | bit |  | Özel iletişim vergisi uygulanmıyorsa 1 |
| `sth_kons_recid_dbcno` | smallint |  | Bağlı konsinye hareketinin veritabanı numarası (yalnızca v15) |
| `sth_kons_recid_recno` | int |  | Bağlı konsinye hareketinin numarası (yalnızca v15) |
| `sth_yetkili_recid_dbcno` | smallint |  | Carinin yetkili kişisinin veritabanı numarası (yalnızca v15) |
| `sth_yetkili_recid_recno` | int |  | Carinin yetkili kişisinin numarası (yalnızca v15) |
| `sth_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sth_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sth_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sth_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sth_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sth_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sth_stok_kod |
| `sth_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sth_cari_kodu ve sth_cari_cinsi = 0 |
| `sth_fat_uid` | [`CARI_HESAP_HAREKETLERI`](02-cari-hareketler.md#cari_hesap_hareketleri) | cha_Guid = sth_fat_uid |
| `sth_sip_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | sip_Guid = sth_sip_uid |
| `sth_giris_depo_no` | [`DEPOLAR`](#depolar) | dep_no = sth_giris_depo_no |
| `sth_cikis_depo_no` | [`DEPOLAR`](#depolar) | dep_no = sth_cikis_depo_no |
| `sth_plasiyer_kodu` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = sth_plasiyer_kodu |
| `sth_isemri_gider_kodu` | [`ISEMIRLERI`](09-uretim.md#isemirleri) | is_Kod = sth_isemri_gider_kodu |
| `sth_parti_kodu` | [`PARTILOT`](03-stok-kartlari.md#partilot) | pl_partikodu = sth_parti_kodu ve pl_lotno = sth_lot_no |
| `sth_stok_srm_merkezi` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = sth_stok_srm_merkezi |
| `sth_proje_kodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = sth_proje_kodu |

> Depo transferi tek satırdır (`sth_tip = 2`). Depo bazında miktar alırken aynı satır giriş deposuna artı, çıkış deposuna eksi yazılmalıdır.

> Giriş ve çıkış satırlarında iki depo alanı da dolu olabilir; hangisinin geçerli olduğunu `sth_tip` belirler.

> Net tutar `sth_tutar` eksi altı iskonto artı masraflardır. Değer farkı satırları (`sth_cins = 9`) miktar hesabına katılmaz.

## STOK_HAREKETLERI_EK

Stok hareketinin ek bilgileri; ana kayda anahtarla bağlanır

**Birincil anahtar:** `sthek_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sthek_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sthek_RECno` bulunur |
| `sthek_related_uid` | uniqueidentifier |  | Ait olduğu stok hareketinin anahtarı |
| `sth_iade_evrak_seri` | nvarchar |  | İade edilen evrakın serisi |
| `sth_iade_evrak_sira` | int |  | İade edilen evrakın sıra numarası |
| `sth_fiyfark_esas_evrak_seri` | nvarchar |  | Fiyat farkı faturasının ait olduğu evrakın serisi |
| `sth_fiyfark_esas_evrak_sira` | int |  | Fiyat farkı faturasının ait olduğu evrakın sıra numarası |
| `sth_fiyfark_esas_satir_no` | int |  | Fiyat farkı faturasının ait olduğu evrak satırı |
| `sth_istisna` | nvarchar |  | KDV istisna kodu |
| `sth_otv_tevkifat_tutari` | float |  | ÖTV tevkifatı tutarı |
| `sth_mensey_ulke_kodu` | nvarchar |  | Menşe ülkenin kodu |
| `sth_vardiya_tarihi` | datetime |  | Vardiya tarihi |
| `sth_vardiya_no` | tinyint |  | Vardiya numarası |
| `sth_hks_kunye_no` | nvarchar |  | Hal kayıt sistemi künye numarası |
| `sthek_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sthek_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sthek_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sthek_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sthek_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sthek_related_uid` | [`STOK_HAREKETLERI`](#stok_hareketleri) | sth_Guid = sthek_related_uid |

## STOK_HAREKETLERI_OZET

Stok hareketlerinin döneme göre özetlenmiş toplamları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sho_StokKodu` | nvarchar |  | Stok kodu |
| `sho_MaliYil` | int |  | Mali yıl |
| `sho_Donem` | tinyint |  | Dönem (ay) |
| `sho_Depo` | int |  | Depo numarası |
| `sho_HareketCins` | tinyint |  | Hareketin cinsi |
| `sho_firmano` | int |  | Firma numarası |
| `sho_subeno` | int |  | Şube numarası |
| `sho_ProjeKodu` | nvarchar |  | Proje kodu |
| `sho_SrmMerkezi` | nvarchar |  | Sorumluluk merkezi kodu |
| `sho_GirisNormal` | float |  | Normal giriş miktarı |
| `sho_GirisIade` | float |  | İade giriş miktarı |
| `sho_CikisNormal` | float |  | Normal çıkış miktarı |
| `sho_CikisIade` | float |  | İade çıkış miktarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sho_StokKodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sho_StokKodu |
| `sho_Depo` | [`DEPOLAR`](#depolar) | dep_no = sho_Depo |

> Büyük veritabanlarında dönem toplamı almak için hareket tablosundan daha hızlıdır. Gün bazında bilgi vermez.

## DEPOLAR

Depo tanımları

**Birincil anahtar:** `dep_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `dep_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `dep_RECno` bulunur |
| `dep_no` | int |  | Depo numarası; hareketlerdeki depo alanları bunu gösterir |
| `dep_adi` | nvarchar |  | Depo adı |
| `dep_grup_kodu` | nvarchar |  | Depo grubu kodu |
| `dep_firmano` | int |  | Bağlı olduğu firma |
| `dep_subeno` | int |  | Bağlı olduğu şube |
| `dep_sor_mer_kodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `dep_proje_kodu` | nvarchar |  | Proje kodu |
| `dep_tipi` | tinyint |  | Deponun türü (satış, üretim, fason gibi) |
| `dep_hareket_tipi` | tinyint |  | Depoda yapılabilecek hareketlerin türü |
| `dep_muh_kodu` | nvarchar |  | Muhasebe artikel kodu |
| `dep_cadde` | nvarchar |  | Cadde |
| `dep_mahalle` | nvarchar |  | Mahalle |
| `dep_sokak` | nvarchar |  | Sokak |
| `dep_Semt` | nvarchar |  | Semt |
| `dep_posta_Kodu` | nvarchar |  | Posta kodu |
| `dep_Ilce` | nvarchar |  | İlçe |
| `dep_Il` | nvarchar |  | İl |
| `dep_Ulke` | nvarchar |  | Ülke |
| `dep_tel_no1` | nvarchar |  | Birinci telefon numarası |
| `dep_tel_no2` | nvarchar |  | İkinci telefon numarası |
| `dep_yetkili_email` | nvarchar |  | Yetkilinin e-posta adresi |
| `dep_KilitTarihi` | datetime |  | Bu tarihe kadar hareket girişi kapalıdır |
| `dep_envanter_harici_fl` | bit |  | Depo envanter dışındaysa 1 |
| `dep_alani` | float |  | Alanı (metrekare) |
| `dep_satis_alani` | float |  | Satış alanı (metrekare) |
| `dep_Adres_kodu` | nvarchar |  | Adres kodu |
| `dep_Apt_No` | nvarchar |  | Apartman numarası |
| `dep_Daire_No` | nvarchar |  | Daire numarası |
| `dep_tel_ulke_kodu` | nvarchar |  | Telefon ülke kodu |
| `dep_tel_bolge_kodu` | nvarchar |  | Telefon alan kodu |
| `dep_tel_faxno` | nvarchar |  | Faks numarası |
| `dep_tel_modem` | nvarchar |  | Modem telefonu |
| `dep_bolge_kodu` | nvarchar |  | Bölge kodu |
| `dep_gps_enlem` | float |  | Deponun enlemi |
| `dep_gps_boylam` | float |  | Deponun boylamı |
| `dep_detay_takibi` | tinyint |  | Depoda yer bazında ayrıntılı izleme yapılıp yapılmadığı * |
| `dep_kasa_sayisi` | int |  | Mağazadaki kasa sayısı |
| `dep_otopark_kapasite` | int |  | Otopark kapasitesi |
| `dep_barkod_yazici_yolu` | nvarchar |  | Barkod yazıcısının yolu |
| `dep_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `dep_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `dep_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `dep_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `dep_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `dep_grup_kodu` | [`DEPO_GRUPLARI`](#depo_gruplari) | dgr_kod = dep_grup_kodu |
| `dep_subeno` | [`SUBELER`](14-genel-tanimlar.md#subeler) | Sube_no = dep_subeno |
| `dep_sor_mer_kodu` | [`SORUMLULUK_MERKEZLERI`](08-muhasebe.md#sorumluluk_merkezleri) | som_kod = dep_sor_mer_kodu |

## DEPO_GRUPLARI

Depo grubu tanımları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `dgr_kod` | nvarchar |  | Depo grubu kodu |
| `dgr_ismi` | nvarchar |  | Depo grubu adı |
| `dgr_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `dgr_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `dgr_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `dgr_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `dgr_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_DEPO_DETAYLARI

Stokun depoya özel ayarları (en az, en çok stok, raf yeri)

**Birincil anahtar:** `sdp_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sdp_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sdp_RECno` bulunur |
| `sdp_depo_kod` | nvarchar |  | Stok kodu |
| `sdp_depo_no` | int |  | Depo numarası |
| `sdp_min_stok` | float |  | En az stok |
| `sdp_sip_stok` | float |  | Sipariş verilecek stok düzeyi |
| `sdp_max_stok` | float |  | En çok stok |
| `sdp_sipdursun` | tinyint |  | Siparişin durdurulma durumu |
| `sdp_satisdursun` | tinyint |  | Satışın durdurulma durumu |
| `sdp_malkabuldursun` | tinyint |  | Mal kabulün durdurulma durumu |
| `sdp_yerkodu` | nvarchar |  | Depodaki yer kodu |
| `sdp_sat_cari_kod` | nvarchar |  | Bu depo için malın alındığı satıcı |
| `sdp_sipsure` | smallint |  | Bu depo için tedarik süresi (gün) |
| `sdp_siparisGun1` | bit |  | Haftanın birinci günü sipariş verilebiliyorsa 1; alan her gün için yinelenir |
| `sdp_max_stok_belirleme_gun` | smallint |  | En çok stok hesaplanırken esas alınan gün sayısı |
| `sdp_kar_orani` | float |  | Depodaki kâr oranı |
| `sdp_ver_sipbirimpntr` | tinyint |  | Verilen siparişte kullanılacak birimin numarası |
| `sdp_al_sipbirimpntr` | tinyint |  | Alınan siparişte kullanılacak birimin numarası |
| `sdp_siparisGun2 … sdp_siparisGun7` | bit |  | Haftanın diğer günlerinde sipariş verilebiliyorsa 1 |
| `sdp_MalKabulGun1 … sdp_MalKabulGun7` | bit |  | Haftanın günlerinde mal kabul yapılıyorsa 1 |
| `sdp_IskontoYapilamaz` | bit |  | Bu depoda iskonto yapılamazsa 1 |
| `sdp_Pasif_fl` | bit |  | Stok bu depoda pasifse 1 |
| `sdp_eksiyedusebilir_fl` | bit |  | Bu depoda stok eksiye düşebilirse 1 |
| `sdp_UrunSorumlusuKodu` | nvarchar |  | Bu depodaki ürün sorumlusu |
| `sdp_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sdp_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sdp_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sdp_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sdp_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sdp_depo_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sdp_depo_kod |
| `sdp_depo_no` | [`DEPOLAR`](#depolar) | dep_no = sdp_depo_no |

## DEPOLAR_ARASI_SIPARISLER

Depoların birbirinden istediği mallar

**Birincil anahtar:** `ssip_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ssip_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `ssip_RECno` bulunur |
| `ssip_tarih` | datetime |  | Sipariş tarihi |
| `ssip_teslim_tarih` | datetime |  | İstenen teslim tarihi |
| `ssip_evrakno_seri` | nvarchar |  | Evrak serisi |
| `ssip_evrakno_sira` | int |  | Evrak sıra numarası |
| `ssip_satirno` | int |  | Satır numarası |
| `ssip_belgeno` | nvarchar |  | Belge numarası |
| `ssip_belge_tarih` | datetime |  | Belge tarihi |
| `ssip_stok_kod` | nvarchar |  | Stok kodu |
| `ssip_miktar` | float |  | İstenen miktar |
| `ssip_b_fiyat` | float |  | Birim fiyat |
| `ssip_tutar` | float |  | Tutar |
| `ssip_teslim_miktar` | float |  | Teslim edilen miktar |
| `ssip_aciklama` | nvarchar |  | Açıklama |
| `ssip_girdepo` | int |  | Malın gireceği (isteyen) depo |
| `ssip_cikdepo` | int |  | Malın çıkacağı (gönderen) depo |
| `ssip_kapat_fl` | bit |  | Kapatıldıysa 1 |
| `ssip_birim_pntr` | tinyint |  | Birim sırası |
| `ssip_fiyat_liste_no` | int |  | Fiyat listesinin sıra numarası |
| `ssip_firmano` | int |  | Firma numarası |
| `ssip_subeno` | int |  | Şube numarası |
| `ssip_paket_kod` | nvarchar |  | Paket kodu |
| `ssip_projekodu` | nvarchar |  | Proje kodu |
| `ssip_sormerkezi` | nvarchar |  | Sorumluluk merkezi kodu |
| `ssip_stal_uid` | uniqueidentifier |  | Bağlı satın alma talebinin anahtarı |
| `ssip_kapatmanedenkod` | nvarchar |  | Kapatma nedeninin kodu |
| `ssip_gecerlilik_tarihi` | datetime |  | Geçerlilik tarihi |
| `ssip_rezervasyon_miktari` | float |  | Rezerve edilen miktar |
| `ssip_rezerveden_teslim_edilen` | float |  | Rezerveden teslim edilen miktar |
| `ssip_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `ssip_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `ssip_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `ssip_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `ssip_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ssip_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = ssip_stok_kod |
| `ssip_girdepo` | [`DEPOLAR`](#depolar) | dep_no = ssip_girdepo |
| `ssip_cikdepo` | [`DEPOLAR`](#depolar) | dep_no = ssip_cikdepo |

## SAYIM_SONUCLARI

Depo sayım fişlerinin satırları

**Birincil anahtar:** `sym_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sym_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sym_RECno` bulunur |
| `sym_tarihi` | datetime |  | Sayım tarihi |
| `sym_depono` | int |  | Sayılan depo |
| `sym_evrakno` | int |  | Sayım evrakının numarası |
| `sym_satirno` | int |  | Satır numarası |
| `sym_Stokkodu` | nvarchar |  | Stok kodu |
| `sym_reyonkodu` | nvarchar |  | Reyon kodu |
| `sym_koridorkodu` | nvarchar |  | Koridor kodu |
| `sym_rafkodu` | nvarchar |  | Raf kodu |
| `sym_miktar1` | float |  | 1. sayım miktarı |
| `sym_miktar2` | float |  | 2. sayım miktarı |
| `sym_miktar3` | float |  | 3. sayım miktarı |
| `sym_miktar4` | float |  | 4. sayım miktarı |
| `sym_miktar5` | float |  | 5. sayım miktarı |
| `sym_birim_pntr` | tinyint |  | Birim sırası |
| `sym_barkod` | nvarchar |  | Okutulan barkod |
| `sym_renkno` | int |  | Renk sırası |
| `sym_bedenno` | int |  | Beden sırası |
| `sym_parti_kodu` | nvarchar |  | Parti kodu |
| `sym_lot_no` | int |  | Lot numarası |
| `sym_serino` | nvarchar |  | Seri numarası |
| `sym_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sym_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sym_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sym_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sym_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sym_Stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sym_Stokkodu |
| `sym_depono` | [`DEPOLAR`](#depolar) | dep_no = sym_depono |

## STOK_HAREKETTEN_ELDEKI_MIKTAR_VIEW

Eldeki miktarı stok hareketlerinden hesaplayan hazır görünüm (tablo değildir)

**Birincil anahtar:** `sth_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sth_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sth_RECno` bulunur |
| `sth_stok_kod` | nvarchar |  | Stok kodu |
| `sth_eldeki_miktar` | float |  | Bütün depolardaki eldeki miktar |
| `sth_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sth_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sth_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sth_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sth_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sth_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sth_stok_kod |

> Programın kurduğu bir görünümdür. Kurulumunuzda yoksa [stok durumu raporundaki](../mikro/raporlar/03-stok-durumu.sql) hesabı kullanın.

## BEDEN_HAREKETLERI

Beden ve renk kırılımlı stok hareketleri

**Birincil anahtar:** `BdnHar_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BdnHar_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `BdnHar_Tipi` | tinyint |  | Satırın hangi harekete ait olduğu; sipariş, stok hareketi gibi * |
| `BdnHar_Har_uid` | uniqueidentifier |  | Bağlı olduğu hareketin `Guid` değeri |
| `BdnHar_BedenNo` | smallint |  | Renk ve beden kırılımının numarası |
| `BdnHar_HarGor` | float |  | Hareketteki miktar |
| `BdnHar_KnsIsGor` | float |  | Konsinyeden işlem gören miktar * |
| `BdnHar_KnsFat` | float |  | Konsinyeden faturalanan miktar * |
| `BdnHar_TesMik` | float |  | Teslim edilen miktar |
| `BdnHar_rezervasyon_miktari` | float |  | Ayrılan miktar |
| `BdnHar_rezerveden_teslim_edilen` | float |  | Ayrılan miktardan teslim edilen |
| `BdnHar_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `BdnHar_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `BdnHar_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `BdnHar_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `BdnHar_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BdnHar_Har_uid` | [`STOK_HAREKETLERI`](#stok_hareketleri) | sth_Guid = BdnHar_Har_uid |
| `BdnHar_Har_uid` | [`SIPARISLER`](06-siparis-ve-teklif.md#siparisler) | sip_Guid = BdnHar_Har_uid |

> Renkli ve bedenli stoklarda hareketin miktarı bu tabloda renk ve bedene bölünür. Bir hareket satırının birden çok kaydı olur; hareket miktarını bu tabloyla bağlayıp toplamayın.
