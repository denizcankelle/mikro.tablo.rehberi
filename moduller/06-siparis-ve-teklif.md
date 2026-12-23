# Sipariş ve Teklif Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`SIPARISLER`](#siparisler) | Alınan ve verilen siparişlerin satırları; ayrı bir başlık tablosu yoktur | 112 |
| [`VERILEN_TEKLIFLER`](#verilen_teklifler) | Müşterilere verilen tekliflerin satırları | 60 |
| [`PROFORMA_SIPARISLER`](#proforma_siparisler) | Proforma sipariş satırları | 46 |
| [`SATINALMA_TALEPLERI`](#satinalma_talepleri) | Bölümlerin satın alma talepleri | 34 |
| [`IADE_TALEPLERI`](#iade_talepleri) | Müşterilerin iade talepleri | 28 |
| [`EVRAK_ACIKLAMALARI`](#evrak_aciklamalari) | Evrakların altındaki açıklama satırları ile teslim bilgileri | 28 |
| [`TESLIM_TURLERI`](#teslim_turleri) | Teslim şekli tanımları | 8 |

## SIPARISLER

Alınan ve verilen siparişlerin satırları; ayrı bir başlık tablosu yoktur

**Birincil anahtar:** `sip_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sip_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `sip_RECno` bulunur |
| `sip_firmano` | int |  | Firma numarası |
| `sip_subeno` | int |  | Şube numarası |
| `sip_tarih` | datetime |  | Sipariş tarihi |
| `sip_teslim_tarih` | datetime |  | Teslim tarihi |
| `sip_tip` | tinyint |  | 0 talep (müşteriden alınan sipariş), 1 temin (satıcıya verilen sipariş) |
| `sip_cins` | tinyint |  | Siparişin cinsi: 0 normal; 1 konsinye, 3 dış ticaret, 4 fason * |
| `sip_evrakno_seri` | nvarchar |  | Evrak serisi |
| `sip_evrakno_sira` | int |  | Evrak sıra numarası |
| `sip_satirno` | int |  | Evraktaki satır numarası; 0'dan başlar |
| `sip_belgeno` | nvarchar |  | Belge numarası |
| `sip_belge_tarih` | datetime |  | Belge tarihi |
| `sip_satici_kod` | nvarchar |  | Satış temsilcisinin veya satın almacının kodu |
| `sip_musteri_kod` | nvarchar |  | Cari kodu; verilen siparişte satıcının kodudur |
| `sip_stok_kod` | nvarchar |  | Stok kodu |
| `sip_b_fiyat` | float |  | Birim fiyat |
| `sip_miktar` | float |  | Sipariş miktarı |
| `sip_birim_pntr` | tinyint |  | Evrakın girildiği birimin sırası |
| `sip_teslim_miktar` | float |  | Teslim edilen miktar |
| `sip_tutar` | float |  | İskontolar düşülmeden önceki satır tutarı |
| `sip_iskonto_1` | float |  | 1. iskonto tutarı |
| `sip_iskonto_2` | float |  | 2. iskonto tutarı |
| `sip_iskonto_3` | float |  | 3. iskonto tutarı |
| `sip_iskonto_4` | float |  | 4. iskonto tutarı |
| `sip_iskonto_5` | float |  | 5. iskonto tutarı |
| `sip_iskonto_6` | float |  | 6. iskonto tutarı |
| `sip_masraf_1` | float |  | 1. masraf tutarı |
| `sip_masraf_2` | float |  | 2. masraf tutarı |
| `sip_masraf_3` | float |  | 3. masraf tutarı |
| `sip_masraf_4` | float |  | 4. masraf tutarı |
| `sip_vergi_pntr` | tinyint |  | Verginin sıra numarası |
| `sip_vergi` | float |  | KDV tutarı |
| `sip_masvergi_pntr` | tinyint |  | Masrafa uygulanan verginin sıra numarası |
| `sip_masvergi` | float |  | Masrafın KDV tutarı |
| `sip_opno` | int |  | Ödeme planı numarası veya vade bilgisi |
| `sip_aciklama` | nvarchar |  | Açıklama |
| `sip_aciklama2` | nvarchar |  | İkinci açıklama |
| `sip_depono` | int |  | Depo numarası |
| `sip_OnaylayanKulNo` | smallint |  | Onaylayan kullanıcının numarası; 0 ise onaylanmamıştır |
| `sip_vergisiz_fl` | bit |  | KDV uygulanmıyorsa 1 |
| `sip_kapat_fl` | bit |  | Sipariş kapatıldıysa 1; kalan miktar artık beklenmez |
| `sip_promosyon_fl` | bit |  | Promosyon satırıysa 1 |
| `sip_cari_sormerk` | nvarchar |  | Cari tarafının sorumluluk merkezi |
| `sip_stok_sormerk` | nvarchar |  | Stok tarafının sorumluluk merkezi |
| `sip_cari_grupno` | tinyint |  | Carinin döviz grubu |
| `sip_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `sip_doviz_kuru` | float |  | Döviz kuru |
| `sip_alt_doviz_kuru` | float |  | Alternatif döviz kuru |
| `sip_adresno` | int |  | Sevk adresinin sıra numarası |
| `sip_teslimturu` | nvarchar |  | Teslim türü kodu |
| `sip_cagrilabilir_fl` | bit |  | İrsaliye veya faturaya çağrılabiliyorsa 1 |
| `sip_prosip_uid` | uniqueidentifier |  | Dönüştürüldüğü proforma siparişin anahtarı |
| `sip_isk1` | bit |  | 1. iskontonun satırda mı evrak altında mı verildiği * |
| `sip_isk2` | bit |  | 2. iskontonun satırda mı evrak altında mı verildiği * |
| `sip_isk3` | bit |  | 3. iskontonun satırda mı evrak altında mı verildiği * |
| `sip_isk4` | bit |  | 4. iskontonun satırda mı evrak altında mı verildiği * |
| `sip_isk5` | bit |  | 5. iskontonun satırda mı evrak altında mı verildiği * |
| `sip_isk6` | bit |  | 6. iskontonun satırda mı evrak altında mı verildiği * |
| `sip_mas1` | bit |  | Birinci masrafın satırda mı evrak altında mı verildiği * |
| `sip_Exp_Imp_Kodu` | nvarchar |  | İthalat veya ihracat dosya kodu |
| `sip_kar_orani` | float |  | Kâr oranı |
| `sip_durumu` | tinyint |  | 0 stoktan sevk, 1 üretilecek, 2 satın alınacak, 3 rezerve edildi * |
| `sip_stal_uid` | uniqueidentifier |  | Bağlı satın alma talebinin anahtarı |
| `sip_planlananmiktar` | float |  | Planlanan miktar |
| `sip_teklif_uid` | uniqueidentifier |  | Dönüştürüldüğü teklifin anahtarı |
| `sip_parti_kodu` | nvarchar |  | Parti kodu |
| `sip_lot_no` | int |  | Lot numarası |
| `sip_projekodu` | nvarchar |  | Proje kodu |
| `sip_fiyat_liste_no` | int |  | Fiyatın alındığı listenin sıra numarası |
| `sip_otvtutari` | float |  | ÖTV tutarı |
| `sip_paket_kod` | nvarchar |  | Paket kodu |
| `sip_Rez_uid` | uniqueidentifier |  | Bağlı rezervasyonun anahtarı |
| `sip_harekettipi` | tinyint |  | Satırın türü: 0 stok, 1 hizmet, 2 gider, 3 demirbaş * |
| `sip_yetkili_uid` | uniqueidentifier |  | Carinin yetkili kişisinin anahtarı |
| `sip_kapatmanedenkod` | nvarchar |  | Kapatma nedeninin kodu |
| `sip_gecerlilik_tarihi` | datetime |  | Geçerlilik tarihi |
| `sip_onodeme_evrak_tip` | tinyint |  | Ön ödeme evrakının türü |
| `sip_onodeme_evrak_seri` | nvarchar |  | Ön ödeme evrakının serisi |
| `sip_onodeme_evrak_sira` | int |  | Ön ödeme evrakının sıra numarası |
| `sip_rezervasyon_miktari` | float |  | Rezerve edilen miktar |
| `sip_rezerveden_teslim_edilen` | float |  | Rezerveden teslim edilen miktar |
| `sip_HareketGrupKodu1` | nvarchar |  | Birinci hareket grup kodu |
| `sip_HareketGrupKodu2` | nvarchar |  | İkinci hareket grup kodu |
| `sip_HareketGrupKodu3` | nvarchar |  | Üçüncü hareket grup kodu |
| `sip_special1` | nvarchar |  | Birinci özel alan; entegrasyonlar işaret koymak için kullanır |
| `sip_special2` | nvarchar |  | İkinci özel alan |
| `sip_special3` | nvarchar |  | Üçüncü özel alan |
| `sip_mas2` | bit |  | 2. masrafın satırda mı evrak altında mı verildiği * |
| `sip_mas3` | bit |  | 3. masrafın satırda mı evrak altında mı verildiği * |
| `sip_mas4` | bit |  | 4. masrafın satırda mı evrak altında mı verildiği * |
| `sip_Otv_Pntr` | tinyint |  | ÖTV sıra numarası |
| `sip_Otv_Vergi` | float |  | ÖTV üzerinden hesaplanan KDV |
| `sip_OtvVergisiz_Fl` | tinyint |  | ÖTV uygulanmıyorsa 1 |
| `sip_otv_tevkifat_turu` | tinyint |  | ÖTV tevkifatı türü |
| `sip_otv_tevkifat_tutari` | float |  | ÖTV tevkifatı tutarı |
| `sip_Tevkifat_turu` | tinyint |  | KDV tevkifatı türü |
| `sip_tevkifat_sifirlandi_fl` | bit |  | Tevkifat sıfırlandıysa 1 |
| `sip_satis_fiyat_doviz_cinsi` | tinyint |  | Fiyat listesindeki döviz cinsi |
| `sip_satis_fiyat_doviz_kuru` | float |  | Fiyat listesindeki dövizin kuru |
| `sip_Olcu1` | float |  | 1. ölçü (en, boy gibi); formüllü miktarda kullanılır |
| `sip_Olcu2` | float |  | 2. ölçü (en, boy gibi); formüllü miktarda kullanılır |
| `sip_Olcu3` | float |  | 3. ölçü (en, boy gibi); formüllü miktarda kullanılır |
| `sip_Olcu4` | float |  | 4. ölçü (en, boy gibi); formüllü miktarda kullanılır |
| `sip_Olcu5` | float |  | 5. ölçü (en, boy gibi); formüllü miktarda kullanılır |
| `sip_FormulMiktarNo` | tinyint |  | Miktar formülünün numarası |
| `sip_FormulMiktar` | float |  | Formülle bulunan miktar |
| `sip_eticaret_kanal_kodu` | nvarchar |  | Siparişin geldiği e-ticaret kanalı |
| `sip_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `sip_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `sip_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `sip_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `sip_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sip_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = sip_stok_kod ve sip_harekettipi = 0 |
| `sip_stok_kod` | [`HIZMET_HESAPLARI`](10-hizmet-masraf-demirbas.md#hizmet_hesaplari) | hiz_kod = sip_stok_kod ve sip_harekettipi = 1 |
| `sip_musteri_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = sip_musteri_kod |
| `sip_satici_kod` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = sip_satici_kod |
| `sip_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = sip_depono |
| `sip_opno` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = sip_opno |
| `sip_OnaylayanKulNo` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = sip_OnaylayanKulNo |
| `sip_teklif_uid` | [`VERILEN_TEKLIFLER`](#verilen_teklifler) | tkl_Guid = sip_teklif_uid |
| `sip_projekodu` | [`PROJELER`](08-muhasebe.md#projeler) | pro_kodu = sip_projekodu |

> Sipariş numarası `sip_tip`, `sip_cins`, `sip_evrakno_seri` ve `sip_evrakno_sira` birlikte okunur. Kalan miktar `sip_miktar - sip_teslim_miktar` ile bulunur.

## VERILEN_TEKLIFLER

Müşterilere verilen tekliflerin satırları

**Birincil anahtar:** `tkl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `tkl_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `tkl_RECno` bulunur |
| `tkl_firmano` | int |  | Firma numarası |
| `tkl_subeno` | int |  | Şube numarası |
| `tkl_stok_kod` | nvarchar |  | Stok kodu |
| `tkl_cari_kod` | nvarchar |  | Teklif verilen cari |
| `tkl_evrakno_seri` | nvarchar |  | Evrak serisi |
| `tkl_evrakno_sira` | int |  | Evrak sıra numarası |
| `tkl_evrak_tarihi` | datetime |  | Teklif tarihi |
| `tkl_satirno` | int |  | Satır numarası |
| `tkl_belge_no` | nvarchar |  | Belge numarası |
| `tkl_belge_tarih` | datetime |  | Belge tarihi |
| `tkl_baslangic_tarihi` | datetime |  | Geçerlilik başlangıcı |
| `tkl_Gecerlilik_Sures` | datetime |  | Geçerlilik bitişi |
| `tkl_Brut_fiyat` | float |  | Toplam brüt fiyat |
| `tkl_Birimfiyati` | float |  | Birim fiyat |
| `tkl_miktar` | float |  | Miktar |
| `tkl_Alisfiyati` | float |  | Alış fiyatı |
| `tkl_karorani` | float |  | Kâr oranı |
| `tkl_doviz_cins` | tinyint |  | Döviz cinsi |
| `tkl_doviz_kur` | float |  | Döviz kuru |
| `tkl_alt_doviz_kur` | float |  | Alternatif döviz kuru |
| `tkl_Odeme_Plani` | int |  | Ödeme planı numarası |
| `tkl_Aciklama` | nvarchar |  | Açıklama |
| `tkl_teslim_miktar` | float |  | Siparişe dönüşen veya teslim edilen miktar |
| `tkl_vergi_pntr` | tinyint |  | Verginin sıra numarası |
| `tkl_vergi` | float |  | KDV tutarı |
| `tkl_birim_pntr` | tinyint |  | Birim sırası |
| `tkl_kapat_fl` | - |  | Kapatıldıysa 1 |
| `tkl_iskonto1` | float |  | 1. iskonto tutarı |
| `tkl_iskonto2` | float |  | 2. iskonto tutarı |
| `tkl_iskonto3` | float |  | 3. iskonto tutarı |
| `tkl_iskonto4` | float |  | 4. iskonto tutarı |
| `tkl_iskonto5` | float |  | 5. iskonto tutarı |
| `tkl_iskonto6` | float |  | 6. iskonto tutarı |
| `tkl_durumu` | tinyint |  | Teklifin durumu |
| `tkl_adres_no` | int |  | Adres sıra numarası |
| `tkl_Sorumlu_Kod` | nvarchar |  | Tekliften sorumlu personelin kodu |
| `tkl_fiyat_liste_no` | int |  | Fiyat listesinin sıra numarası |
| `tkl_ProjeKodu` | nvarchar |  | Proje kodu |
| `tkl_cari_sormerk` | nvarchar |  | Cari tarafının sorumluluk merkezi |
| `tkl_stok_sormerk` | nvarchar |  | Stok tarafının sorumluluk merkezi |
| `tkl_harekettipi` | tinyint |  | Satırın türü (stok, hizmet gibi) |
| `tkl_masraf1` | float |  | 1. masraf tutarı |
| `tkl_masraf2` | float |  | 2. masraf tutarı |
| `tkl_masraf3` | float |  | 3. masraf tutarı |
| `tkl_masraf4` | float |  | 4. masraf tutarı |
| `tkl_asgari_miktar` | float |  | En az sipariş miktarı |
| `tkl_teslimat_suresi` | smallint |  | Teslim süresi (gün) |
| `tkl_yetkili_uid` | uniqueidentifier |  | Carinin yetkili kişisinin anahtarı |
| `tkl_paket_kod` | nvarchar |  | Paket kodu |
| `tkl_isk_mas1` | tinyint |  | Birinci iskontonun hesaplama biçimi |
| `tkl_Tevkifat_turu` | tinyint |  | KDV tevkifatı türü |
| `tkl_kapatmanedenkod` | nvarchar |  | Kapatma nedeninin kodu |
| `tkl_OnaylayanKulNo` | smallint |  | Onaylayan kullanıcının numarası |
| `tkl_HareketGrupKodu1` | nvarchar |  | Birinci hareket grup kodu |
| `tkl_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `tkl_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `tkl_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `tkl_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `tkl_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `tkl_stok_kod` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = tkl_stok_kod |
| `tkl_cari_kod` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = tkl_cari_kod |
| `tkl_Sorumlu_Kod` | [`CARI_PERSONEL_TANIMLARI`](01-cari-hesaplar.md#cari_personel_tanimlari) | cari_per_kod = tkl_Sorumlu_Kod |

## PROFORMA_SIPARISLER

Proforma sipariş satırları

**Birincil anahtar:** `pro_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `pro_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `pro_RECno` bulunur |
| `pro_tarihi` | datetime |  | Evrak tarihi |
| `pro_teslim_tarih` | datetime |  | Teslim tarihi |
| `pro_tipi` | tinyint |  | 0 alınan, 1 verilen |
| `pro_cinsi` | tinyint |  | Siparişin cinsi |
| `pro_evrakno_seri` | nvarchar |  | Evrak serisi |
| `pro_evrakno_sira` | int |  | Evrak sıra numarası |
| `pro_satirno` | int |  | Satır numarası |
| `pro_belge_no` | nvarchar |  | Belge numarası |
| `pro_saticikodu` | nvarchar |  | Satıcının kodu |
| `pro_mustkodu` | nvarchar |  | Cari kodu |
| `pro_stokkodu` | nvarchar |  | Stok kodu |
| `pro_bfiyati` | float |  | Birim fiyat |
| `pro_miktar` | float |  | Miktar |
| `pro_tesmiktari` | float |  | Teslim edilen miktar |
| `pro_tutari` | float |  | Tutar |
| `pro_vergi` | float |  | KDV tutarı |
| `pro_aciklama` | nvarchar |  | Açıklama |
| `pro_depono` | int |  | Depo numarası |
| `pro_dovizcinsi` | tinyint |  | Döviz cinsi |
| `pro_dovizkuru` | float |  | Döviz kuru |
| `pro_firmano` | int |  | Firma numarası |
| `pro_subeno` | int |  | Şube numarası |
| `pro_iskonto1` | float |  | 1. iskonto tutarı |
| `pro_iskonto2` | float |  | 2. iskonto tutarı |
| `pro_iskonto3` | float |  | 3. iskonto tutarı |
| `pro_iskonto4` | float |  | 4. iskonto tutarı |
| `pro_iskonto5` | float |  | 5. iskonto tutarı |
| `pro_iskonto6` | float |  | 6. iskonto tutarı |
| `pro_masraf1` | float |  | Birinci masraf tutarı |
| `pro_vergipntr` | tinyint |  | Verginin sıra numarası |
| `pro_opno` | int |  | Ödeme planı numarası veya vade bilgisi |
| `pro_altdovizkuru` | float |  | Alternatif döviz kuru |
| `pro_adresno` | int |  | Sevk adresinin sıra numarası |
| `pro_teslimturu` | nvarchar |  | Teslim türü kodu |
| `pro_kapat` | bit |  | Kapatıldıysa 1 |
| `pro_belge_tarihi` | datetime |  | Belge tarihi |
| `pro_gecerlilik_tarihi` | datetime |  | Geçerlilik tarihi |
| `pro_projekodu` | nvarchar |  | Proje kodu |
| `pro_aciklama2` | nvarchar |  | İkinci açıklama |
| `pro_promosyon_fl` | bit |  | Promosyon satırıysa 1 |
| `pro_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `pro_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `pro_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `pro_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `pro_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `pro_stokkodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = pro_stokkodu |
| `pro_mustkodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = pro_mustkodu |

> `pro_` öneki `PROJELER` tablosuyla ortaktır; iki tabloyu birleştirirken alanların önüne tablo takma adı yazın.

## SATINALMA_TALEPLERI

Bölümlerin satın alma talepleri

**Birincil anahtar:** `stl_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `stl_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `stl_RECno` bulunur |
| `stl_tarihi` | datetime |  | Talep tarihi |
| `stl_teslim_tarihi` | datetime |  | İstenen teslim tarihi |
| `stl_evrak_seri` | nvarchar |  | Evrak serisi |
| `stl_evrak_sira` | int |  | Evrak sıra numarası |
| `stl_satir_no` | int |  | Satır numarası |
| `stl_belge_no` | nvarchar |  | Belge numarası |
| `stl_belge_tarihi` | datetime |  | Belge tarihi |
| `stl_Stok_kodu` | nvarchar |  | Stok kodu |
| `stl_Satici_Kodu` | nvarchar |  | Önerilen satıcının cari kodu |
| `stl_miktari` | float |  | İstenen miktar |
| `stl_teslim_miktari` | float |  | Siparişe dönüşen miktar |
| `stl_aciklama` | nvarchar |  | Açıklama |
| `stl_aciklama2` | nvarchar |  | İkinci açıklama |
| `stl_depo_no` | int |  | Depo numarası |
| `stl_kapat_fl` | bit |  | Kapatıldıysa 1 |
| `stl_projekodu` | nvarchar |  | Proje kodu |
| `stl_birim_pntr` | - |  | Birim sırası |
| `stl_Sor_Merk` | nvarchar |  | Sorumluluk merkezi kodu |
| `stl_talep_eden` | nvarchar |  | Talep edenin kodu |
| `stl_harekettipi` | - |  | Satırın türü (stok, hizmet gibi) |
| `stl_OnaylayanKulNo` | - |  | Onaylayan kullanıcının numarası |
| `stl_firmano` | int |  | Firma numarası |
| `stl_subeno` | int |  | Şube numarası |
| `stl_kapatmanedenkod` | nvarchar |  | Kapatma nedeninin kodu |
| `stl_parti_kodu` | nvarchar |  | Parti kodu |
| `stl_lot_no` | int |  | Lot numarası |
| `stl_cagrilabilir_fl` | - |  | Siparişe çağrılabiliyorsa 1 |
| `stl_HareketGrupKodu1` | nvarchar |  | Birinci hareket grup kodu |
| `stl_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `stl_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `stl_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `stl_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `stl_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `stl_Stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = stl_Stok_kodu |
| `stl_Satici_Kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = stl_Satici_Kodu |

## IADE_TALEPLERI

Müşterilerin iade talepleri

**Birincil anahtar:** `itlp_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `itlp_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `itlp_RECno` bulunur |
| `itlp_tarihi` | datetime |  | Talep tarihi |
| `itlp_evrak_seri` | nvarchar |  | Evrak serisi |
| `itlp_evrak_sira` | int |  | Evrak sıra numarası |
| `itlp_satir_no` | int |  | Satır numarası |
| `itlp_belge_no` | nvarchar |  | Belge numarası |
| `itlp_stok_kodu` | nvarchar |  | Stok kodu |
| `itlp_musteri_kodu` | nvarchar |  | Cari kodu |
| `itlp_miktari` | float |  | İstenen iade miktarı |
| `itlp_aciklama` | nvarchar |  | Açıklama |
| `itlp_depo_no` | int |  | Depo numarası |
| `itlp_firmano` | int |  | Firma numarası |
| `itlp_subeno` | int |  | Şube numarası |
| `itlp_teslim_miktari` | float |  | Teslim alınan iade miktarı |
| `itlp_teslim_tarihi` | datetime |  | Teslim tarihi |
| `itlp_belge_tarihi` | datetime |  | Belge tarihi |
| `itlp_birim_fiyat` | float |  | Birim fiyat |
| `itlp_tutar` | float |  | Tutar |
| `itlp_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `itlp_projekodu` | nvarchar |  | Proje kodu |
| `itlp_kapat_fl` | bit |  | Kapatıldıysa 1 |
| `itlp_kapatmanedenkod` | nvarchar |  | Kapatma nedeninin kodu |
| `itlp_onaylayan_kulno` | smallint |  | Onaylayan kullanıcının numarası |
| `itlp_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `itlp_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `itlp_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `itlp_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `itlp_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `itlp_stok_kodu` | [`STOKLAR`](03-stok-kartlari.md#stoklar) | sto_kod = itlp_stok_kodu |
| `itlp_musteri_kodu` | [`CARI_HESAPLAR`](01-cari-hesaplar.md#cari_hesaplar) | cari_kod = itlp_musteri_kodu |

## EVRAK_ACIKLAMALARI

Evrakların altındaki açıklama satırları ile teslim bilgileri

**Birincil anahtar:** `egk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `egk_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `egk_RECno` bulunur |
| `egk_dosyano` | smallint |  | Açıklamanın ait olduğu tablonun numarası |
| `egk_hareket_tip` | tinyint |  | Evrakın hareket tipi |
| `egk_evr_tip` | tinyint |  | Evrakın türü |
| `egk_evr_seri` | nvarchar |  | Evrak serisi |
| `egk_evr_sira` | int |  | Evrak sıra numarası |
| `egk_evr_ustkod` | nvarchar |  | Evrakın üst kodu |
| `egk_evr_doksayisi` | smallint |  | Evrakın kaç kez basıldığı |
| `egk_evracik1` | nvarchar |  | 1. açıklama satırı |
| `egk_evracik2` | nvarchar |  | 2. açıklama satırı |
| `egk_evracik3` | nvarchar |  | 3. açıklama satırı |
| `egk_evracik4` | nvarchar |  | 4. açıklama satırı |
| `egk_evracik5` | nvarchar |  | 5. açıklama satırı |
| `egk_evracik6` | nvarchar |  | 6. açıklama satırı |
| `egk_evracik7` | nvarchar |  | 7. açıklama satırı |
| `egk_evracik8` | nvarchar |  | 8. açıklama satırı |
| `egk_evracik9` | nvarchar |  | 9. açıklama satırı |
| `egk_evracik10` | nvarchar |  | 10. açıklama satırı |
| `egk_kargokodu` | nvarchar |  | Kargo firmasının kodu |
| `egk_kargono` | nvarchar |  | Kargo takip numarası |
| `egk_tesaltarihi` | datetime |  | Teslim alma tarihi |
| `egk_tesalkisi` | nvarchar |  | Teslim alan kişi |
| `egk_emailsayisi` | smallint |  | Evrakın kaç kez e-postayla gönderildiği |
| `egk_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `egk_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `egk_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `egk_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `egk_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

> Hangi evrakın açıklaması olduğu tablo numarası, tip, seri ve sıra birlikte eşleştirilerek bulunur. Örneğin stok hareketi için `egk_dosyano = 16`, cari hareket için 51, sipariş için 21 kullanılır.

## TESLIM_TURLERI

Teslim şekli tanımları

**Birincil anahtar:** `tslt_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `tslt_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `tslt_kod` | nvarchar |  | Teslim türü kodu |
| `tslt_ismi` | nvarchar |  | Teslim türünün adı |
| `tslt_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `tslt_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `tslt_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `tslt_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `tslt_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |
