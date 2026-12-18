# 3. Tasarım (Aşama 3 — Kitap Bölüm 7)

Tasarım aşamasında, analiz aşamasında (Bölüm 2) belirlenen `İ-01`..`İ-12` ihtiyaçları, Veri Akış Diyagramları, 6 varlıklı 3NF Varlık İlişki Diyagramı ve iş kuralları; son kullanıcıların doğrudan etkileşime gireceği **ekran hiyerarşisine**, **Google Stitch uyumlu arayüz tasarımlarına**, **yönetsel rapor tasarımına**, **çapraz tutarlılık matrislerine**, **karar ağacına** ve **üç katmanlı sistem konfigürasyonuna** dönüştürülmüştür (Yüregir, 2001, Bölüm 7, Çizelge 7.1). Tasarım sürecinde yöntem sırası sıkı biçimde korunmuştur: önce ekran hiyerarşisi (`E-01`..`E-07`) ve 44 alanlı veri sözlüğü kesinleştirilmiş, ardından tek bir kurumsal tasarım diliyle tüm ekranlar ve raporlar tasarlanmış, son olarak Ekran–Veri ve Rapor–Veri çapraz listeleriyle %100 analiz–tasarım tutarlılığı doğrulanmıştır.

---

## 3.1 Ekran Hiyerarşi Diyagramı *(Kitap 7.4.1, Şekil 7.3)*

EgeMasraf uygulamasının sayfa haritası ve rol bazlı gezinme yapısı, Yüregir (2001, Bölüm 7.4.1, Şekil 7.3) notasyonuna uygun biçimde **altıgen sembollerle menü ve rol yönlendirme merkezleri (`M0`, `M1`, `M2`, `M3`)**, **dikdörtgen sembollerle ise uygulama ekranları (`E-01`..`E-07`)** ayırt edilerek **Şekil 3.1**'de modellenmiştir.

![EgeMasraf Ekran Hiyerarşi Diyagramı](../diyagramlar/07-ekran-hiyerarsisi.png)

**Şekil 3.1:** EgeMasraf Ekran Hiyerarşi Diyagramı (`E-01`..`E-07` — Yüregir Şekil 7.3 Altıgen Menü / Dikdörtgen Ekran Notasyonu)

**Şekil 3.1**'de görüldüğü üzere tüm kullanıcılar ortak **`E-01 Giriş Ekranı`** üzerinden kurumsal e-posta (`calisan.eposta`) ve aktiflik doğrulaması (`aktif_mi = 1`) ile sisteme giriş yapar ve `M0 Ana Menü` yönlendiricisi tarafından rollerine (`calisan.rol`) göre üç bağımsız yetki dalına ayrılır: `Calisan` rolü `M1 Çalışan Menüsü` üzerinden `E-02 Çalışan Ana Paneli` ve `E-03 Yeni Masraf / Avans Talebi ve Kalem Girişi` ekranlarına; `Yonetici` rolü `M2 Yönetici Menüsü` üzerinden `E-04 Yönetici Onay Kuyruğu` ve kendi departmanına kısıtlı `E-06 Departman Bütçe ve Masraf Raporu (R-01)` ekranına; `Muhasebe` rolü ise `M3 Muhasebe Menüsü` üzerinden `E-05 Muhasebe Kontrol ve Ödeme`, kurum geneli `E-06 Bütçe Raporu` ve yalnızca muhasebeye açık `E-07 Kategori ve Bütçe Tanımları` ekranına erişir. Tüm ekranlardan tek tıkla oturum kapatılarak `E-01` ekranına dönülebilir ve yetkisiz rol geçişleri engellenir.

**Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`.

Yedi ekranın rol dağılımı, işlevsel amacı ve ekranlar arası geçiş haritası **Tablo 3.1**'de özetlenmektedir.

**Tablo 3.1:** EgeMasraf Ekran Envanteri ve Gezinme Özeti (`E-01`..`E-07`)

| Ekran Kodu | Ekran Adı | Yetkili Rol(ler) | Temel İşlev | Geçiş Yapılan Ekranlar | İhtiyaçlar |
|---|---|---|---|---|---|
| **E-01** | Giriş Ekranı | Tüm Roller | Kurumsal e-posta doğrulama, `aktif_mi=1` kontrolü ve rol yönlendirme | `E-02`, `E-04`, `E-05` | `İ-01` |
| **E-02** | Çalışan Ana Paneli | `Calisan` | Kişisel taleplerin durum, onay notu ve banka `dekont_no` izlemesi | `E-03`, `E-01` | `İ-10` |
| **E-03** | Yeni Masraf / Avans Talebi ve Kalem Girişi | `Calisan` | Çoklu harcama kalemi ekleme, otomatik toplam ve canlı `K1..K4` kural kontrolü | `E-02` | `İ-02`..`İ-07` |
| **E-04** | Yönetici Onay Kuyruğu ve Talep İnceleme | `Yonetici` | Departman bütçe doluluğu eşliğinde bekleyen talepleri onaylama / reddetme | `E-06`, `E-01` | `İ-05`..`İ-08` |
| **E-05** | Muhasebe Kontrol ve Ödeme Ekranı | `Muhasebe` | Fiş/belge ve TR IBAN kontrolü, muhasebe onayı ve `dekont_no` ile ödeme kaydı | `E-06`, `E-07`, `E-01` | `İ-09` |
| **E-06** | Departman Bütçe ve Masraf Raporu (`R-01`) | `Yonetici`, `Muhasebe` | Departman aylık bütçe gerçekleşmesi (`R-01`) ve kategori/dekont analizi (`R-02`, `R-03`) | `E-04`, `E-05` | `İ-11` |
| **E-07** | Kategori ve Bütçe Tanımları | `Muhasebe` | Kategori `ust_limit`/`belge_zorunlu`, departman `aylik_butce` ve çalışan `iban`/`aktif_mi` yönetimi | `E-05` | `İ-12` |

---

## 3.2 Tasarım Dili ve Ekran Tasarımları *(Kitap 7.3, Çizelge 7.10 & Bölüm 10.2.3)*

EgeMasraf kullanıcı arayüzleri, Yüregir (2001, Bölüm 10.2.3) kapsamında bir **Tip-II Tasarım Prototipi** olarak **Google Stitch** istemleri ve birebir hizalanmış masaüstü web prototipleriyle geliştirilmiştir. Tüm ekranlarda **Yüregir (2001, Çizelge 7.10 — Web Sayfası Tasarımı için İpuçları)** ilkeleri temel alınmıştır:

* **Tutarlı Menü ve Konum Bilinci (Çizelge 7.10, Madde 10):** `E-02`..`E-07` ekranlarının tamamında solda sabit `240 px` koyu lacivert navigasyon menüsü ve üstte sayfa yolunu (*breadcrumb*) gösteren `64 px` başlık çubuğu yer alır; kullanıcı hangi modülde ve hangi rolde olduğunu her an görür.
* **Çözünürlük ve Tarayıcı Uyumu (Çizelge 7.10, Madde 6–8):** 12 sütunlu standart HTML5/CSS3 ızgarası `1440 × 900 px` kurumsal masaüstü monitörlere göre optimize edilmiş, tarayıcıya bağımlı eklentilerden kaçınılmıştır.
* **Bilişsel Ergonomi ve Okunabilirlik (Bölüm 7.4.1 & Çizelge 7.10, Madde 11–14):** Gereksiz animasyon ve görsel kalabalıktan arındırılmış yüksek kontrastlı tipografi (`Inter`, `14 px` temel boyut, finansal tutarlar ve IBAN/dekont sütunlarında `tabular-nums` hizalama) kullanılmıştır.
* **Anlaşılır ve Eyleme Yönlendiren Hata / Kural Mesajları:** Eksik belge (`K1`), kategori üst limit aşımı (`K2`), departman bütçe aşımı (`K3`), `5.000 ₺` kademeli onay eşiği (`K4`) ve pasif kullanıcı (`aktif_mi = 0`) durumları, renk kodlu ve açıklayıcı uyarı kutularıyla anında bildirilir.

Tüm ekranlarda tek bir görsel kimlik korunması amacıyla belirlenen **Birleşik Kurumsal Tasarım Dili** **Tablo 3.2**'de tanımlanmıştır. Her ekranın kopyala-yapıştır hazır Google Stitch istemi ve veri sözlüğü doğrulama notları **Ek-4** (`ekranlar/stitch-istemleri.md`) bölümünde eksiksiz yer almaktadır.

**Tablo 3.2:** EgeMasraf Birleşik Masaüstü Web Tasarım Sistemi (Tüm Ekranlarda Sabit)

| Tasarım Bileşeni | Kanonik Standart | Kullanım Amacı |
|---|---|---|
| **Platform ve Izgara** | Masaüstü Web `1440 × 900 px`, 12 sütun, `240 px` sol sabit menü + `64 px` üst çubuk | Kurum içi ofis/saha bilgisayarlarında hızlı veri girişi ve tablo okunabilirliği |
| **Ana Renk Paleti** | Lacivert `#0F2D52`, Vurgu Mavisi `#1D63B8`, Onay Yeşili `#0F766E`, Uyarı Kehribarı `#D97706`, Hata Kırmızısı `#DC2626` | Kurumsal güven hissi; onay, uyarı ve ret eylemlerinde anında bilişsel ayrım |
| **Yüzey ve Metin** | Zemin `#F8FAFC`, Kart `#FFFFFF`, Kenarlık `#DDE3EC`, Ana Metin `#1A2433`, İkincil `#5B6B80` | Uzun süreli muhasebe ve onay incelemelerinde göz yorgunluğunu azaltma |
| **Durum Rozetleri (6 Değer)** | `Taslak` (Gri), `Yonetici_Onayinda` (Kehribar), `Muhasebe_Incelemede` (Mavi), `Onaylandi` (İndigo), `Odendi` (Yeşil), `Reddedildi` (Kırmızı) | `masraf_talebi.durum` alanının tüm ekranlarda aynı renk koduyla tanınması |
| **Tipografi ve Biçim** | `Inter` (Başlık `600/700`, Gövde `400/500`), tutar/IBAN/dekontta `tabular-nums`, `%100 Türkçe`, `12.450,00 ₺`, `GG.AA.YYYY` | Finansal sütunlarda basamak hizalaması ve sıfır yazım/okuma hatası |

---

### 3.2.1 Ekran E-01 — Giriş Ekranı

* **Ekran Tanım Kartı:** **Rol:** Tüm Roller (`Calisan`, `Yonetici`, `Muhasebe`) | **Amaç:** Kurumsal e-posta ile oturum açma, aktiflik kontrolü (`aktif_mi = 1`) ve rol bazlı ana ekrana yönlendirme | **Veri Sözlüğü Alanları:** `calisan.calisan_id`, `calisan.eposta`, `calisan.rol`, `calisan.ad_soyad`, `calisan.aktif_mi` *(O)* *(Not: Parola doğrulaması kurumsal SSO kimlik servisinde yapılır, iş veritabanında saklanmaz)* | **Eylemler:** `Giriş Yap` (→ `E-02` / `E-04` / `E-05`).

![Ekran E-01 Giriş Ekranı](../ekranlar/E-01-giris.png)

**Şekil 3.2:** Ekran `E-01` — EgeMasraf Kurumsal Giriş Ekranı (`ekranlar/E-01-giris.png`)

**Şekil 3.2**'deki bölünmüş kurumsal giriş ekranı, sol panelde sistemin temel değer önerilerini ve üç lokasyonlu (İzmir, Manisa, Denizli) güvenli erişim bilgisini, sağ kartta ise yalnızca veri sözlüğüyle uyumlu `calisan.eposta` girişini ve kurumsal SSO parola alanını sunar. Oturum açma sırasında `calisan.aktif_mi` denetimi uygulanır; pasif (`0`) hesapların sisteme erişimi engellenirken aktif (`1`) kullanıcılar `calisan.rol` değerine göre doğrudan `E-02`, `E-04` veya `E-05` ekranına yönlendirilir.

**Karşılanan İhtiyaçlar:** `İ-01`.

---

### 3.2.2 Ekran E-02 — Çalışan Ana Paneli

* **Ekran Tanım Kartı:** **Rol:** Çalışan (`Calisan`) | **Amaç:** Çalışanın kendi profil/IBAN özetini, taleplerinin anlık durumunu, onay açıklamalarını ve banka ödeme dekont numarasını izlemesi | **Veri Sözlüğü Alanları:** `calisan` (`calisan_id`, `sicil_no`, `ad_soyad`, `unvan`, `eposta`, `iban` — O), `departman` (`departman_adi`, `departman_kodu` — O), `masraf_talebi` (`talep_id`, `talep_no`, `talep_turu`, `talep_tarihi`, `aciklama`, `toplam_tutar`, `durum` — O), `onay_odeme` (`asama`, `karar`, `islem_tarihi`, `aciklama`, `dekont_no` — O) | **Eylemler:** `+ Yeni Talep` (→ `E-03`), `Taslağı Düzenle` (→ `E-03`), `Detay Gör`, `Çıkış Yap` (→ `E-01`).

![Ekran E-02 Çalışan Ana Paneli](../ekranlar/E-02-calisan-paneli.png)

**Şekil 3.3:** Ekran `E-02` — Çalışan Ana Paneli ve Ödeme Geçmişi (`ekranlar/E-02-calisan-paneli.png`)

**Şekil 3.3**'te çalışan üst şeritte kayıtlı sicil numarası, departmanı ve ödeme yapılacak TR IBAN bilgisini salt okunur görürken dört KPI kartı üzerinden dönemlik toplam, ödenen ve taslak tutarlarını tek bakışta izler. Orta tablo çalışanın tüm masraf ve avans taleplerini renkli `durum` rozetleri ve `dekont_no` bilgisiyle listeler; alt panel ise seçili talebin (`AVN-2026-0002`) yönetici onayı, muhasebe kontrolü ve EFT ödeme aşamalarını tarih ve açıklama iziyle şeffaf biçimde sunar.

**Karşılanan İhtiyaçlar:** `İ-10`.

---

### 3.2.3 Ekran E-03 — Yeni Masraf / Avans Talebi ve Kalem Girişi

* **Ekran Tanım Kartı:** **Rol:** Çalışan (`Calisan`) | **Amaç:** Çoklu harcama kalemli Masraf veya Avans talebi oluşturmak/düzenlemek, toplam tutarı otomatik hesaplamak ve gönderim öncesi `K1..K4` iş kurallarını anlık denetlemek | **Veri Sözlüğü Alanları:** `calisan` (`calisan_id`, `ad_soyad`, `sicil_no`, `departman_id` — O), `departman` (`departman_adi`, `aylik_butce` — O), `masraf_kategorisi` (`kategori_id`, `kategori_kodu`, `kategori_adi`, `ust_limit`, `belge_zorunlu` — O), `masraf_talebi` (tüm 8 alan — O, Y, G), `masraf_kalemi` (tüm 9 alan — O, Y, G) | **Eylemler:** `+ Kalem Ekle`, `Taslak Kaydet`, `Onaya Gönder` (→ `E-02`), `İptal` (→ `E-02`).

![Ekran E-03 Yeni Masraf ve Avans Talebi](../ekranlar/E-03-yeni-talep.png)

**Şekil 3.4:** Ekran `E-03` — Yeni Masraf / Avans Talebi, Çoklu Kalem Girişi ve Anlık Kural Denetimi (`ekranlar/E-03-yeni-talep.png`)

**Şekil 3.4**, çalışanın sol bölümde talep türünü (`Masraf`/`Avans`), tarihini, açıklamasını ve farklı kategorilerden birden fazla harcama kalemini (`masraf_kalemi`) tek formda girmesini sağlar; genel toplam (`toplam_tutar`) elle toplama hatasını ortadan kaldıracak şekilde otomatik hesaplanır. Sağdaki *Anlık İş Kuralı Denetimi* paneli gönderim öncesinde `K1` (zorunlu belge/mükerrer fiş), `K2` (kategori üst limiti — örnekte `YEMEK` kaleminde `1.850 ₺ > 1.500 ₺` uyarısı), `K3` (departman aylık bütçesi) ve `K4` (`> 5.000 ₺` kademeli onay) kontrollerini canlı göstererek iade oranını %14'ten ≤ %2 hedefine indirir.

**Karşılanan İhtiyaçlar:** `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`.

---

### 3.2.4 Ekran E-04 — Yönetici Onay Kuyruğu ve Talep İnceleme

* **Ekran Tanım Kartı:** **Rol:** Departman Yöneticisi (`Yonetici`) | **Amaç:** Kendi departmanının anlık bütçe doluluğunu görerek `Yonetici_Onayinda` bekleyen talepleri kalemleriyle incelemek ve gerekçeli onay/ret kararı vermek | **Veri Sözlüğü Alanları:** `departman` (tüm 5 alan — O), `calisan` (`calisan_id`, `sicil_no`, `ad_soyad`, `unvan`, `departman_id` — O), `masraf_kategorisi` (`kategori_id`, `kategori_adi`, `ust_limit`, `belge_zorunlu` — O), `masraf_talebi` (`talep_id`, `talep_no`, `talep_turu`, `talep_tarihi`, `aciklama`, `toplam_tutar`, `durum` — O, G), `masraf_kalemi` (`kalem_id`, `harcama_tarihi`, `satici_adi`, `belge_no`, `tutar`, `belge_ekli`, `kalem_aciklama` — O), `onay_odeme` (`islem_id`, `talep_id`, `islem_yapan_id`, `asama`, `karar`, `islem_tarihi`, `aciklama` — O, Y) | **Eylemler:** `Onayla ve Muhasebeye İlet`, `Reddet`, `Bütçe Raporu` (→ `E-06`), `Çıkış Yap` (→ `E-01`).

![Ekran E-04 Yönetici Onay Kuyruğu](../ekranlar/E-04-yonetici-onay.png)

**Şekil 3.5:** Ekran `E-04` — Yönetici Onay Kuyruğu, Bütçe Göstergesi ve Talep İnceleme (`ekranlar/E-04-yonetici-onay.png`)

**Şekil 3.5**, anket katılımcılarının %90'ının talep ettiği anlık departman bütçe görünürlüğünü ekranın en üstündeki bütçe doluluk şeridiyle (`aylik_butce`, onaylı harcama, kalan bütçe ve yüzde çubuğu) doğrudan karar anına taşır. Master–detail yerleşiminde sol kuyruk yalnızca ilgili departmanın (`SATIS`) bekleyen taleplerini sistem kural rozetleriyle listeler; sağ panel ise harcama kalemlerini, `K2`/`K4` uyarılarını ve `onay_odeme` karar açıklamasını tek ekranda sunarak ıslak imza kaynaklı bekleme süresini ortadan kaldırır.

**Karşılanan İhtiyaçlar:** `İ-05`, `İ-06`, `İ-07`, `İ-08`.

---

### 3.2.5 Ekran E-05 — Muhasebe Kontrol ve Ödeme Ekranı

* **Ekran Tanım Kartı:** **Rol:** Muhasebe Uzmanı (`Muhasebe`) | **Amaç:** Yönetici onaylı taleplerin fiş/belge ve çalışan IBAN doğrulamasını yapmak, muhasebe onayı/redi vermek ve banka EFT'si sonrası zorunlu `dekont_no` ile ödemeyi kaydetmek | **Veri Sözlüğü Alanları:** `departman` (`departman_adi`, `departman_kodu`, `aylik_butce` — O), `calisan` (`calisan_id`, `sicil_no`, `ad_soyad`, `unvan`, `iban`, `eposta` — O), `masraf_kategorisi` (`kategori_adi`, `ust_limit`, `belge_zorunlu` — O), `masraf_talebi` (`talep_id`, `talep_no`, `talep_turu`, `talep_tarihi`, `aciklama`, `toplam_tutar`, `durum` — O, G), `masraf_kalemi` (`kalem_id`, `harcama_tarihi`, `satici_adi`, `belge_no`, `tutar`, `belge_ekli`, `kalem_aciklama` — O), `onay_odeme` (tüm 8 alan — O, Y) | **Eylemler:** `Muhasebe Onayı Ver`, `Reddet`, `Ödemeyi Kaydet`, `Bütçe Raporu` (→ `E-06`), `Kategori & Bütçe` (→ `E-07`).

![Ekran E-05 Muhasebe Kontrol ve Ödeme](../ekranlar/E-05-muhasebe-odeme.png)

**Şekil 3.6:** Ekran `E-05` — Muhasebe Belge/IBAN Kontrolü ve Ödeme Dekont Kayıt Ekranı (`ekranlar/E-05-muhasebe-odeme.png`)

**Şekil 3.6**, muhasebe uzmanının ayrı İK dosyalarından manuel IBAN arama sorununu çözerek seçili talebe ait çalışanın doğrulanmış 26 karakterlik `calisan.iban` bilgisini vurgulu bir kutuda belgelerle aynı ekranda gösterir. Önceki yönetici ve muhasebe onay geçmişini (`onay_odeme`) kronolojik özetleyen ekran, `asama = 'Odeme'` adımında en az 4 karakterlik `dekont_no` girişini zorunlu kılarak hem veritabanı kısıtıyla hem de tam denetim izi hedefiyle birebir örtüşür.

**Karşılanan İhtiyaçlar:** `İ-09`.

---

### 3.2.6 Ekran E-06 — Departman Bütçe ve Masraf Raporu (`R-01`)

* **Ekran Tanım Kartı:** **Rol:** Departman Yöneticisi (`Yonetici`) ve Muhasebe Uzmanı (`Muhasebe`) | **Amaç:** Dönem, departman ve talep türü filtreleriyle **`R-01` Departman Bazlı Aylık Bütçe ve Masraf Özet Raporu**nu ve alt sekmelerdeki `R-02`/`R-03` analizlerini üretmek | **Veri Sözlüğü Alanları:** `departman` (tüm 5 alan — O), `calisan` (`calisan_id`, `departman_id`, `ad_soyad` — O), `masraf_kategorisi` (`kategori_id`, `kategori_kodu`, `kategori_adi`, `ust_limit` — O), `masraf_talebi` (`talep_id`, `talep_no`, `talep_turu`, `talep_tarihi`, `toplam_tutar`, `durum` — O), `masraf_kalemi` (`kalem_id`, `kategori_id`, `harcama_tarihi`, `tutar`, `belge_ekli` — O), `onay_odeme` (`asama`, `karar`, `islem_tarihi`, `dekont_no` — O) | **Eylemler:** `Filtrele`, `PDF / CSV İndir`, `Geri Dön` (→ `E-04` / `E-05`).

![Ekran E-06 Departman Bütçe ve Masraf Raporu](../ekranlar/E-06-departman-raporu.png)

**Şekil 3.7:** Ekran `E-06` — Departman Bazlı Aylık Bütçe ve Masraf Özet Raporu (`R-01` — `ekranlar/E-06-departman-raporu.png`)

**Şekil 3.7**, üstte 6 departmanın aylık toplam `420.000,00 ₺` bütçe tavanına göre gerçekleşme durumunu dört özet KPI kartında toplarken, alt sol tabloda departman bazlı kırılımı istisna eşiklerine (`≥ %80 Uyarı`, `> %100 Aşım`) göre renklendirilmiş ilerleme çubukları ve genel toplam satırıyla sunar. Alt sağ panelde ise Yüregir Şekil 7.5 ilkelerine uygun yatay çubuk grafiği ile kategori bazlı harcama dağılımı doğrudan sayısal değerleriyle gösterilir; yöneticiler yalnızca kendi departmanını, muhasebe ise tüm 6 departmanı izleyebilir.

**Karşılanan İhtiyaçlar:** `İ-11`.

---

### 3.2.7 Ekran E-07 — Kategori ve Bütçe Tanımları

* **Ekran Tanım Kartı:** **Rol:** Muhasebe Uzmanı (`Muhasebe`) | **Amaç:** Masraf kategorisi üst limitleri ve belge zorunluluğu, departman aylık bütçeleri ile çalışan rol, TR IBAN ve aktiflik parametrelerinin merkezi yönetimi | **Veri Sözlüğü Alanları:** `masraf_kategorisi` (tüm 5 alan — O, Y, G), `departman` (tüm 5 alan — O, Y, G), `calisan` (tüm 9 alan — O, Y, G) | **Eylemler:** `+ Yeni Kategori`, `Kategoriyi Kaydet`, `Bütçeyi Güncelle`, `Çalışan Güncelle`, `Muhasebeye Dön` (→ `E-05`).

![Ekran E-07 Kategori ve Bütçe Tanımları](../ekranlar/E-07-kategori-butce.png)

**Şekil 3.8:** Ekran `E-07` — Kategori Üst Limitleri, Departman Bütçeleri ve Çalışan Parametre Yönetimi (`ekranlar/E-07-kategori-butce.png`)

**Şekil 3.8**, sistemin üç ana referans tablosunu (`masraf_kategorisi`, `departman`, `calisan`) yalnızca Muhasebe rolüne açık tek bir yönetim ekranında toplar. Üst panellerde kategori `ust_limit`/`belge_zorunlu` değerleri ve departman `aylik_butce` tavanları anında güncellenerek `E-03`–`E-06` iş kurallarına yansır; alt çalışan tablosunda ise veritabanı referans bütünlüğü (`ON DELETE RESTRICT`) gereği fiziksel silme yerine `aktif_mi` (Aktif `1` / Pasif `0`) anahtarı ve 26 karakterlik `TR` IBAN kontrolü uygulanır.

**Karşılanan İhtiyaçlar:** `İ-12`.

---

## 3.3 Rapor Tasarımı `R-01` *(Kitap Çizelge 7.2, Çizelge 7.12 & Şekil 7.5)*

Ege Lojistik ve Mühendislik A.Ş.'de ay sonu yaşanan plansız bütçe aşımı (yılda 4–5 kez) ve 2 gün süren manuel Excel raporlama sorununu (`KBF-03`, `İ-11`) çözmek amacıyla ana yönetsel çıktı olarak **`R-01` — Departman Bazlı Aylık Bütçe ve Masraf Özet Raporu** tasarlanmıştır. Rapor tasarımı, Yüregir (2001, Çizelge 7.2 — Rapor Yaratma Kuralları, 11 kural) ve Çizelge 7.12 kurumsal standartlarına göre yapılandırılmış olup görsel yerleşimi **Şekil 3.7** (`E-06-departman-raporu.png`) üzerinde sunulmaktadır. **Tablo 3.3**, `R-01` raporunun tüm yapısal, hesaplama ve istisna kurallarını özetler.

**Tablo 3.3:** `R-01` Departman Bazlı Aylık Bütçe ve Masraf Özet Raporu Tasarım Spesifikasyonu (Çizelge 7.2 & Şekil 7.5)

| Rapor Bileşeni | Tasarım Kararı ve Teknik Karşılık |
|---|---|
| **Rapor Kodu ve Başlığı** | `R-01` — *Departman Bazlı Aylık Bütçe ve Masraf Özet Raporu* (üst başlıkta kurum adı, rapor dönemi, rapor tarihi ve `Sayfa 1/1` bilgisi — Çizelge 7.12) |
| **Amaç ve KBF Bağlantısı** | Ay içinde 6 departmanın bütçe doluluğunu `< 5 sn` sürede izleyerek plansız ay sonu bütçe aşımını sıfıra indirmek (`KBF-03`, `İ-11`) |
| **Hedef Kullanıcı, Sorumlu ve Periyot** | **Kullanıcılar:** Departman Yöneticileri (taktiksel — kendi departmanı) ve Muhasebe/Üst Yönetim (stratejik — tüm 6 departman). **Sorumlu:** Muhasebe ve Finans Kıdemli Uzmanı. **Periyot:** Anlık etkileşimli (online) + aylık kapanışta PDF/CSV arşiv kopyası |
| **Filtre Parametreleri** | Dönem (`masraf_talebi.talep_tarihi` — ör. Aralık 2026), Departman (`departman.departman_id` — Tümü veya tek departman), Talep Türü (`Masraf` / `Avans` / `Tümü`), Durum (`Muhasebe_Incelemede`, `Onaylandi`, `Odendi`) |
| **Özet KPI Kartları (4 Adet)** | (1) Toplam Aylık Bütçe (`SUM(aylik_butce) = 420.000,00 ₺`), (2) Toplam Gerçekleşen Harcama (`SUM(toplam_tutar)`), (3) Toplam Kalan Bütçe (`Bütçe − Gerçekleşen`), (4) Ortalama Bütçe Kullanımı (`%`) ve uyarı/aşım departman sayısı |
| **Detay Tablo Sütunları (8 Sütun)** | `departman_kodu` \| `departman_adi` & `yonetici_adi` \| `talep_sayisi` (`COUNT`) \| `aylik_butce` (TL) \| `gerceklesen_harcama` (TL) \| `kalan_butce` (`aylik_butce − gerceklesen`) \| `kullanim_yuzdesi` (`%` + yatay ilerleme çubuğu) \| `butce_durumu` (`Normal` / `Uyarı` / `Aşım`) |
| **İstisnalarla Yönetim Kuralları (Çizelge 7.2, Madde 10)** | Kullanım oranı `< %80`: **Normal** (Yeşil); `%80 – %100`: **Uyarı** (Kehribar satır vurgusu); `> %100`: **Aşım** (Kırmızı satır vurgusu, negatif kalan bütçe ve otomatik Muhasebe Ön İnceleme uyarısı). Satırlar varsayılan olarak en yüksek kullanım yüzdesine (en kritik istisnaya) göre azalan sıralanır |
| **Grafik Seçimi (Şekil 7.5 — Jarvenpaa & Dickson, 1988)** | Kategori bazlı harcama karşılaştırmasında pasta grafiği yerine **yatay çubuk grafiği** tercih edilmiştir; kitap Şekil 7.5'te belirtildiği üzere yatay çubuklar tek ögeler arası karşılaştırmada daha etkindir ve sayısal tutar ile yüzdeler doğrudan çubuk üzerine yazılır |
| **Sayfa Altı Toplamlar ve Doğrulama** | Tablo sonunda koyu lacivert `GENEL TOPLAM (6 Departman)` kırılım satırı yer alır. **Şekil 3.7** aylık kurumsal işlem ölçeğini (`340 talep / 420.000 ₺`) örneklendirirken, aynı `R-01` SQL sorgusunun canlı örnek veritabanındaki gerçek çalışma çıktısı **Bölüm 4.1 (Tablo 4.10)**'da verilmiştir |

**Destekleyici Rapor Sekmeleri (`E-06` üzerinde):** Ana özet rapor `R-01`'e ek olarak aynı raporlama ekranının üst sekmelerinden **`R-02` Kategori Bazlı Harcama ve Üst Limit Analizi** (`masraf_kategorisi.ust_limit` aşımı yaşanan kalemlerin istisna dökümü) ve **`R-03` Onay Süreç ve Ödeme Dekont Dökümü** (`onay_odeme` kronolojik denetim izi ve banka `dekont_no` listesi) erişilebilir; üç raporun da çalışan SQL sorguları `veritabani/03-sorgular.sql` dosyasında doğrulanmıştır.

---

## 3.4 Ekran–Veri Çapraz Listesi *(Kitap Çizelge 7.7 — Zorunlu)*

Tasarlanan 7 ekranın (`E-01`..`E-07`) analiz aşamasında modellenen 6 fiziksel veritabanı tablosuyla tam tutarlılığını kanıtlamak amacıyla **Ekran–Veri Çapraz Listesi** (**Tablo 3.4**) oluşturulmuştur. Kaynak kitapta Çizelge 7.7'de kullanılan `B` (Bilgi Giriş) / `G` (Görüntü) gösterimi, ödev rehberi (Bölüm 3.3) ve Çizelge 7.5 uyarlaması doğrultusunda standart CRUD erişim harfleriyle **`O` (Okuma)**, **`Y` (Yazma / Yeni Kayıt)** ve **`G` (Güncelleme)** biçiminde işlenmiştir.

**Tablo 3.4:** EgeMasraf Ekran–Veri Çapraz Listesi (`E-01`..`E-07` × 6 Tablo — Çizelge 7.7)

| Ekran Kodu ve Adı | `DEPARTMAN` | `CALISAN` | `MASRAF_KATEGORISI` | `MASRAF_TALEBI` | `MASRAF_KALEMI` | `ONAY_ODEME` |
|---|:---:|:---:|:---:|:---:|:---:|:---:|
| **E-01** Giriş Ekranı | — | **O** | — | — | — | — |
| **E-02** Çalışan Ana Paneli | **O** | **O** | — | **O** | — | **O** |
| **E-03** Yeni Masraf / Avans Talebi | **O** | **O** | **O** | **O, Y, G** | **O, Y, G** | — |
| **E-04** Yönetici Onay Kuyruğu | **O** | **O** | **O** | **O, G** | **O** | **O, Y** |
| **E-05** Muhasebe Kontrol ve Ödeme | **O** | **O** | **O** | **O, G** | **O** | **O, Y** |
| **E-06** Departman Bütçe Raporu (`R-01`) | **O** | **O** | **O** | **O** | **O** | **O** |
| **E-07** Kategori ve Bütçe Tanımları | **O, Y, G** | **O, Y, G** | **O, Y, G** | — | — | — |

**Çapraz Tutarlılık ve 44/44 Veri Sözlüğü Kapsam Doğrulaması:**
* **Boş Satır Kontrolü:** Tüm 7 ekranın her biri en az 1 tabloya (`E-01` 1 tablo, `E-07` 3 tablo, `E-02` 4 tablo, `E-03` 5 tablo, `E-04`/`E-05`/`E-06` 6 tablo) bağlıdır; **boş satır sayısı = 0**.
* **Boş Sütun ve Yaşam Döngüsü Kontrolü:** 6 tablonun tamamı en az bir ekranda okunmakta (`O`) ve en az bir ekranda oluşturulup (`Y`) güncellenmektedir (`DEPARTMAN`, `CALISAN`, `MASRAF_KATEGORISI` → `E-07`; `MASRAF_TALEBI`, `MASRAF_KALEMI` → `E-03`; `ONAY_ODEME` denetim kaydı olarak `E-04` ve `E-05`'te yalnızca eklenir — değiştirilemez); **boş sütun sayısı = 0**.
* **44 / 44 Alan Kapsam Onayı:** `departman` (5/5), `calisan` (9/9), `masraf_kategorisi` (5/5), `masraf_talebi` (8/8), `masraf_kalemi` (9/9) ve `onay_odeme` (8/8) tablolarındaki **44 alanın tamamı** `E-01`..`E-07` ekranlarında ve `R-01`..`R-03` raporlarında eksiksiz kullanılmakta olup veri sözlüğünde karşılığı bulunmayan tek bir ekran alanı yoktur (ayrıntılı ekran–alan eşleşmesi **Ek-4**'tedir).

---

## 3.5 Rapor–Veri Çapraz Listesi *(Seçmeli — Kitap Çizelge 7.8)*

Sistemin üç yönetsel ve denetim raporunun (`R-01`, `R-02`, `R-03`) hangi veritabanı tablolarından salt okuma (`O`) işlemi gerçekleştirdiği, Yüregir (2001, Çizelge 7.8) formatında **Tablo 3.5**'te gösterilmiştir. Raporlar veritabanında yazma veya güncelleme yapmadığından tüm etkileşimler `O` (Okuma) ile işaretlenmiştir.

**Tablo 3.5:** EgeMasraf Rapor–Veri Çapraz Listesi (`R-01`..`R-03` × 6 Tablo — Çizelge 7.8)

| Rapor Kodu ve Adı | `DEPARTMAN` | `CALISAN` | `MASRAF_KATEGORISI` | `MASRAF_TALEBI` | `MASRAF_KALEMI` | `ONAY_ODEME` |
|---|:---:|:---:|:---:|:---:|:---:|:---:|
| **R-01** Departman Bütçe ve Masraf Özeti (`E-06`) | **O** | **O** | — | **O** | — | — |
| **R-02** Kategori Bazlı Harcama ve Üst Limit Analizi (`E-06`) | **O** | **O** | **O** | **O** | **O** | — |
| **R-03** Onay Süreç ve Ödeme Dekont Dökümü (`E-06`) | **O** | **O** | — | **O** | — | **O** |

**Tablo 3.5**'te görüldüğü üzere üç rapor birlikte ele alındığında sistemin **6 tablosunun tamamı** raporlama katmanında okunmakta olup **boş satır sayısı = 0** ve **boş sütun sayısı = 0**'dır.

---

## 3.6 Karar Ağacı *(Seçmeli — Kitap 7.4.2, Şekil 7.6)*

Analiz aşamasında **Tablo 2.5**'te oluşturulan 4 koşullu (`K1..K4`), 7 kurallı Karar Tablosu ve **Şekil 2.5**'teki Akış Çizelgesi; uygulama geliştiriciler ve onay yetkilileri için dallanma sırasını tek bakışta izlenebilir kılmak amacıyla Yüregir (2001, Bölüm 7.4.2, Şekil 7.6) kapsamında **Karar Ağacı** olarak **Şekil 3.9**'da modellenmiştir.

![EgeMasraf Masraf ve Avans Değerlendirme Karar Ağacı](../diyagramlar/08-karar-agaci.png)

**Şekil 3.9:** Masraf / Avans Talebi Gönderim ve Onay Değerlendirme Karar Ağacı (`diyagramlar/08-karar-agaci.mmd`)

**Şekil 3.9** soldan sağa sırasıyla `K1` (zorunlu belge ve `belge_no` kontrolü), `K2` (kategori `ust_limit` kontrolü), `K3` (departman `aylik_butce` yeterliliği) ve `K4` (`toplam_tutar ≤ 5.000 TL` eşiği) düğümlerini dallandırarak Karar Tablosundaki 7 yaprak kurala (`R1..R7`) birebir ulaşır. İlk düğüm olan `K1 = Hayır` dalı tek adımda 8 kombinasyonu eleyerek eksik belgeli talebi `Taslak` durumunda tutarken (`R1` / `A4`), diğer tüm dallar (`R2..R7`) toplam `1 + 1 + 1 + 1 + 2 + 2 = 8` kombinasyonu kapsayarak (`8 + 8 = 16 = 2⁴`) talep üzerinde hangi uyarı ve ön inceleme bayraklarının (`A2`, `A3`) ekleneceğini kesinleştirir. Bu karar ağacının her bir yaprak dalı Bölüm 4.2'deki `T-01`..`T-05` test senaryolarıyla canlı SQLite veritabanında doğrulanmıştır.

**Karşılanan İhtiyaçlar:** `İ-04`, `İ-05`, `İ-06`, `İ-07`.

---

## 3.7 Sistem Konfigürasyonu *(Seçmeli — Kitap 3.5.3, Şekil 3.11 & Çizelge 7.9)*

EgeMasraf'ın İzmir Merkez Ofis (Bornova), Manisa OSB Saha Ofisi ve Denizli Operasyon Merkezi'ndeki 120 kullanıcıya (en fazla ~25 eşzamanlı oturum) yüksek veri bütünlüğü ve düşük işletme maliyetiyle hizmet verebilmesi için Yüregir (2001, Bölüm 3.5.3, Şekil 3.11) çerçevesinde **Üç Katmanlı İstemci–Sunucu (Client–Server) Kurumsal Web Mimarisi** seçilmiştir. Mimari katmanlar ve ağ akışı **Şekil 3.10**'da, teknik konfigürasyon bileşenleri ise Yüregir **Çizelge 7.9**'daki 8 değerlendirme kriterine göre **Tablo 3.6**'da özetlenmiştir.

![EgeMasraf Sistem Konfigürasyonu](../diyagramlar/10-sistem-konfigurasyonu.png)

**Şekil 3.10:** EgeMasraf Üç Katmanlı İstemci–Sunucu Sistem Konfigürasyonu (`diyagramlar/10-sistem-konfigurasyonu.mmd`)

**Şekil 3.10**'da gösterildiği gibi mimari, **Sunum Mantığı** (1. İstemci Katmanı — güncel web tarayıcıları, ek istemci kurulumu gerektirmez), **İş Mantığı** (2. Uygulama Sunucusu Katmanı — `Nginx` ters vekil sunucusu + `EgeMasraf REST API` ve `K1..K4` İş Kuralı Motoru) ve **Veritabanı İşlemleme Mantığı** (3. Veri ve Yedekleme Katmanı — WAL modu etkin `SQLite 3.x` + şifreli yerel belge deposu + günlük 02:00 otomatik yedekleme) katmanlarını birbirinden yalıtarak bakım esnekliği ve merkezi güvenlik sağlar.

**Tablo 3.6:** EgeMasraf Sistem Konfigürasyonu Teknik Özellikleri (Yüregir Çizelge 7.9 Standardı)

| Çizelge 7.9 Kriteri | Seçilen EgeMasraf Konfigürasyonu |
|---|---|
| **1. Mekanize Edilecek Süreçler** | Talep/kalem girişi, otomatik toplam, `K1..K4` belge/limit/bütçe kontrolü, iki aşamalı onay, dekont kaydı ve `R-01..R-03` raporları (banka EFT'si manuel kalır) |
| **2. İstemci–Sunucu, Donanım ve Ağ Yapısı** | **Sunucu:** 1 adet orta ölçekli Linux VM (`4 vCPU`, `8 GB RAM`, `100 GB NVMe SSD`, Ubuntu 24.04 LTS). **İstemciler:** Mevcut kurum PC'leri (Chrome/Edge/Firefox). **Ağ:** Yıldız (Star) yerel ağ + Manisa/Denizli saha ofislerinden `HTTPS / TLS 1.3` ve kurumsal VPN bağlantısı |
| **3. Veri Girdi Araçları** | Standart masaüstü klavye, fare, web form arayüzleri (`E-01..E-07`) ve kurumsal belge tarayıcı/masaüstü girişi |
| **4. Veri Çıktı Araçları** | `1440 × 900` web ekranları, etkileşimli rapor/grafik panelleri (`E-06`), PDF/CSV dışa aktarım ve ofis lazer yazıcıları |
| **5. Veri Depolama ve Kapasite** | `100 GB NVMe SSD` üzerinde `SQLite 3.x` (`WAL` modu etkin, `PRAGMA foreign_keys = ON`; yıllık ~4.080 talep + ~8.500 kalem için 5 yıllık veritabanı boyutu `< 250 MB`) + şifreli belge arşivi |
| **6. Veri İşleme Metodu** | **Etkileşimli (Online / Gerçek Zamanlı)** talep, kural denetimi, onay ve bütçe raporlama; **Toplu (Batch)** günlük saat `02:00` otomatik şifreli yedekleme |
| **7. Sistem ve Geliştirme Yazılımları** | Ubuntu 24.04 LTS, Nginx (TLS 1.3 Reverse Proxy), Node.js / Python REST API, SQLite 3.x, CASE araçları (Mermaid, draw.io, Google Stitch, GitHub) |
| **8. Uygulama Yazılımı ve Güvenlik/Yedekleme** | **Özel Geliştirme (ASA Seçenek A3 — 8,45 puan)**. Rol tabanlı yetkilendirme (`Calisan`/`Yonetici`/`Muhasebe`), kurumsal SSO doğrulama, HTTPS/TLS 1.3 şifreleme, tam `onay_odeme` denetim izi ve her gece `02:00`'de yerel NAS + şifreli bulut arşivine otomatik yedekleme (RPO ≤ 24 saat, RTO ≤ 2 saat) |

**Karşılanan İhtiyaçlar:** `İ-01`, `İ-10`, `İ-11`, `İ-12`.
