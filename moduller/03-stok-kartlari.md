# Stok Kartları Modülü

[← Ana sayfa](../README.md) · 24 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`STOKLAR`](#stoklar) | Stok kartları: ürünlerin adı, birimleri, vergi, grup ve muhasebe bilgileri | 165 |
| [`BARKOD_TANIMLARI`](#barkod_tanimlari) | Stokların barkodları; bir stokun birden çok barkodu olabilir | 22 |
| [`STOK_ANA_GRUPLARI`](#stok_ana_gruplari) | Stok ana grup tanımları | 8 |
| [`STOK_ALT_GRUPLARI`](#stok_alt_gruplari) | Stok alt grup tanımları | 9 |
| [`STOK_KATEGORILERI`](#stok_kategorileri) | Stok kategori tanımları | 4 |
| [`STOK_MARKALARI`](#stok_markalari) | Marka tanımları | 8 |
| [`STOK_URETICILERI`](#stok_ureticileri) | Üretici tanımları | 8 |
| [`STOK_REYONLARI`](#stok_reyonlari) | Reyon tanımları | 8 |
| [`STOK_SEKTORLERI`](#stok_sektorleri) | Sektör tanımları; hem cari hem stok kartında kullanılır | 8 |
| [`STOK_AMBALAJLARI`](#stok_ambalajlari) | Ambalaj tanımları | 8 |
| [`STOK_MODEL_TANIMLARI`](#stok_model_tanimlari) | Model tanımları | 8 |
| [`STOK_YILSEZON_TANIMLARI`](#stok_yilsezon_tanimlari) | Yıl ve sezon tanımları | 8 |
| [`STOK_ANAHAMMADDELERI`](#stok_anahammaddeleri) | Ana hammadde tanımları | 8 |
| [`STOK_RENK_TANIMLARI`](#stok_renk_tanimlari) | Renk kartelası tanımları; bir tanımda birden çok renk kırılımı bulunur | 4 |
| [`STOK_BEDEN_TANIMLARI`](#stok_beden_tanimlari) | Beden seti tanımları; bir tanımda birden çok beden kırılımı bulunur | 4 |
| [`STOK_MUHASEBE_GRUPLARI`](#stok_muhasebe_gruplari) | Stok muhasebe grupları; hesap kodlarını tek yerden vermeye yarar | 19 |
| [`STOK_PAKET_TANIMLARI`](#stok_paket_tanimlari) | Birlikte satılan ürünlerden oluşan paketler | 13 |
| [`STOK_KALITE_KONTROL_TANIMLARI`](#stok_kalite_kontrol_tanimlari) | Kalite kontrol ölçütü tanımları | 8 |
| [`STOK_SERINO_TANIMLARI`](#stok_serino_tanimlari) | Seri numarasıyla izlenen ürün ve cihazların kartları | 22 |
| [`PARTILOT`](#partilot) | Parti ve lot kartları | 16 |
| [`STOK_ALTERNATIFLERI`](#stok_alternatifleri) | Bir stokun yerine kullanılabilecek stoklar | 8 |
| [`ASORTI_TANIMLARI`](#asorti_tanimlari) | Asorti (renk ve beden dağılımı) tanımları | 10 |
| [`RAKIP_STOKLAR`](#rakip_stoklar) | İzlenen rakip ürünler | 27 |
| [`RAKIP_STOK_DEPO_DETAYLARI`](#rakip_stok_depo_detaylari) | Rakip ürünlerin depo bazında ayrıntıları | 14 |

## STOKLAR

Stok kartları: ürünlerin adı, birimleri, vergi, grup ve muhasebe bilgileri

**Birincil anahtar:** `sto_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sto_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sto_RECno` bulunur |
| `sto_kod` | nvarchar |  | Stok kodu; hareket, sipariş, barkod ve fiyat tabloları bu kodla bağlanır |
| `sto_isim` | nvarchar |  | Stok adı |
| `sto_kisa_ismi` | nvarchar |  | Kısa adı |
| `sto_yabanci_isim` | nvarchar |  | Yabancı dildeki adı |
| `sto_sat_cari_kod` | nvarchar |  | Malın alındığı ana satıcının cari kodu |
| `sto_cins` | tinyint |  | Stokun cinsi (ticari mal, hammadde, mamul gibi) * |
| `sto_doviz_cinsi` | tinyint |  | Kartın döviz cinsi |
| `sto_detay_takip` | tinyint |  | Ayrıntı takibi: 0 yok, 3 seri numarası; 1 ve 2 parti ve lot takibidir |
| `sto_birim1_ad` | nvarchar |  | 1. birimin adı |
| `sto_birim2_ad` | nvarchar |  | 2. birimin adı |
| `sto_birim3_ad` | nvarchar |  | 3. birimin adı |
| `sto_birim4_ad` | nvarchar |  | 4. birimin adı |
| `sto_birim1_katsayi` | float |  | 1. birimin ana birime çevrim katsayısı; işareti çevrimin yönünü belirler |
| `sto_birim2_katsayi` | float |  | 2. birimin ana birime çevrim katsayısı; işareti çevrimin yönünü belirler |
| `sto_birim3_katsayi` | float |  | 3. birimin ana birime çevrim katsayısı; işareti çevrimin yönünü belirler |
| `sto_birim4_katsayi` | float |  | 4. birimin ana birime çevrim katsayısı; işareti çevrimin yönünü belirler |
| `sto_birim1_agirlik` | float |  | 1. birimin ağırlığı |
| `sto_birim2_agirlik` | float |  | 2. birimin ağırlığı |
| `sto_birim3_agirlik` | float |  | 3. birimin ağırlığı |
| `sto_birim4_agirlik` | float |  | 4. birimin ağırlığı |
| `sto_birim1_en` | float |  | Birinci birimin eni |
| `sto_birim1_boy` | float |  | Birinci birimin boyu |
| `sto_birim1_yukseklik` | float |  | Birinci birimin yüksekliği |
| `sto_birim1_dara` | float |  | Birinci birimin darası |
| `sto_muh_kod` | nvarchar |  | Alışların işlendiği stok muhasebe hesabı |
| `sto_muh_Iade_kod` | nvarchar |  | Alış iadelerinin muhasebe hesabı |
| `sto_muh_sat_muh_kod` | nvarchar |  | Yurt içi satışların muhasebe hesabı |
| `sto_muh_satIadmuhkod` | nvarchar |  | Satış iadelerinin muhasebe hesabı |
| `sto_muh_sat_isk_kod` | nvarchar |  | Satış iskontolarının muhasebe hesabı |
| `sto_muh_aIiskmuhkod` | nvarchar |  | Alış iskontolarının muhasebe hesabı |
| `sto_muh_satmalmuhkod` | nvarchar |  | Satılan malın maliyetinin muhasebe hesabı |
| `sto_yurtdisi_satmuhk` | nvarchar |  | Yurt dışı satışların muhasebe hesabı |
| `sto_ilavemasmuhkod` | nvarchar |  | İlave masrafların muhasebe hesabı |
| `sto_karorani` | float |  | Kâr oranı |
| `sto_min_stok` | float |  | En az stok miktarı |
| `sto_siparis_stok` | float |  | Sipariş verilecek stok düzeyi |
| `sto_max_stok` | float |  | En çok stok miktarı |
| `sto_ver_sip_birim` | tinyint |  | Verilen siparişlerde kullanılacak birimin sırası |
| `sto_al_sip_birim` | tinyint |  | Alınan siparişlerde kullanılacak birimin sırası |
| `sto_siparis_sure` | smallint |  | Tedarik süresi (gün) |
| `sto_perakende_vergi` | tinyint |  | Perakende satışta uygulanacak verginin sıra numarası; oranın kendisi değildir |
| `sto_toptan_vergi` | tinyint |  | Toptan satışta uygulanacak verginin sıra numarası; oranın kendisi değildir |
| `sto_yer_kod` | nvarchar |  | Depodaki yer (raf) kodu |
| `sto_elk_etk_tipi` | tinyint |  | Elektronik etiket türü |
| `sto_raf_etiketli` | tinyint |  | Raf etiketi olup olmadığı |
| `sto_etiket_bas` | tinyint |  | Etiketinin basılıp basılmayacağı |
| `sto_satis_dursun` | tinyint |  | Satışın durdurulma durumu |
| `sto_siparis_dursun` | tinyint |  | Siparişin durdurulma durumu |
| `sto_malkabul_dursun` | tinyint |  | Mal kabulün durdurulma durumu |
| `sto_iskon_yapilamaz` | bit |  | İskonto yapılamıyorsa 1 |
| `sto_tasfiyede` | bit |  | Ürün tasfiye ediliyorsa 1 |
| `sto_kategori_kodu` | nvarchar |  | Kategori kodu |
| `sto_urun_sorkod` | nvarchar |  | Üründen sorumlu personelin kodu |
| `sto_altgrup_kod` | nvarchar |  | Alt grup kodu |
| `sto_anagrup_kod` | nvarchar |  | Ana grup kodu |
| `sto_uretici_kodu` | nvarchar |  | Üretici kodu |
| `sto_sektor_kodu` | nvarchar |  | Sektör kodu |
| `sto_reyon_kodu` | nvarchar |  | Reyon kodu |
| `sto_muhgrup_kodu` | nvarchar |  | Stok muhasebe grubu kodu |
| `sto_ambalaj_kodu` | nvarchar |  | Ambalaj kodu |
| `sto_marka_kodu` | nvarchar |  | Marka kodu |
| `sto_beden_kodu` | nvarchar |  | Beden tanımının kodu |
| `sto_renk_kodu` | nvarchar |  | Renk tanımının kodu |
| `sto_model_kodu` | nvarchar |  | Model kodu |
| `sto_sezon_kodu` | nvarchar |  | Yıl ve sezon kodu |
| `sto_hammadde_kodu` | nvarchar |  | Ana hammadde kodu |
| `sto_prim_kodu` | nvarchar |  | Prim kodu |
| `sto_kalkon_kodu` | nvarchar |  | Kalite kontrol kodu |
| `sto_paket_kodu` | nvarchar |  | Paket kodu |
| `sto_bedenli_takip` | bit |  | Beden bazında izleniyorsa 1 |
| `sto_renkDetayli` | bit |  | Renk bazında izleniyorsa 1 |
| `sto_miktarondalikli_fl` | bit |  | Ondalıklı miktar girilebiliyorsa 1 |
| `sto_pasif_fl` | bit |  | Kart kullanımdan kaldırıldıysa 1 |
| `sto_eksiyedusebilir_fl` | bit |  | Stok eksiye düşebiliyorsa 1 |
| `sto_GtipNo` | nvarchar |  | Gümrük tarife istatistik pozisyonu numarası |
| `sto_puan` | float |  | Satışta kazandırdığı puan |
| `sto_komisyon_hzmkodu` | nvarchar |  | Komisyonun işleneceği hizmet kodu |
| `sto_komisyon_orani` | float |  | Komisyon oranı |
| `sto_otvuygulama` | tinyint |  | ÖTV uygulama biçimi |
| `sto_otvtutar` | float |  | ÖTV tutarı veya oranı |
| `sto_otvliste` | tinyint |  | ÖTV listesi |
| `sto_garanti_sure` | smallint |  | Garanti süresi |
| `sto_garanti_sure_tipi` | tinyint |  | Garanti süresinin birimi |
| `sto_standartmaliyet` | float |  | Standart maliyet |
| `sto_kasa_tarti_fl` | bit |  | Kasada tartılarak satılıyorsa 1 |
| `sto_maxiskonto_orani` | float |  | Uygulanabilecek en yüksek iskonto oranı |
| `sto_oto_barkod_kod_yapisi` | nvarchar |  | Otomatik üretilecek barkodun kod yapısı |
| `sto_Tevkifat_turu` | tinyint |  | KDV tevkifatı türü |
| `sto_SKT_fl` | bit |  | Son kullanma tarihi izleniyorsa 1 |
| `sto_RafOmru` | smallint |  | Raf ömrü (gün) |
| `sto_webe_gonderilecek_fl` | bit |  | Ürün internet satışına gönderilecekse 1 |
| `sto_resim_url` | nvarchar |  | Ürün resminin adresi |
| `sto_RECno` | int |  | Kaydın satır numarası (yalnızca v15) |
| `sto_special1` | nvarchar |  | Birinci özel alan; entegrasyonlar işaret koymak için kullanır |
| `sto_special2` | nvarchar |  | İkinci özel alan |
| `sto_special3` | nvarchar |  | Üçüncü özel alan |
| `sto_birim2_en` | float |  | 2. birimin eni |
| `sto_birim3_en` | float |  | 3. birimin eni |
| `sto_birim4_en` | float |  | 4. birimin eni |
| `sto_birim2_boy` | float |  | 2. birimin boyu |
| `sto_birim3_boy` | float |  | 3. birimin boyu |
| `sto_birim4_boy` | float |  | 4. birimin boyu |
| `sto_birim2_yukseklik` | float |  | 2. birimin yüksekliği |
| `sto_birim3_yukseklik` | float |  | 3. birimin yüksekliği |
| `sto_birim4_yukseklik` | float |  | 4. birimin yüksekliği |
| `sto_birim2_dara` | float |  | 2. birimin darası |
| `sto_birim3_dara` | float |  | 3. birimin darası |
| `sto_birim4_dara` | float |  | 4. birimin darası |
| `sto_yatirimtesmuhkod` | nvarchar |  | Yatırım teşvikli alışların muhasebe hesabı |
| `sto_depsatmuhkod` | nvarchar |  | Depolar arası satışların muhasebe hesabı |
| `sto_depsatmalmuhkod` | nvarchar |  | Depolar arası satışta malın maliyet hesabı |
| `sto_bagortsatmuhkod` | nvarchar |  | Bağlı ortaklığa satışların muhasebe hesabı |
| `sto_bagortsatIadmuhkod` | nvarchar |  | Bağlı ortaklıktan satış iadelerinin muhasebe hesabı |
| `sto_bagortsatIskmuhkod` | nvarchar |  | Bağlı ortaklığa satış iskontolarının muhasebe hesabı |
| `sto_bagortsatmalmuhkod` | nvarchar |  | Bağlı ortaklığa satışta malın maliyet hesabı |
| `sto_satfiyfarkmuhkod` | nvarchar |  | Satış fiyat farklarının muhasebe hesabı |
| `sto_yurtdisisatmalmuhkod` | nvarchar |  | Yurt dışı satışta malın maliyet hesabı |
| `sto_sifirbedsatmalmuhkod` | nvarchar |  | Bedelsiz satışta malın maliyet hesabı |
| `sto_ufrsfark_kod` | nvarchar |  | Stok hesabının UFRS fark kodu |
| `sto_iade_ufrsfark_kod` | nvarchar |  | Alış iadelerinin UFRS fark kodu |
| `sto_yurticisat_ufrsfark_kod` | nvarchar |  | Yurt içi satışların UFRS fark kodu |
| `sto_satiade_ufrsfark_kod` | nvarchar |  | Satış iadelerinin UFRS fark kodu |
| `sto_satisk_ufrsfark_kod` | nvarchar |  | Satış iskontolarının UFRS fark kodu |
| `sto_alisk_ufrsfark_kod` | nvarchar |  | Alış iskontolarının UFRS fark kodu |
| `sto_satmal_ufrsfark_kod` | nvarchar |  | Satılan malın maliyetinin UFRS fark kodu |
| `sto_yurtdisisat_ufrsfark_kod` | nvarchar |  | Yurt dışı satışların UFRS fark kodu |
| `sto_ilavemas_ufrsfark_kod` | nvarchar |  | İlave masrafların UFRS fark kodu |
| `sto_degerdusuklugu_ufrs_kod` | nvarchar |  | Stok değer düşüklüğünün UFRS kodu |
| `sto_uretimmaliyet_ufrsfark_kod` | nvarchar |  | Üretim maliyetinin UFRS fark kodu |
| `sto_uretimkapasite_ufrsfark_kod` | nvarchar |  | Atıl üretim kapasitesinin UFRS fark kodu |
| `sto_siparis_gun1` | bit |  | Haftanın birinci günü sipariş verilebiliyorsa 1; alan 7'ye kadar her gün için yinelenir |
| `sto_malkabul_gun1` | bit |  | Haftanın birinci günü mal kabul yapılabiliyorsa 1; alan 7'ye kadar her gün için yinelenir |
| `sto_alt_grup_no` | smallint |  | Alt grup numarası |
| `sto_pozisyonbayrak_kodu` | nvarchar |  | Pozisyon bayrağı kodu |
| `sto_mkod_artik` | nvarchar |  | Muhasebe artikel kodu |
| `sto_prim_orani` | float |  | Satış primi oranı |
| `sto_otvbirimi` | tinyint |  | ÖTV'nin hesaplandığı birimin sırası |
| `sto_otv_tevkifat_turu` | tinyint |  | ÖTV tevkifatı türü |
| `sto_oivuygulama` | tinyint |  | Özel iletişim vergisi uygulama biçimi |
| `sto_oivtutar` | float |  | Özel iletişim vergisi tutarı veya oranı |
| `sto_oivturu` | tinyint |  | Özel iletişim vergisinin türü |
| `sto_oivvergipntr` | tinyint |  | Özel iletişim vergisinin sıra numarası |
| `sto_iplik_Ne_no` | float |  | İplik numarası (Ne) |
| `sto_kanban_kasa_miktari` | float |  | Kanban kasasındaki miktar |
| `sto_zraporu_stoku_fl` | bit |  | Z raporu aktarımında kullanılan toplu stok kartıysa 1 |
| `sto_detay_takibinde_depo_kontrolu_fl` | bit |  | Parti ve seri takibinde depo da denetleniyorsa 1 |
| `sto_tamamlayici_kodu` | nvarchar |  | Tamamlayıcı ürün kodu |
| `sto_oto_barkod_acma_sekli` | tinyint |  | Kart açılırken otomatik barkod üretme biçimi |
| `sto_KasaIskontoOrani` | float |  | Kasada uygulanacak iskonto oranı |
| `sto_KasaIskontoTutari` | float |  | Kasada uygulanacak iskonto tutarı |
| `sto_KasadaTaksitlenebilir_fl` | bit |  | Kasada taksitle satılabiliyorsa 1 |
| `sto_gelirpayi` | float |  | Gelir payı oranı |
| `sto_giderkodu` | nvarchar |  | Bağlı gider kodu |
| `sto_terazi_SKT` | smallint |  | Teraziye gönderilecek son kullanma süresi (gün) |
| `sto_halrusumyudesi` | float |  | Hal rüsumu yüzdesi |
| `sto_min_stok_belirleme_gun` | smallint |  | En az stok hesaplanırken esas alınan gün sayısı |
| `sto_sip_stok_belirleme_gun` | smallint |  | Sipariş düzeyi hesaplanırken esas alınan gün sayısı |
| `sto_max_stok_belirleme_gun` | smallint |  | En çok stok hesaplanırken esas alınan gün sayısı |
| `sto_sev_bel_opr_degerlendime_fl` | bit |  | Sevk belgesi işlemlerinde değerlendiriliyorsa 1 * |
| `sto_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sto_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sto_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sto_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sto_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sto_anagrup_kod` | [`STOK_ANA_GRUPLARI`](#stok_ana_gruplari) | san_kod = sto_anagrup_kod |
| `sto_altgrup_kod` | [`STOK_ALT_GRUPLARI`](#stok_alt_gruplari) | sta_kod = sto_altgrup_kod ve sta_ana_grup_kod = sto_anagrup_kod |
| `sto_kategori_kodu` | [`STOK_KATEGORILERI`](#stok_kategorileri) | ktg_kod = sto_kategori_kodu |
| `sto_marka_kodu` | [`STOK_MARKALARI`](#stok_markalari) | mrk_kod = sto_marka_kodu |
| `sto_uretici_kodu` | [`STOK_URETICILERI`](#stok_ureticileri) | urt_kod = sto_uretici_kodu |
| `sto_reyon_kodu` | [`STOK_REYONLARI`](#stok_reyonlari) | ryn_kod = sto_reyon_kodu |
| `sto_sektor_kodu` | [`STOK_SEKTORLERI`](#stok_sektorleri) | sktr_kod = sto_sektor_kodu |
| `sto_ambalaj_kodu` | [`STOK_AMBALAJLARI`](#stok_ambalajlari) | amb_kod = sto_ambalaj_kodu |
| `sto_model_kodu` | [`STOK_MODEL_TANIMLARI`](#stok_model_tanimlari) | mdl_kodu = sto_model_kodu |
| `sto_sezon_kodu` | [`STOK_YILSEZON_TANIMLARI`](#stok_yilsezon_tanimlari) | ysn_kodu = sto_sezon_kodu |
| `sto_renk_kodu` | [`STOK_RENK_TANIMLARI`](#stok_renk_tanimlari) | rnk_kodu = sto_renk_kodu |
| `sto_beden_kodu` | [`STOK_BEDEN_TANIMLARI`](#stok_beden_tanimlari) | bdn_kodu = sto_beden_kodu |
| `sto_sat_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sto_sat_cari_kod |
| `sto_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = sto_muh_kod |

> Eldeki miktar kartta tutulmaz, `STOK_HAREKETLERI` toplanarak bulunur.

> KDV oranı kartta yazmaz; `sto_perakende_vergi` ve `sto_toptan_vergi` vergi sırasını gösterir. Oran için programın `fn_VergiYuzde` fonksiyonu kullanılır.

## BARKOD_TANIMLARI

Stokların barkodları; bir stokun birden çok barkodu olabilir

**Birincil anahtar:** `bar_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bar_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `bar_RECno` bulunur |
| `bar_kodu` | nvarchar |  | Barkod |
| `bar_stokkodu` | nvarchar |  | Barkodun ait olduğu stok |
| `bar_partikodu` | nvarchar |  | Parti kodu |
| `bar_lotno` | int |  | Lot numarası |
| `bar_serino_veya_bagkodu` | nvarchar |  | Seri numarası veya bağ kodu |
| `bar_barkodtipi` | tinyint |  | Barkodun türü (EAN13, EAN8 gibi) |
| `bar_icerigi` | tinyint |  | Barkodun neyi gösterdiği |
| `bar_birimpntr` | tinyint |  | Barkodun ait olduğu stok biriminin sırası |
| `bar_master` | bit |  | Stokun ana barkoduysa 1 |
| `bar_bedenpntr` | tinyint |  | Beden sırası |
| `bar_renkpntr` | tinyint |  | Renk sırası |
| `bar_baglantitipi` | tinyint |  | Barkodun bağlandığı kaydın türü |
| `bar_asortitanimkodu` | nvarchar |  | Asorti tanımının kodu |
| `bar_RECno` | int |  | Kaydın satır numarası (yalnızca v15) |
| `bar_harrecid_dbcno` | smallint |  | Barkodun bağlandığı hareketin veritabanı numarası (yalnızca v15) |
| `bar_harrecid_recno` | int |  | Barkodun bağlandığı hareketin numarası (yalnızca v15) |
| `bar_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `bar_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `bar_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `bar_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `bar_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `bar_stokkodu` | [`STOKLAR`](#stoklar) | sto_kod = bar_stokkodu |

## STOK_ANA_GRUPLARI

Stok ana grup tanımları

**Birincil anahtar:** `san_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `san_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `san_RECno` bulunur |
| `san_kod` | nvarchar |  | Ana grup kodu |
| `san_isim` | nvarchar |  | Ana grup adı |
| `san_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `san_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `san_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `san_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `san_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_ALT_GRUPLARI

Stok alt grup tanımları

**Birincil anahtar:** `sta_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sta_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sta_RECno` bulunur |
| `sta_kod` | nvarchar |  | Alt grup kodu |
| `sta_isim` | nvarchar |  | Alt grup adı |
| `sta_ana_grup_kod` | nvarchar |  | Bağlı olduğu ana grubun kodu |
| `sta_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sta_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sta_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sta_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sta_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sta_ana_grup_kod` | [`STOK_ANA_GRUPLARI`](#stok_ana_gruplari) | san_kod = sta_ana_grup_kod |

## STOK_KATEGORILERI

Stok kategori tanımları

**Birincil anahtar:** `ktg_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ktg_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `ktg_RECno` bulunur |
| `ktg_kod` | nvarchar |  | Kategori kodu |
| `ktg_isim` | nvarchar |  | Kategori adı |
| `ktg_aciklama` | nvarchar |  | Kategorinin açıklaması |

## STOK_MARKALARI

Marka tanımları

**Birincil anahtar:** `mrk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mrk_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `mrk_RECno` bulunur |
| `mrk_kod` | nvarchar |  | Marka kodu |
| `mrk_ismi` | nvarchar |  | Marka adı |
| `mrk_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `mrk_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `mrk_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `mrk_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `mrk_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_URETICILERI

Üretici tanımları

**Birincil anahtar:** `urt_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `urt_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `urt_RECno` bulunur |
| `urt_kod` | nvarchar |  | Üretici kodu |
| `urt_ismi` | nvarchar |  | Üretici adı |
| `urt_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `urt_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `urt_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `urt_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `urt_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_REYONLARI

Reyon tanımları

**Birincil anahtar:** `ryn_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ryn_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `ryn_RECno` bulunur |
| `ryn_kod` | nvarchar |  | Reyon kodu |
| `ryn_ismi` | nvarchar |  | Reyon adı |
| `ryn_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `ryn_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `ryn_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `ryn_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `ryn_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_SEKTORLERI

Sektör tanımları; hem cari hem stok kartında kullanılır

**Birincil anahtar:** `sktr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sktr_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sktr_RECno` bulunur |
| `sktr_kod` | nvarchar |  | Sektör kodu |
| `sktr_ismi` | nvarchar |  | Sektör adı |
| `sktr_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sktr_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sktr_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sktr_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sktr_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_AMBALAJLARI

Ambalaj tanımları

**Birincil anahtar:** `amb_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `amb_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `amb_RECno` bulunur |
| `amb_kod` | nvarchar |  | Ambalaj kodu |
| `amb_ismi` | nvarchar |  | Ambalaj adı |
| `amb_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `amb_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `amb_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `amb_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `amb_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_MODEL_TANIMLARI

Model tanımları

**Birincil anahtar:** `mdl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mdl_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `mdl_RECno` bulunur |
| `mdl_kodu` | nvarchar |  | Model kodu |
| `mdl_ismi` | nvarchar |  | Model adı |
| `mdl_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `mdl_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `mdl_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `mdl_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `mdl_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_YILSEZON_TANIMLARI

Yıl ve sezon tanımları

**Birincil anahtar:** `ysn_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ysn_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `ysn_RECno` bulunur |
| `ysn_kodu` | nvarchar |  | Sezon kodu |
| `ysn_ismi` | nvarchar |  | Sezon adı |
| `ysn_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `ysn_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `ysn_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `ysn_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `ysn_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_ANAHAMMADDELERI

Ana hammadde tanımları

**Birincil anahtar:** `ahm_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ahm_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `ahm_RECno` bulunur |
| `ahm_kodu` | nvarchar |  | Hammadde kodu |
| `ahm_ismi` | nvarchar |  | Hammadde adı |
| `ahm_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `ahm_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `ahm_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `ahm_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `ahm_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_RENK_TANIMLARI

Renk kartelası tanımları; bir tanımda birden çok renk kırılımı bulunur

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rnk_kodu` | nvarchar |  | Renk tanımının kodu |
| `rnk_kirilim_1` | nvarchar |  | Birinci rengin adı |
| `rnk_ismi` | nvarchar |  | Renk kartelasının adı |
| `rnk_kirilim_2 … rnk_kirilim_60` | nvarchar |  | 2. ile 60. rengin adı |

> Kırılım alanları numarayla `rnk_kirilim_60` alanına kadar devam eder. Stok kartındaki `sto_renk_kodu` hangi satırın kullanılacağını gösterir.

## STOK_BEDEN_TANIMLARI

Beden seti tanımları; bir tanımda birden çok beden kırılımı bulunur

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bdn_kodu` | nvarchar |  | Beden tanımının kodu |
| `bdn_kirilim_1` | nvarchar |  | Birinci bedenin adı |
| `bdn_ismi` | nvarchar |  | Beden setinin adı |
| `bdn_kirilim_2 … bdn_kirilim_40` | nvarchar |  | 2. ile 40. bedenin adı |

> Kırılım alanları numarayla `bdn_kirilim_40` alanına kadar devam eder. Stok kartındaki `sto_beden_kodu` hangi satırın kullanılacağını gösterir.

## STOK_MUHASEBE_GRUPLARI

Stok muhasebe grupları; hesap kodlarını tek yerden vermeye yarar

**Birincil anahtar:** `stmuh_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stmuh_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `stmuh_RECno` bulunur |
| `stmuh_kod` | nvarchar |  | Muhasebe grubu kodu |
| `stmuh_ismi` | nvarchar |  | Muhasebe grubu adı |
| `stmuh_muh_kod` | nvarchar |  | Stok (alış) muhasebe hesabı |
| `stmuh_iade_muh_kod` | nvarchar |  | Alış iadelerinin muhasebe hesabı |
| `stmuh_YurtIciSatMuhK` | nvarchar |  | Yurt içi satışların muhasebe hesabı |
| `stmuh_YurtDisiSatMuh` | nvarchar |  | Yurt dışı satışların muhasebe hesabı |
| `stmuh_SatIadeMuhKod` | nvarchar |  | Satış iadelerinin muhasebe hesabı |
| `stmuh_SatIskMuhKod` | nvarchar |  | Satış iskontolarının muhasebe hesabı |
| `stmuh_Al_IskMKod` | nvarchar |  | Alış iskontolarının muhasebe hesabı |
| `stmuh_SatMalMuhKod` | nvarchar |  | Satılan malın maliyetinin muhasebe hesabı |
| `stmuh_ilavemasmuhkod` | nvarchar |  | İlave masrafların muhasebe hesabı |
| `stmuh_depsatmuhkod` | nvarchar |  | Depolar arası satışların muhasebe hesabı |
| `stmuh_depsatmalmuhkod` | nvarchar |  | Depolar arası satışta malın maliyet hesabı |
| `stmuh_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `stmuh_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `stmuh_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `stmuh_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `stmuh_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_PAKET_TANIMLARI

Birlikte satılan ürünlerden oluşan paketler

**Birincil anahtar:** `pak_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pak_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `pak_RECno` bulunur |
| `pak_kod` | nvarchar |  | Paket kodu |
| `pak_ismi` | nvarchar |  | Paket adı |
| `pak_stokkod` | nvarchar |  | Paketteki stokun kodu |
| `pak_miktar` | float |  | Paketteki miktar |
| `pak_satirno` | int |  | Satır numarası |
| `pak_fiyat` | float |  | Paketteki fiyatı |
| `pak_aciklama` | nvarchar |  | Açıklama |
| `pak_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `pak_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `pak_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `pak_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `pak_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_KALITE_KONTROL_TANIMLARI

Kalite kontrol ölçütü tanımları

**Birincil anahtar:** `KKon_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `KKon_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `kkon_RECno` bulunur |
| `KKon_kod` | nvarchar |  | Kontrol tanımının kodu |
| `KKon_ismi` | nvarchar |  | Kontrol tanımının adı |
| `KKon_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `KKon_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `KKon_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `KKon_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `KKon_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## STOK_SERINO_TANIMLARI

Seri numarasıyla izlenen ürün ve cihazların kartları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `chz_stok_kodu` | nvarchar |  | Stok kodu |
| `chz_st_tarih` | datetime |  | Satış tarihi |
| `chz_st_cari_kodu` | nvarchar |  | Satıldığı cari |
| `chz_st_evr_seri` | nvarchar |  | Satış evrakının serisi |
| `chz_serino` | nvarchar |  | Seri numarası |
| `chz_grup_kodu` | nvarchar |  | Cihaz grubu kodu |
| `chz_Tuktckodu` | nvarchar |  | Cihazın son kullanıcısı |
| `chz_GrnBasTarihi` | datetime |  | Garantinin başlangıç tarihi |
| `chz_GrnBitTarihi` | datetime |  | Garantinin bitiş tarihi |
| `chz_aciklama1 … chz_aciklama3` | nvarchar |  | Açıklamalar |
| `chz_al_tarih` | datetime |  | Alış tarihi |
| `chz_al_evr_seri` | nvarchar |  | Alış evrakının serisi |
| `chz_al_evr_sira` | int |  | Alış evrakının sıra numarası |
| `chz_al_cari_kodu` | nvarchar |  | Cihazın alındığı cari |
| `chz_st_evr_sira` | int |  | Satış evrakının sıra numarası |
| `chz_al_fiati_ana` | float |  | Alış fiyatı, ana para birimiyle |
| `chz_st_fiati_ana` | float |  | Satış fiyatı, ana para birimiyle |
| `chz_model_yili` | nvarchar |  | Model yılı |
| `chz_demirbas_kodu` | nvarchar |  | Demirbaş olarak kullanılıyorsa demirbaş kodu |
| `chz_musteri_garanti_baslangic` | datetime |  | Müşteriye verilen garantinin başlangıcı |
| `chz_musteri_garanti_bitis` | datetime |  | Müşteriye verilen garantinin bitişi |
| `chz_bakim_tarihi` | datetime |  | Bakım tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `chz_stok_kodu` | [`STOKLAR`](#stoklar) | sto_kod = chz_stok_kodu |
| `chz_al_cari_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = chz_al_cari_kodu |
| `chz_Tuktckodu` | [`SON_KULLANICILAR`](12-dis-ticaret-ve-servis.md#son_kullanicilar) | tuk_kodu = chz_Tuktckodu |

## PARTILOT

Parti ve lot kartları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pl_partikodu` | nvarchar |  | Parti kodu |
| `pl_lotno` | int |  | Lot numarası |
| `pl_stokkodu` | nvarchar |  | Stok kodu |
| `pl_aciklama` | nvarchar |  | Açıklama |
| `pl_uretim_tar` | datetime |  | Üretim tarihi |
| `pl_kod5` | nvarchar |  | Beşinci özel kod |
| `pl_son_kullanim_tar` | datetime |  | Son kullanma tarihi |
| `pl_DaraliKilo` | float |  | Daralı ağırlık |
| `pl_SafiKilo` | float |  | Safi ağırlık |
| `pl_En` | float |  | En |
| `pl_Boy` | float |  | Boy |
| `pl_Yukseklik` | float |  | Yükseklik |
| `pl_OzgulAgirlik` | float |  | Özgül ağırlık |
| `pl_kod1 … pl_kod10` | nvarchar |  | Serbest kullanılan kodlar |
| `pl_olckalkdeg_deg1 … pl_olckalkdeg_deg10` | float |  | Kalite ölçüm değerleri |
| `pl_olckalkdeg_aciklama1 … pl_olckalkdeg_aciklama10` | nvarchar |  | Kalite ölçümlerinin açıklamaları |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pl_stokkodu` | [`STOKLAR`](#stoklar) | sto_kod = pl_stokkodu |

> Parti ve lot birlikte bir kaydı tanımlar. Harekete `sth_parti_kodu` ve `sth_lot_no` ile bağlanır.

## STOK_ALTERNATIFLERI

Bir stokun yerine kullanılabilecek stoklar

**Birincil anahtar:** `sa_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sa_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `sa_kod` | nvarchar |  | Ürünün stok kodu |
| `sa_alternatifkod` | nvarchar |  | Yerine kullanılabilecek ürünün stok kodu |
| `sa_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sa_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sa_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sa_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sa_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sa_kod` | [`STOKLAR`](#stoklar) | sto_kod = sa_kod |
| `sa_alternatifkod` | [`STOKLAR`](#stoklar) | sto_kod = sa_alternatifkod |

## ASORTI_TANIMLARI

Asorti (renk ve beden dağılımı) tanımları

**Birincil anahtar:** `Asorti_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Asorti_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `Asorti_StokKodu` | nvarchar |  | Asortinin ait olduğu stok |
| `Asorti_TanimKodu` | nvarchar |  | Asorti tanımının kodu |
| `Asorti_BedenNo` | smallint |  | Renk ve beden kırılımının numarası * |
| `Asorti_Miktar` | float |  | Asorti içindeki miktar |
| `Asorti_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `Asorti_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `Asorti_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `Asorti_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `Asorti_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Asorti_StokKodu` | [`STOKLAR`](#stoklar) | sto_kod = Asorti_StokKodu |

## RAKIP_STOKLAR

İzlenen rakip ürünler

**Birincil anahtar:** `raks_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `raks_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `raks_kod` | nvarchar |  | Rakip ürünün kodu |
| `raks_isim` | nvarchar |  | Rakip ürünün adı |
| `raks_sat_cari_kod` | nvarchar |  | Ürünü satan cari |
| `raks_cins` | tinyint |  | Ürünün cinsi * |
| `raks_doviz_cinsi` | tinyint |  | Ürünün döviz cinsi |
| `raks_birim1_ad` | nvarchar |  | 1. birimin adı |
| `raks_birim1_katsayi` | float |  | 1. birimin katsayısı |
| `raks_birim1_agirlik` | float |  | 1. birimin ağırlığı |
| `raks_birim1_en` | float |  | 1. birimin eni |
| `raks_birim1_boy` | float |  | 1. birimin boyu |
| `raks_birim1_yuksekli` | float |  | 1. birimin yüksekliği |
| `raks_birim1_dara` | float |  | 1. birimin darası |
| `raks_karorani` | float |  | Kâr oranı |
| `raks_reyon_kodu` | nvarchar |  | Reyon kodu |
| `raks_ambalaj_kodu` | nvarchar |  | Ambalaj kodu |
| `raks_biz_stok_kodu` | nvarchar |  | Bizdeki karşılığı olan stok |
| `raks_satisfiat` | float |  | Rakibin satış fiyatı |
| `raks_fiat_doviz` | tinyint |  | Fiyatın döviz cinsi |
| `raks_fiat_opno` | int |  | Fiyatın ödeme planı numarası |
| `raks_fiat_iskonto` | nvarchar |  | Fiyata uygulanan iskonto kodu |
| `raks_kdvdahil` | bit |  | Fiyat KDV dahilse 1 |
| `raks_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `raks_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `raks_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `raks_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `raks_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `raks_biz_stok_kodu` | [`STOKLAR`](#stoklar) | sto_kod = raks_biz_stok_kodu |
| `raks_sat_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = raks_sat_cari_kod |

> 2, 3 ve 4 numaralı birimler için aynı alanlar vardır: `raks_birim2_ad`, `raks_birim2_katsayi` gibi.

## RAKIP_STOK_DEPO_DETAYLARI

Rakip ürünlerin depo bazında ayrıntıları

**Birincil anahtar:** `rsdp_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `rsdp_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `rsdp_depo_kod` | nvarchar |  | Rakip ürünün kodu * |
| `rsdp_depo_no` | int |  | Depo numarası |
| `rsdp_kar_orani` | float |  | Kâr oranı |
| `rsdp_satisfiat` | float |  | Depodaki satış fiyatı |
| `rsdp_fiat_doviz` | tinyint |  | Fiyatın döviz cinsi |
| `rsdp_fiat_opno` | int |  | Fiyatın ödeme planı numarası |
| `rsdp_fiat_isk_kod` | nvarchar |  | Fiyata uygulanan iskonto kodu |
| `rsdp_kdvdahil` | bit |  | Fiyat KDV dahilse 1 |
| `rsdp_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `rsdp_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `rsdp_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `rsdp_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `rsdp_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `rsdp_depo_no` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = rsdp_depo_no |
