# Cari Hesaplar Modülü

[← Ana sayfa](../README.md) · 11 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`CARI_HESAPLAR`](#cari_hesaplar) | Cari hesap kartları: müşteri, satıcı ve diğer cariler | 148 |
| [`CARI_HESAP_ADRESLERI`](#cari_hesap_adresleri) | Carilerin fatura, sevk ve diğer adresleri; bir carinin birden çok adresi olabilir | 36 |
| [`CARI_HESAP_YETKILILERI`](#cari_hesap_yetkilileri) | Carilerin yetkili kişileri ve iletişim bilgileri | 27 |
| [`CARI_PERSONEL_TANIMLARI`](#cari_personel_tanimlari) | Satış temsilcisi, satın almacı ve benzeri cari personel kartları | 43 |
| [`CARI_HESAP_GRUPLARI`](#cari_hesap_gruplari) | Cari grup tanımları | 8 |
| [`CARI_HESAP_BOLGELERI`](#cari_hesap_bolgeleri) | Cari bölge tanımları | 2 |
| [`CARI_HESAP_TEMINATLARI`](#cari_hesap_teminatlari) | Carilerden alınan veya verilen teminatlar | 11 |
| [`ADAY_CARI_HESAPLAR`](#aday_cari_hesaplar) | Henüz cari kart açılmamış aday müşteriler | 31 |
| [`CARI_HESAP_SOZLESMELERI`](#cari_hesap_sozlesmeleri) | Carilerle yapılan sözleşmeler | 12 |
| [`CARI_HESAP_TASIT_PLAKALARI`](#cari_hesap_tasit_plakalari) | Carilere ait araç plakaları | 9 |
| [`CARI_MUSTAHSIL_TANIMLARI`](#cari_mustahsil_tanimlari) | Müstahsil (üretici) carilerin ek bilgileri | 32 |

## CARI_HESAPLAR

Cari hesap kartları: müşteri, satıcı ve diğer cariler

**Birincil anahtar:** `cari_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cari_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `cari_RECno` bulunur |
| `cari_kod` | nvarchar |  | Cari kodu; hareket, sipariş ve adres tabloları bu kodla bağlanır |
| `cari_unvan1` | nvarchar |  | Ünvanın ilk satırı |
| `cari_unvan2` | nvarchar |  | Ünvanın ikinci satırı |
| `cari_hareket_tipi` | tinyint |  | Carinin hareket görme biçimi (alış, satış veya yalnızca para hareketi) * |
| `cari_baglanti_tipi` | tinyint |  | Cari ile ilişkinin türü: 0 müşteri, 1 satıcı |
| `cari_stok_alim_cinsi` | tinyint |  | Bu cariden yapılan alışların varsayılan cinsi |
| `cari_stok_satim_cinsi` | tinyint |  | Bu cariye yapılan satışların varsayılan cinsi |
| `cari_muh_kod` | nvarchar |  | Birinci döviz için muhasebe hesap kodu |
| `cari_muh_kod1` | nvarchar |  | İkinci döviz için muhasebe hesap kodu |
| `cari_muh_kod2` | nvarchar |  | Üçüncü döviz için muhasebe hesap kodu |
| `cari_doviz_cinsi` | tinyint |  | Carinin birinci (ana) döviz cinsi; 0 genellikle TL |
| `cari_doviz_cinsi1` | tinyint |  | Carinin ikinci döviz cinsi |
| `cari_doviz_cinsi2` | tinyint |  | Carinin üçüncü döviz cinsi |
| `cari_vade_fark_yuz` | float |  | Birinci döviz için aylık vade farkı yüzdesi |
| `cari_vade_fark_yuz1` | float |  | İkinci döviz için vade farkı yüzdesi |
| `cari_vade_fark_yuz2` | float |  | Üçüncü döviz için vade farkı yüzdesi |
| `cari_KurHesapSekli` | tinyint |  | Belgelerde kullanılacak kurun türü (alış, satış, efektif) * |
| `cari_vdaire_adi` | nvarchar |  | Vergi dairesinin adı |
| `cari_vdaire_no` | nvarchar |  | Vergi numarası |
| `cari_sicil_no` | nvarchar |  | Ticaret sicil numarası |
| `cari_VergiKimlikNo` | nvarchar |  | Vergi kimlik numarası alanı; birçok kurulumda vergi numarası cari_vdaire_no alanında tutulur |
| `cari_satis_fk` | int |  | Cariye uygulanacak satış fiyat listesinin sıra numarası |
| `cari_odeme_cinsi` | tinyint |  | Carinin olağan ödeme cinsi |
| `cari_odeme_gunu` | tinyint |  | Carinin ödeme yaptığı gün |
| `cari_odemeplan_no` | int |  | Varsayılan ödeme planının numarası |
| `cari_opsiyon_gun` | int |  | Vadeye eklenen tolerans günü |
| `cari_fatura_adres_no` | int |  | Fatura adresinin sıra numarası |
| `cari_sevk_adres_no` | int |  | Sevk adresinin sıra numarası |
| `cari_banka_tcmb_kod1` | nvarchar |  | 1. bankanın kodu |
| `cari_banka_tcmb_kod2` | nvarchar |  | 2. bankanın kodu |
| `cari_banka_tcmb_kod3` | nvarchar |  | 3. bankanın kodu |
| `cari_banka_tcmb_kod4` | nvarchar |  | 4. bankanın kodu |
| `cari_banka_tcmb_kod5` | nvarchar |  | 5. bankanın kodu |
| `cari_banka_tcmb_kod6` | nvarchar |  | 6. bankanın kodu |
| `cari_banka_tcmb_kod7` | nvarchar |  | 7. bankanın kodu |
| `cari_banka_tcmb_kod8` | nvarchar |  | 8. bankanın kodu |
| `cari_banka_tcmb_kod9` | nvarchar |  | 9. bankanın kodu |
| `cari_banka_tcmb_kod10` | nvarchar |  | 10. bankanın kodu |
| `cari_banka_tcmb_subekod1` | nvarchar |  | 1. banka şubesinin kodu |
| `cari_banka_tcmb_subekod2` | nvarchar |  | 2. banka şubesinin kodu |
| `cari_banka_tcmb_subekod3` | nvarchar |  | 3. banka şubesinin kodu |
| `cari_banka_hesapno1` | nvarchar |  | 1. bankadaki hesap numarası veya IBAN |
| `cari_banka_hesapno2` | nvarchar |  | 2. bankadaki hesap numarası veya IBAN |
| `cari_banka_hesapno3` | nvarchar |  | 3. bankadaki hesap numarası veya IBAN |
| `cari_banka_hesapno4` | nvarchar |  | 4. bankadaki hesap numarası veya IBAN |
| `cari_banka_hesapno5` | nvarchar |  | 5. bankadaki hesap numarası veya IBAN |
| `cari_banka_hesapno6` | nvarchar |  | 6. bankadaki hesap numarası veya IBAN |
| `cari_banka_hesapno7` | nvarchar |  | 7. bankadaki hesap numarası veya IBAN |
| `cari_banka_hesapno8` | nvarchar |  | 8. bankadaki hesap numarası veya IBAN |
| `cari_banka_hesapno9` | nvarchar |  | 9. bankadaki hesap numarası veya IBAN |
| `cari_banka_hesapno10` | nvarchar |  | 10. bankadaki hesap numarası veya IBAN |
| `cari_banka_swiftkodu1` | nvarchar |  | 1. bankanın SWIFT kodu |
| `cari_banka_swiftkodu2` | nvarchar |  | 2. bankanın SWIFT kodu |
| `cari_banka_swiftkodu3` | nvarchar |  | 3. bankanın SWIFT kodu |
| `cari_Ana_cari_kodu` | nvarchar |  | Bağlı olduğu ana carinin kodu (şube veya bayi yapıları için) |
| `cari_satis_isk_kod` | nvarchar |  | Carinin satış iskonto grubu kodu |
| `cari_sektor_kodu` | nvarchar |  | Sektör kodu |
| `cari_bolge_kodu` | nvarchar |  | Bölge kodu |
| `cari_grup_kodu` | nvarchar |  | Cari grup kodu |
| `cari_temsilci_kodu` | nvarchar |  | Cariyle ilgilenen satış temsilcisinin kodu |
| `cari_muhartikeli` | nvarchar |  | Muhasebe artikel kodu |
| `cari_firma_acik_kapal` | bit |  | Firma kapanmışsa 1 |
| `cari_cari_kilitli_flg` | bit |  | Cari işleme kapatılmışsa 1 |
| `cari_efatura_fl` | bit |  | Cari e-fatura kullanıcısıysa 1 |
| `cari_def_efatura_cinsi` | tinyint |  | Cariye kesilen e-faturanın varsayılan türü |
| `cari_efatura_xslt_dosya` | nvarchar |  | Cariye özel e-fatura görünüm dosyası |
| `cari_wwwadresi` | nvarchar |  | Web sitesi |
| `cari_EMail` | nvarchar |  | E-posta adresi |
| `cari_CepTel` | nvarchar |  | Cep telefonu |
| `cari_VarsayilanGirisDepo` | int |  | Alışlarda önerilen giriş deposu |
| `cari_VarsayilanCikisDepo` | int |  | Satışlarda önerilen çıkış deposu |
| `cari_TeslimSuresi` | smallint |  | Teslim süresi (gün) |
| `cari_kaydagiristarihi` | datetime |  | Carinin kayda alındığı tarih |
| `cari_kampanyakodu` | nvarchar |  | Carinin dahil olduğu kampanya |
| `cari_KrediRiskTakibiVar_flg` | bit |  | Kredi riski izleniyorsa 1 |
| `cari_ufrs_fark_muh_kod` | nvarchar |  | UFRS farkının izlendiği muhasebe hesabı |
| `cari_odeme_sekli` | tinyint |  | Ödeme şekli |
| `cari_RECno` | int |  | Kaydın satır numarası (yalnızca v15) |
| `cari_special1` | nvarchar |  | Birinci özel alan; entegrasyonlar işaret koymak için kullanır |
| `cari_special2` | nvarchar |  | İkinci özel alan |
| `cari_special3` | nvarchar |  | Üçüncü özel alan |
| `cari_banka_tcmb_subekod4` | nvarchar |  | 4. banka şubesinin kodu |
| `cari_banka_tcmb_subekod5` | nvarchar |  | 5. banka şubesinin kodu |
| `cari_banka_tcmb_subekod6` | nvarchar |  | 6. banka şubesinin kodu |
| `cari_banka_tcmb_subekod7` | nvarchar |  | 7. banka şubesinin kodu |
| `cari_banka_tcmb_subekod8` | nvarchar |  | 8. banka şubesinin kodu |
| `cari_banka_tcmb_subekod9` | nvarchar |  | 9. banka şubesinin kodu |
| `cari_banka_tcmb_subekod10` | nvarchar |  | 10. banka şubesinin kodu |
| `cari_banka_tcmb_ilkod1` | nvarchar |  | 1. banka şubesinin il kodu |
| `cari_banka_tcmb_ilkod2` | nvarchar |  | 2. banka şubesinin il kodu |
| `cari_banka_tcmb_ilkod3` | nvarchar |  | 3. banka şubesinin il kodu |
| `cari_banka_tcmb_ilkod4` | nvarchar |  | 4. banka şubesinin il kodu |
| `cari_banka_tcmb_ilkod5` | nvarchar |  | 5. banka şubesinin il kodu |
| `cari_banka_tcmb_ilkod6` | nvarchar |  | 6. banka şubesinin il kodu |
| `cari_banka_tcmb_ilkod7` | nvarchar |  | 7. banka şubesinin il kodu |
| `cari_banka_tcmb_ilkod8` | nvarchar |  | 8. banka şubesinin il kodu |
| `cari_banka_tcmb_ilkod9` | nvarchar |  | 9. banka şubesinin il kodu |
| `cari_banka_tcmb_ilkod10` | nvarchar |  | 10. banka şubesinin il kodu |
| `cari_banka_swiftkodu4` | nvarchar |  | 4. bankanın SWIFT kodu |
| `cari_banka_swiftkodu5` | nvarchar |  | 5. bankanın SWIFT kodu |
| `cari_banka_swiftkodu6` | nvarchar |  | 6. bankanın SWIFT kodu |
| `cari_banka_swiftkodu7` | nvarchar |  | 7. bankanın SWIFT kodu |
| `cari_banka_swiftkodu8` | nvarchar |  | 8. bankanın SWIFT kodu |
| `cari_banka_swiftkodu9` | nvarchar |  | 9. bankanın SWIFT kodu |
| `cari_banka_swiftkodu10` | nvarchar |  | 10. bankanın SWIFT kodu |
| `cari_EftHesapNum` | tinyint |  | EFT ve havalede kullanılacak banka hesabının sırası |
| `cari_cariodemetercihi` | tinyint |  | Carinin ödeme tercihi (nakit, çek, senet, havale gibi) * |
| `cari_BUV_tabi_fl` | bit |  | BUV işaretlenmişse 1 * |
| `cari_etiket_bas_fl` | bit |  | Adres etiketi basılacaksa 1 |
| `cari_Detay_incele_flg` | bit |  | Carinin ayrıntılı izlenip izlenmeyeceği * |
| `cari_POS_ongpesyuzde` | float |  | Taksitli satışta öngörülen peşinat yüzdesi |
| `cari_POS_ongtaksayi` | float |  | Taksitli satışta öngörülen taksit sayısı |
| `cari_POS_ongIskOran` | float |  | Satış noktasında öngörülen iskonto oranı |
| `cari_KabEdFCekTutar` | float |  | Kabul edilecek firma çeki tutarı |
| `cari_hal_caritip` | tinyint |  | Hal işlemlerinde carinin türü |
| `cari_HalKomYuzdesi` | float |  | Hal komisyonu yüzdesi |
| `cari_Portal_Enabled` | bit |  | Carinin internet portalını kullanıp kullanamayacağı |
| `cari_Portal_PW` | nvarchar |  | Portal şifresi; raporlara alınmamalıdır |
| `cari_BagliOrtaklisa_Firma` | int |  | Cari bağlı ortaklıksa ilgili firmanın numarası |
| `cari_b_bakiye_degerlendirilmesin_fl` | bit |  | Borç bakiyesi değerlemeye alınmıyorsa 1 |
| `cari_a_bakiye_degerlendirilmesin_fl` | bit |  | Alacak bakiyesi değerlemeye alınmıyorsa 1 |
| `cari_b_irsbakiye_degerlendirilmesin_fl` | bit |  | İrsaliye borç bakiyesi değerlemeye alınmıyorsa 1 |
| `cari_a_irsbakiye_degerlendirilmesin_fl` | bit |  | İrsaliye alacak bakiyesi değerlemeye alınmıyorsa 1 |
| `cari_b_sipbakiye_degerlendirilmesin_fl` | bit |  | Sipariş borç bakiyesi değerlemeye alınmıyorsa 1 |
| `cari_a_sipbakiye_degerlendirilmesin_fl` | bit |  | Sipariş alacak bakiyesi değerlemeye alınmıyorsa 1 |
| `cari_ufrs_fark_muh_kod1` | nvarchar |  | İkinci döviz için UFRS farkı muhasebe hesabı |
| `cari_ufrs_fark_muh_kod2` | nvarchar |  | Üçüncü döviz için UFRS farkı muhasebe hesabı |
| `cari_TeminatMekAlacakMuhKodu` | nvarchar |  | Teminat mektubunun alacak muhasebe hesabı |
| `cari_TeminatMekAlacakMuhKodu1` | nvarchar |  | Teminat mektubunun ikinci dövizdeki alacak hesabı |
| `cari_TeminatMekAlacakMuhKodu2` | nvarchar |  | Teminat mektubunun üçüncü dövizdeki alacak hesabı |
| `cari_TeminatMekBorcMuhKodu` | nvarchar |  | Teminat mektubunun borç muhasebe hesabı |
| `cari_TeminatMekBorcMuhKodu1` | nvarchar |  | Teminat mektubunun ikinci dövizdeki borç hesabı |
| `cari_TeminatMekBorcMuhKodu2` | nvarchar |  | Teminat mektubunun üçüncü dövizdeki borç hesabı |
| `cari_VerilenDepozitoTeminatMuhKodu` | nvarchar |  | Verilen depozito ve teminatların muhasebe hesabı |
| `cari_VerilenDepozitoTeminatMuhKodu1` | nvarchar |  | Verilen depozitonun ikinci dövizdeki hesabı |
| `cari_VerilenDepozitoTeminatMuhKodu2` | nvarchar |  | Verilen depozitonun üçüncü dövizdeki hesabı |
| `cari_AlinanDepozitoTeminatMuhKodu` | nvarchar |  | Alınan depozito ve teminatların muhasebe hesabı |
| `cari_AlinanDepozitoTeminatMuhKodu1` | nvarchar |  | Alınan depozitonun ikinci dövizdeki hesabı |
| `cari_AlinanDepozitoTeminatMuhKodu2` | nvarchar |  | Alınan depozitonun üçüncü dövizdeki hesabı |
| `cari_otv_tevkifatina_tabii_fl` | bit |  | Cari ÖTV tevkifatına tabiyse 1 |
| `cari_AvmBilgileri1KiraKodu` | nvarchar |  | AVM kiracısının birinci kira kodu; alan 10'a kadar yinelenir |
| `cari_AvmBilgileri1TebligatSekli` | tinyint |  | AVM kiracısına birinci tebligat şekli; alan 10'a kadar yinelenir |
| `cari_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `cari_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `cari_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `cari_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `cari_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cari_muh_kod` | [`MUHASEBE_HESAP_PLANI`](08-muhasebe.md#muhasebe_hesap_plani) | muh_hesap_kod = cari_muh_kod |
| `cari_odemeplan_no` | [`ODEME_PLANLARI`](02-cari-hareketler.md#odeme_planlari) | odp_no = cari_odemeplan_no |
| `cari_satis_fk` | [`STOK_SATIS_FIYAT_LISTE_TANIMLARI`](05-fiyat-ve-kosullar.md#stok_satis_fiyat_liste_tanimlari) | sfl_sirano = cari_satis_fk |
| `cari_grup_kodu` | [`CARI_HESAP_GRUPLARI`](#cari_hesap_gruplari) | crg_kod = cari_grup_kodu |
| `cari_bolge_kodu` | [`CARI_HESAP_BOLGELERI`](#cari_hesap_bolgeleri) | bol_kod = cari_bolge_kodu |
| `cari_sektor_kodu` | [`STOK_SEKTORLERI`](03-stok-kartlari.md#stok_sektorleri) | sktr_kod = cari_sektor_kodu |
| `cari_temsilci_kodu` | [`CARI_PERSONEL_TANIMLARI`](#cari_personel_tanimlari) | cari_per_kod = cari_temsilci_kodu |
| `cari_Ana_cari_kodu` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = cari_Ana_cari_kodu |

> Bakiye kartta tutulmaz. `CARI_HESAP_HAREKETLERI` toplanarak bulunur.

## CARI_HESAP_ADRESLERI

Carilerin fatura, sevk ve diğer adresleri; bir carinin birden çok adresi olabilir

**Birincil anahtar:** `adr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `adr_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `adr_RECno` bulunur |
| `adr_cari_kod` | nvarchar |  | Adresin ait olduğu cari |
| `adr_adres_no` | int |  | Cari içindeki adres sıra numarası |
| `adr_aprint_fl` | bit |  | Adres etiketi basılacaksa 1 |
| `adr_cadde` | nvarchar |  | Cadde |
| `adr_mahalle` | nvarchar |  | Mahalle |
| `adr_sokak` | nvarchar |  | Sokak |
| `adr_Semt` | nvarchar |  | Semt |
| `adr_Apt_No` | nvarchar |  | Apartman numarası |
| `adr_Daire_No` | nvarchar |  | Daire numarası |
| `adr_posta_kodu` | nvarchar |  | Posta kodu |
| `adr_ilce` | nvarchar |  | İlçe |
| `adr_il` | nvarchar |  | İl |
| `adr_ulke` | nvarchar |  | Ülke |
| `adr_Adres_kodu` | nvarchar |  | Adres kodu |
| `adr_tel_ulke_kodu` | nvarchar |  | Telefon ülke kodu |
| `adr_tel_bolge_kodu` | nvarchar |  | Telefon alan kodu |
| `adr_tel_no1` | nvarchar |  | Birinci telefon numarası |
| `adr_tel_no2` | nvarchar |  | İkinci telefon numarası |
| `adr_tel_faxno` | nvarchar |  | Faks numarası |
| `adr_tel_modem` | nvarchar |  | Modem telefonu |
| `adr_yon_kodu` | nvarchar |  | Adrese giden rota veya yön kodu |
| `adr_uzaklik_kodu` | smallint |  | Uzaklık bilgisi |
| `adr_temsilci_kodu` | nvarchar |  | Bu adrese bakan temsilcinin kodu |
| `adr_ziyarethaftasi` | tinyint |  | Ziyaretin yapılacağı hafta |
| `adr_ziyaretgunu` | float |  | Ziyaret günü |
| `adr_gps_enlem` | float |  | Adresin enlemi |
| `adr_gps_boylam` | float |  | Adresin boylamı |
| `adr_efatura_alias` | nvarchar |  | Bu adresin e-fatura posta kutusu etiketi |
| `adr_eirsaliye_alias` | nvarchar |  | Bu adresin e-irsaliye posta kutusu etiketi |
| `adr_ozel_not` | nvarchar |  | Adrese ait özel not |
| `adr_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `adr_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `adr_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `adr_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `adr_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `adr_cari_kod` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = adr_cari_kod |
| `adr_temsilci_kodu` | [`CARI_PERSONEL_TANIMLARI`](#cari_personel_tanimlari) | cari_per_kod = adr_temsilci_kodu |

> Fatura adresi için `adr_adres_no = cari_fatura_adres_no`, sevk adresi için `cari_sevk_adres_no` kullanılır.

## CARI_HESAP_YETKILILERI

Carilerin yetkili kişileri ve iletişim bilgileri

**Birincil anahtar:** `mye_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `mye_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `mye_RECno` bulunur |
| `mye_cari_kod` | nvarchar |  | Yetkilinin bağlı olduğu cari |
| `mye_adres_no` | int |  | Yetkilinin bulunduğu adresin sıra numarası |
| `mye_isim` | nvarchar |  | Adı |
| `mye_soyisim` | nvarchar |  | Soyadı |
| `mye_dogum_tarihi` | datetime |  | Doğum tarihi |
| `mye_evlilik_tarihi` | datetime |  | Evlilik tarihi |
| `mye_is_telno` | nvarchar |  | İş telefonu |
| `mye_dahili_telno` | nvarchar |  | Dahili telefon numarası |
| `mye_email_adres` | nvarchar |  | E-posta adresi |
| `mye_cep_telno` | nvarchar |  | Cep telefonu |
| `mye_ev_telno` | nvarchar |  | Ev telefonu |
| `mye_KEP_adresi` | nvarchar |  | Kayıtlı elektronik posta (KEP) adresi |
| `mye_unvan` | tinyint |  | Ünvan bilgisi, kod olarak * |
| `mye_tc_kimlikno` | nvarchar |  | T.C. kimlik numarası; kişisel veridir |
| `mye_dogum_yeri` | nvarchar |  | Doğum yeri |
| `mye_hitap` | tinyint |  | Hitap şekli * |
| `mye_vergi_dairesi` | nvarchar |  | Vergi dairesi |
| `mye_vergi_kimlikno` | nvarchar |  | Vergi kimlik numarası |
| `mye_mutabakat_yetkilisi_fl` | bit |  | Mutabakat yetkilisiyse 1 |
| `mye_sosyal_linkedin` | nvarchar |  | LinkedIn adresi |
| `mye_sosyal_webadresi` | nvarchar |  | Web adresi |
| `mye_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `mye_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `mye_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `mye_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `mye_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `mye_cari_kod` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = mye_cari_kod |

## CARI_PERSONEL_TANIMLARI

Satış temsilcisi, satın almacı ve benzeri cari personel kartları

**Birincil anahtar:** `cari_per_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `cari_per_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `cari_per_RECno` bulunur |
| `cari_per_kod` | nvarchar |  | Personel kodu; satıcı ve temsilci alanları bu kodu gösterir |
| `cari_per_adi` | nvarchar |  | Adı |
| `cari_per_soyadi` | nvarchar |  | Soyadı |
| `cari_per_tip` | tinyint |  | Personelin türü (satıcı, satın almacı, tahsildar gibi) |
| `cari_per_doviz_cinsi` | tinyint |  | Döviz cinsi |
| `cari_per_muhkod0` | nvarchar |  | 0. muhasebe hesap kodu |
| `cari_per_muhkod1` | nvarchar |  | 1. muhasebe hesap kodu |
| `cari_per_muhkod2` | nvarchar |  | 2. muhasebe hesap kodu |
| `cari_per_muhkod3` | nvarchar |  | 3. muhasebe hesap kodu |
| `cari_per_muhkod4` | nvarchar |  | 4. muhasebe hesap kodu |
| `cari_per_banka_tcmb_kod` | nvarchar |  | Banka kodu |
| `cari_per_banka_tcmb_subekod` | nvarchar |  | Banka şube kodu |
| `cari_per_banka_hesapno` | nvarchar |  | Banka hesap numarası |
| `cari_per_prim_adet` | float |  | Prim hesabında adet ölçütü |
| `cari_per_prim_yuzde` | float |  | Prim yüzdesi |
| `cari_per_prim_carpani` | float |  | Prim çarpanı |
| `cari_per_basmprimcirotav1` | float |  | Birinci basamak prim cirosu |
| `cari_per_basmprimyuz1` | float |  | Birinci basamak prim yüzdesi |
| `cari_per_basmprimcirotav2` | float |  | İkinci basamak prim cirosu |
| `cari_per_basmprimyuz2` | float |  | İkinci basamak prim yüzdesi |
| `cari_per_kasiyerkodu` | nvarchar |  | Kasiyer kodu |
| `cari_per_kasiyersifresi` | nvarchar |  | Kasiyer şifresi; raporlara alınmamalıdır |
| `cari_per_kasiyerAmiri` | nvarchar |  | Bağlı olduğu kasa amiri |
| `cari_per_userno` | int |  | Eşleştirildiği program kullanıcısının numarası |
| `cari_per_depono` | int |  | Bağlı olduğu depo |
| `cari_per_cepno` | nvarchar |  | Cep telefonu |
| `cari_per_mail` | nvarchar |  | E-posta adresi |
| `cari_per_TcKimlikNo` | nvarchar |  | T.C. kimlik numarası; kişisel veridir |
| `cari_per_basmprimcirotav3` | float |  | 3. basamak prim cirosu |
| `cari_per_basmprimcirotav4` | float |  | 4. basamak prim cirosu |
| `cari_per_basmprimcirotav5` | float |  | 5. basamak prim cirosu |
| `cari_per_basmprimyuz3` | float |  | 3. basamak prim yüzdesi |
| `cari_per_basmprimyuz4` | float |  | 4. basamak prim yüzdesi |
| `cari_per_basmprimyuz5` | float |  | 5. basamak prim yüzdesi |
| `cari_per_banka_swiftkodu` | nvarchar |  | Bankanın SWIFT kodu |
| `cari_per_banka_tcmb_ilkod` | nvarchar |  | Banka şubesinin il kodu |
| `cari_per_kasiyerfirmaid` | nvarchar |  | Kasiyerin firma içi numarası |
| `cari_per_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `cari_per_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `cari_per_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `cari_per_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `cari_per_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cari_per_userno` | [`KULLANICILAR`](14-genel-tanimlar.md#kullanicilar) | User_no = cari_per_userno |
| `cari_per_depono` | [`DEPOLAR`](04-stok-hareketleri-ve-depo.md#depolar) | dep_no = cari_per_depono |

> Bu tablo bordro personeli değildir. Bordro kartları `PERSONELLER` tablosundadır.

## CARI_HESAP_GRUPLARI

Cari grup tanımları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `crg_kod` | nvarchar |  | Grup kodu |
| `crg_isim` | nvarchar |  | Grup adı |
| `crg_muhasebe_kodu` | nvarchar |  | Gruba ait muhasebe kodu |
| `crg_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `crg_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `crg_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `crg_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `crg_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

## CARI_HESAP_BOLGELERI

Cari bölge tanımları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `bol_kod` | nvarchar |  | Bölge kodu |
| `bol_ismi` | nvarchar |  | Bölge adı |

## CARI_HESAP_TEMINATLARI

Carilerden alınan veya verilen teminatlar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ct_carikodu` | nvarchar |  | Teminatın ait olduğu cari |
| `ct_tutari` | float |  | Teminat tutarı |
| `ct_vade` | datetime |  | Teminatın geçerlilik bitişi |
| `ct_DovizCinsi` | tinyint |  | Teminatın döviz cinsi |
| `ct_icerigi` | tinyint |  | Teminatın türü * |
| `ct_GirisTarihi` | datetime |  | Teminatın giriş tarihi |
| `ct_GecerliFirma` | int |  | Teminatın geçerli olduğu firma |
| `ct_srmrkkodu` | nvarchar |  | Sorumluluk merkezi kodu |
| `ct_bgevrakno_seri` | nvarchar |  | Bağlı evrakın serisi |
| `ct_bgevrakno_sira` | int |  | Bağlı evrakın sıra numarası |
| `ct_iptal` | bit |  | Kayıt iptal edildiyse 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ct_carikodu` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = ct_carikodu |

## ADAY_CARI_HESAPLAR

Henüz cari kart açılmamış aday müşteriler

**Birincil anahtar:** `adaycr_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `adaycr_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası); v15'te yerine `adaycr_RECno` bulunur |
| `adaycr_kod` | nvarchar |  | Aday cari kodu |
| `adaycr_unvan1` | nvarchar |  | Ünvanın ilk satırı |
| `adaycr_unvan2` | nvarchar |  | Ünvanın ikinci satırı |
| `adaycr_adr1_cadde` | nvarchar |  | Cadde |
| `adaycr_adr1_mahalle` | nvarchar |  | Mahalle |
| `adaycr_adr1_sokak` | nvarchar |  | Sokak |
| `adaycr_adr1_Semt` | nvarchar |  | Semt |
| `adaycr_adr1_ilce` | nvarchar |  | İlçe |
| `adaycr_adr1_il` | nvarchar |  | İl |
| `adaycr_adr1_ulke` | nvarchar |  | Ülke |
| `adaycr_adr1_posta_kodu` | nvarchar |  | Posta kodu |
| `adaycr_sektor_kodu` | nvarchar |  | Sektör kodu |
| `adaycr_bolge_kodu` | nvarchar |  | Bölge kodu |
| `adaycr_grup_kodu` | nvarchar |  | Grup kodu |
| `adaycr_temsilci_kodu` | nvarchar |  | İlgilenen temsilcinin kodu |
| `adaycr_wwwadresi` | nvarchar |  | Web sitesi |
| `adaycr_EMail` | nvarchar |  | E-posta adresi |
| `adaycr_adr1_tel_no1` | nvarchar |  | Birinci telefon numarası |
| `adaycr_adr1_Apt_No` | nvarchar |  | Birinci adresin apartman numarası |
| `adaycr_adr1_Daire_No` | nvarchar |  | Birinci adresin daire numarası |
| `adaycr_adr2_cadde` | nvarchar |  | İkinci adresin caddesi |
| `adaycr_adr2_ilce` | nvarchar |  | İkinci adresin ilçesi |
| `adaycr_adr2_il` | nvarchar |  | İkinci adresin ili |
| `adaycr_adr2_tel_no1` | nvarchar |  | İkinci adresin telefonu |
| `adaycr_yetkili1_isim` | nvarchar |  | Birinci yetkilinin adı |
| `adaycr_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `adaycr_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `adaycr_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `adaycr_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `adaycr_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `adaycr_temsilci_kodu` | [`CARI_PERSONEL_TANIMLARI`](#cari_personel_tanimlari) | cari_per_kod = adaycr_temsilci_kodu |
| `adaycr_grup_kodu` | [`CARI_HESAP_GRUPLARI`](#cari_hesap_gruplari) | crg_kod = adaycr_grup_kodu |
| `adaycr_bolge_kodu` | [`CARI_HESAP_BOLGELERI`](#cari_hesap_bolgeleri) | bol_kod = adaycr_bolge_kodu |

## CARI_HESAP_SOZLESMELERI

Carilerle yapılan sözleşmeler

**Birincil anahtar:** `csoz_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `csoz_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `csoz_sozlesmekodu` | nvarchar |  | Sözleşme kodu |
| `csoz_sozlesmeaciklamasi` | nvarchar |  | Sözleşmenin açıklaması |
| `csoz_baglicarikod` | nvarchar |  | Sözleşmenin bağlı olduğu cari |
| `csoz_sozlesmebaslamatarihi` | datetime |  | Sözleşmenin başlangıç tarihi |
| `csoz_sozlesmebitistarihi` | datetime |  | Sözleşmenin bitiş tarihi |
| `csoz_sozlesmeuygulama` | tinyint |  | Sözleşmenin uygulama şekli * |
| `csoz_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `csoz_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `csoz_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `csoz_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `csoz_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `csoz_baglicarikod` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = csoz_baglicarikod |

## CARI_HESAP_TASIT_PLAKALARI

Carilere ait araç plakaları

**Birincil anahtar:** `plk_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `plk_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `plk_kod` | nvarchar |  | Plaka |
| `plk_arac` | nvarchar |  | Aracın tanımı |
| `plk_musterikodu` | nvarchar |  | Aracın ait olduğu cari |
| `plk_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `plk_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `plk_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `plk_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `plk_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `plk_musterikodu` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = plk_musterikodu |

## CARI_MUSTAHSIL_TANIMLARI

Müstahsil (üretici) carilerin ek bilgileri

**Birincil anahtar:** `Cm_Guid`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Cm_Guid` | uniqueidentifier |  | Kaydın anahtarı (v16 ve sonrası) |
| `Cm_carikodu` | nvarchar |  | Müstahsilin cari kodu |
| `Cm_Bagkurlu` | bit |  | Müstahsil Bağ-Kur'luysa 1 |
| `Cm_BagkurBasTar` | datetime |  | Bağ-Kur başlangıç tarihi |
| `Cm_BagkurBitTar` | datetime |  | Bağ-Kur bitiş tarihi |
| `Cm_BagkurNo` | nvarchar |  | Bağ-Kur numarası |
| `Cm_BabaAdi` | nvarchar |  | Baba adı |
| `Cm_DogumYer` | nvarchar |  | Doğum yeri |
| `Cm_DogumTar` | datetime |  | Doğum tarihi |
| `Cm_SosGuvDurumu` | nvarchar |  | Sosyal güvenlik durumu |
| `Cm_Donum` | float |  | Ekili arazinin dönüm olarak büyüklüğü * |
| `Cm_CuzdanNo` | nvarchar |  | Müstahsil cüzdanının numarası * |
| `Cm_FabrikaKodu` | nvarchar |  | Fabrika kodu |
| `Cm_FabrikaAdi` | nvarchar |  | Fabrika adı |
| `Cm_RuhsatNo` | nvarchar |  | Ruhsat numarası |
| `Cm_BelgeNo` | nvarchar |  | Belge numarası |
| `Cm_GecerlilikTarihi` | datetime |  | Belgenin geçerlilik tarihi |
| `Cm_ZiraatOdasi` | nvarchar |  | Bağlı olduğu ziraat odası |
| `Cm_TCKimlikNo` | nvarchar |  | T.C. kimlik numarası |
| `Cm_Kooperatif` | nvarchar |  | Üyesi olduğu kooperatif |
| `Cm_UrunBirligi` | nvarchar |  | Üyesi olduğu ürün birliği |
| `Cm_HastaliktanAriBelgesi` | bit |  | Hastalıktan ari işletme belgesi varsa 1 |
| `Cm_ABSertifikasi` | bit |  | AB sertifikası varsa 1 |
| `Cm_DamizlikPrimi` | bit |  | Damızlık primi alıyorsa 1 |
| `Cm_TesvikAliyor` | bit |  | Teşvik alıyorsa 1 |
| `Cm_MuafiyetBaslangic` | datetime |  | Muafiyetin başlangıç tarihi |
| `Cm_MuafiyetBitis` | datetime |  | Muafiyetin bitiş tarihi |
| `Cm_iptal` | bit |  | Kayıt iptal edildiyse 1 |
| `Cm_create_user` | smallint |  | Kaydı açan kullanıcının numarası |
| `Cm_create_date` | datetime |  | Kaydın açıldığı tarih ve saat |
| `Cm_lastup_user` | smallint |  | Son değiştiren kullanıcının numarası |
| `Cm_lastup_date` | datetime |  | Son değişiklik tarihi ve saati |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Cm_carikodu` | [`CARI_HESAPLAR`](#cari_hesaplar) | cari_kod = Cm_carikodu |

> Kimlik ve sigorta bilgileri kişisel veridir; rapora yalnızca gerekliyse alın.
