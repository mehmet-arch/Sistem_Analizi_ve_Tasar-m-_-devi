### Google Stitch ile Ekran Üretme ve Güncelleme Kılavuzu (`https://stitch.google.com/`)

Bu belge, **EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi** (`Ege Lojistik ve Mühendislik A.Ş.`) için analiz aşamasında tamamlanan **Ekran Hiyerarşisi (`E-01`..`E-07`)** ve **44 alanlı Fiziksel Veri Sözlüğü** esas alınarak hazırlanmış kopyala-yapıştır hazır **Google Stitch** istemlerini içerir.

> **Önemli Metodoloji Kuralı (Yüregir, Bölüm 7.3 & 10.2.3):** Google Stitch bir *Tip-II tasarım prototipi* aracıdır; veri modeli ve iş kuralları önce analiz aşamasında kesinleştirilmiştir. **Her ekran alanı veri sözlüğünde yer almalı, veri sözlüğündeki 44 alanın tamamı en az bir ekranda veya raporda karşılık bulmalıdır.**

#### Adım Adım Google Stitch Uygulama Akışı

1. Tarayıcıda **`https://stitch.google.com/`** adresini açın ve yeni bir proje oluşturarak tasarım modunu **Web / Desktop (`1440 × 900 px`)** olarak seçin.
2. İlk ekranı (`E-01`) üretirken aşağıdaki **Birleşik Tasarım Dili (Master Design System)** bloğunu ekran isteminin hemen üstüne yapıştırın; sonraki ekranlarda (`E-02`..`E-07`) aynı tasarım dilini koruyarak her ekranı ayrı bir sayfa/tuval olarak üretin.
3. Stitch tarafından üretilen her ekranı, ekranın altındaki **Veri Sözlüğü Doğrulama ve Elle Yapılacak Kontrol Notu** listesiyle karşılaştırın:
   - Veri sözlüğünde bulunmayan fazladan widget veya alanları (ör. *Proje Kodu, KDV Oranı, Döviz Kuru, Dosya Boyutu Rozeti, Telefon Numarası, Şifremi Unuttum*) Stitch sohbet penceresinden silin.
   - Eksik kalan zorunlu veri sözlüğü alanlarını (ör. `sicil_no`, `dekont_no`, `belge_ekli`, `ust_limit`) takip istemiyle ekleyin.
4. Onaylanan 7 ekranı **PNG** biçiminde dışa aktarın ve depo içindeki `ekranlar/` klasöründeki referans prototiplerin üzerine **birebir aşağıdaki dosya adlarıyla** kaydedin:
   - `ekranlar/E-01-giris.png`
   - `ekranlar/E-02-calisan-paneli.png`
   - `ekranlar/E-03-yeni-talep.png`
   - `ekranlar/E-04-yonetici-onay.png`
   - `ekranlar/E-05-muhasebe-odeme.png`
   - `ekranlar/E-06-departman-raporu.png`
   - `ekranlar/E-07-kategori-butce.png`
5. Yeni PNG dosyalarını kaydettikten sonra depodaki PDF derleme betiğini yeniden çalıştırarak güncel Stitch çıktılarının `rapor/sistem-tasarim-dosyasi.pdf` raporuna otomatik yansımasını sağlayın.

---

### Birleşik Tasarım Dili (Master Design System — Tüm Ekranlar İçin Sabit İstem Bloğu)

Tüm 7 ekranda görsel bütünlüğü korumak için her Google Stitch isteminin başına aşağıdaki tasarım dili bloğunu ekleyin:

```text
[TASARIM DİLİ — EGEMASRAF KURUMSAL WEB]
Platform ve Çözünürlük: Masaüstü Kurumsal Web Uygulaması, 1440x900 px, 12 sütunlu duyarlı ızgara.
Yerleşim İskeleti (E-02..E-07): Solda 240 px sabit koyu lacivert (#0F2D52) navigasyon menüsü (üstte EgeMasraf logosu ve "Ege Lojistik ve Mühendislik A.Ş." alt başlığı, ortada rol bazlı menü öğeleri, altta oturum açan kullanıcı bilgisi ve "Çıkış Yap" düğmesi); üstte 64 px beyaz (#FFFFFF) üst başlık çubuğu (sayfa yolu/breadcrumb, ekran başlığı, rol rozeti ve birincil eylem düğmeleri); ana içerik alanında 24 px dış boşluklu kart tabanlı yerleşim.
Renk Paleti:
- Birincil Kurumsal Lacivert (Sidebar & Birincil Düğme): #0F2D52
- Vurgu Mavisi (Aktif Menü, Bağlantı, Odak Çerçevesi): #1D63B8
- Güven / Onay Yeşili (Onay & Ödeme Eylemleri, Olumlu Durum): #0F766E
- Uyarı Kehribarı (Üst Limit / %80+ Bütçe / >5.000 TL Uyarıları): #D97706
- Hata / Ret Kırmızısı (Eksik Belge Engeli, Bütçe Aşımı, Reddet): #DC2626
- Zemin (Canvas): #F8FAFC | Kart Yüzeyi: #FFFFFF | Kenarlık: #DDE3EC
- Ana Metin: #1A2433 | İkincil Metin: #5B6B80
Durum Rozetleri (6 Sabit Durum):
- Taslak (#EDF2F7 / #4A5568), Yonetici_Onayinda (#FEF3C7 / #92400E), Muhasebe_Incelemede (#DBEAFE / #1E40AF), Onaylandi (#E0E7FF / #3730A3), Odendi (#DCFCE7 / #166534), Reddedildi (#FEE2E2 / #991B1B).
Tipografi ve Dil: Inter yazı tipi (başlıklar 600/700, gövde 14px 400/500, tüm para tutarları/IBAN/dekont sütunları tabular-nums hizalı). %100 Türkçe etiketler, Türk Lirası biçimi "12.450,00 ₺", tarih biçimi "GG.AA.YYYY".
Kesin Veri Sözlüğü Kuralı: Yalnızca istemde belirtilen veri sözlüğü alanlarını göster; ekstra süsleme kutusu, para birimi seçici, dosya sürükle-bırak alanı, telefon, maliyet merkezi veya proje kodu alanı EKLEME.
```

---

### Ekran E-01 — Giriş Ekranı (`ekranlar/E-01-giris.png`)

#### Ekran Tanım Kartı (E-01)

| Özellik | Değer |
|---|---|
| **Ekran Kodu / Dosya** | `E-01` — `ekranlar/E-01-giris.png` |
| **Kullanıcı Rolü** | Tüm Roller (`Calisan`, `Yonetici`, `Muhasebe`) |
| **Amaç** | Kurumsal e-posta ile kimlik doğrulama, kullanıcı aktiflik kontrolü (`aktif_mi = 1`) ve role (`rol`) göre ilgili ana ekrana otomatik yönlendirme. |
| **Veri Sözlüğü Alanları** | `calisan`: `calisan_id` (O), `eposta` (O), `rol` (O), `ad_soyad` (O), `aktif_mi` (O). *(Not: Kurumsal SSO parola doğrulaması kimlik servisinde yapılır, iş veritabanında saklanmaz.)* |
| **Eylem Düğmeleri ve Hedefler** | `Giriş Yap` → `E-02` (`Calisan`) / `E-04` (`Yonetici`) / `E-05` (`Muhasebe`) |
| **Karşılanan İhtiyaçlar** | `İ-01` |

#### Kopyala-Yapıştır Hazır Google Stitch İstemi (E-01)

```text
EgeMasraf (Ege Lojistik ve Mühendislik A.Ş.) için Masaüstü Web (1440x900) "E-01 Giriş Ekranı" tasarla.
[TASARIM DİLİ]: Kurumsal lacivert (#0F2D52), vurgu mavisi (#1D63B8), onay yeşili (#0F766E), hata kırmızısı (#DC2626), açık gri zemin (#F8FAFC), beyaz kartlar (#FFFFFF), Inter yazı tipi, %100 Türkçe.
Yerleşim: İki sütunlu bölünmüş giriş ekranı.
- Sol panel (%45 genişlik, koyu lacivert #0F2D52 degrade): Üstte "EM" monogram logo, "EgeMasraf" ve "Ege Lojistik ve Mühendislik A.Ş." başlığı; ortada "Kurumsal Masraf, Harcama ve Avans Onay Sistemi" sloganı ve 3 kısa madde (1. Otomatik Belge, Üst Limit ve Bütçe Denetimi, 2. İki Aşamalı Yönetici ve Muhasebe Onayı, 3. Gerçek Zamanlı Departman Bütçe Raporlaması); altta "İzmir Bornova Merkez • Manisa OSB • Denizli | HTTPS / TLS 1.3".
- Sağ panel (%55 genişlik, #F8FAFC zemin üzerinde ortalanmış 500px beyaz kart):
  * Üst rozet: "Ekran E-01" ve "Tüm Roller". Başlık: "Kurumsal Oturum Aç".
  * Form Alanı 1: "Kurumsal E-Posta Adresi (eposta)" — örnek dolu değer "emre.arslan@egelojistik.com.tr".
  * Form Alanı 2: "Kurumsal Parola (SSO)" — maskelenmiş parola alanı; altında "Parola kurumsal kimlik servisinde doğrulanır; sistem yalnızca aktif kullanıcı kaydını (aktif_mi = 1) kontrol eder." açıklaması.
  * Birincil tam genişlik düğme (#0F2D52): "Giriş Yap".
  * Alt bilgi kutusu: Rol bazlı otomatik yönlendirme özeti — Calisan → E-02 Çalışan Ana Paneli, Yonetici → E-04 Yönetici Onay Kuyruğu, Muhasebe → E-05 Muhasebe Kontrol ve Ödeme.
  * Kırmızı kenarlıklı güvenlik uyarı kutusu: "Hesabı pasif (aktif_mi = 0) olan çalışanların oturumu engellenir ve 'Hesabınız pasif durumdadır, Muhasebe/İK ile iletişime geçiniz' uyarısı gösterilir."
- Sosyal medya girişi, kayıt ol bağlantısı veya beni hatırla kutusu EKLEME.
```

#### Veri Sözlüğü Doğrulama ve Elle Yapılacak Kontrol Notu (E-01)
- **Kontrol Edilecekler:** Yalnızca `eposta` girişi, SSO parola notu, `rol` yönlendirme bilgisi ve `aktif_mi = 0` uyarı mesajı yer almalıdır.
- **Stitch Fazlalığı Varsa Silinecekler:** *"Kayıt Ol"*, *"Google/Microsoft ile Giriş"*, *"Beni Hatırla"* veya *"Şifremi Unuttum"* gibi kurumsal kapsam dışı bağlantılar üretildiyse kaldırılmalıdır.

---

### Ekran E-02 — Çalışan Ana Paneli (`ekranlar/E-02-calisan-paneli.png`)

#### Ekran Tanım Kartı (E-02)

| Özellik | Değer |
|---|---|
| **Ekran Kodu / Dosya** | `E-02` — `ekranlar/E-02-calisan-paneli.png` |
| **Kullanıcı Rolü** | Çalışan (`Calisan`) |
| **Amaç** | Çalışanın kendi özet göstergelerini, masraf/avans taleplerinin anlık durumunu, yönetici/muhasebe onay notlarını ve ödeme banka dekont numarasını izlemesi. |
| **Veri Sözlüğü Alanları** | `calisan`: `calisan_id`, `sicil_no`, `ad_soyad`, `unvan`, `iban`, `eposta` (O); `departman`: `departman_adi`, `departman_kodu` (O); `masraf_talebi`: `talep_id`, `talep_no`, `talep_turu`, `talep_tarihi`, `aciklama`, `toplam_tutar`, `durum` (O); `onay_odeme`: `asama`, `karar`, `islem_tarihi`, `aciklama`, `dekont_no` (O). |
| **Eylem Düğmeleri ve Hedefler** | `+ Yeni Talep` (→ `E-03`), `Taslağı Düzenle` (→ `E-03`), `Detay Gör` (alt geçmiş panelini günceller), `Çıkış Yap` (→ `E-01`) |
| **Karşılanan İhtiyaçlar** | `İ-10` |

#### Kopyala-Yapıştır Hazır Google Stitch İstemi (E-02)

```text
EgeMasraf için Masaüstü Web (1440x900) "E-02 Çalışan Ana Paneli" tasarla. Kullanıcı rolü: Çalışan (Emre Arslan, EGE-1006, Saha Mühendisi, SAHA).
[TASARIM DİLİ]: Sol 240px sabit koyu lacivert (#0F2D52) menü (Aktif: "E-02 Çalışan Ana Paneli", diğer öğe: "E-03 Yeni Masraf / Avans Talebi", altta Emre Arslan profili ve "Çıkış Yap"), üstte 64px beyaz çubukta "Çalışan Ana Paneli — Taleplerim ve Ödeme Geçmişim" başlığı, "Rol: Calisan" rozeti ve sağda lacivert "+ Yeni Talep" düğmesi.
Ana içerik (#F8FAFC zemin, 4 blok):
1. Üst Profil Şeridi (salt okunur tek satır kart): ad_soyad ("Emre Arslan"), sicil_no ("EGE-1006"), departman_adi ve departman_kodu ("Saha Mühendisliği (SAHA)"), unvan ("Saha Mühendisi"), eposta ("emre.arslan@egelojistik.com.tr"), iban ("TR320006200012345678901234").
2. 4 Özet KPI Kartı: Toplam Talebim ("3 Talep / 13.300,00 ₺"), Ödenen Talepler ("12.050,00 ₺ — 2 talep"), Taslak Talepler ("1.250,00 ₺ — 1 talep"), Onay Sürecinde ("0,00 ₺").
3. "Masraf ve Avans Taleplerim" Tablo Kartı: Üstte talep_no arama kutusu ve durum filtre sekmeleri (Tümü, Taslak, Odendi). Tablo sütunları tam olarak: talep_no, talep_turu, talep_tarihi, aciklama, toplam_tutar (sağa hizalı ₺), durum (renkli rozet), dekont_no (monospaced), İşlem ("Detay Gör" veya Taslak satırında "Taslağı Düzenle"). Örnek 3 satır: AVN-2026-0002 (Avans, 05.12.2026, 7.400,00 ₺, Odendi, DKT-202612-002), MSF-2026-0001 (Masraf, 02.12.2026, 4.650,00 ₺, Odendi, DKT-202612-001), MSF-2026-0009 (Masraf, 17.12.2026, 1.250,00 ₺, Taslak, —).
4. Alt Kart "Seçili Talep Onay ve Ödeme Geçmişi — AVN-2026-0002": onay_odeme tablosundan 3 satırlık denetim izi (asama, karar, islem_tarihi, işlem yapan kişi, aciklama, dekont_no): Yonetici_Onayi (Kerem Aydın, Onaylandi), Muhasebe_Kontrol (Zeynep Karaca, Onaylandi), Odeme (Zeynep Karaca, Odendi, DKT-202612-002).
Ekstra bildirim zili, sohbet balonu veya kredi kartı özet kutusu EKLEME.
```

#### Veri Sözlüğü Doğrulama ve Elle Yapılacak Kontrol Notu (E-02)
- **Kontrol Edilecekler:** Profil şeridinde `iban`, `sicil_no`, `unvan`, `eposta` eksiksiz olmalı; talep tablosunda `dekont_no` ve 6 standart `durum` rozetinden ilgili olanlar birebir görünmelidir.
- **Stitch Fazlalığı Varsa Silinecekler:** Bildirim çanı sayacı, profil fotoğrafı yükleme düğmesi, harcama trend grafiği veya "Döviz Kuru" sütunu eklenirse silinmelidir.

---

### Ekran E-03 — Yeni Masraf / Avans Talebi ve Kalem Girişi (`ekranlar/E-03-yeni-talep.png`)

#### Ekran Tanım Kartı (E-03)

| Özellik | Değer |
|---|---|
| **Ekran Kodu / Dosya** | `E-03` — `ekranlar/E-03-yeni-talep.png` |
| **Kullanıcı Rolü** | Çalışan (`Calisan`) |
| **Amaç** | Çoklu harcama kalemli Masraf veya Avans talebi oluşturmak/düzenlemek, toplam tutarı otomatik hesaplamak, gönderim öncesi `K1..K4` iş kurallarını (belge, kategori üst limiti, departman bütçesi, 5.000 ₺ eşiği) anlık denetlemek. |
| **Veri Sözlüğü Alanları** | `calisan`: `calisan_id`, `ad_soyad`, `sicil_no`, `departman_id` (O); `departman`: `departman_adi`, `aylik_butce` (O); `masraf_kategorisi`: `kategori_id`, `kategori_kodu`, `kategori_adi`, `ust_limit`, `belge_zorunlu` (O); `masraf_talebi`: `talep_id`, `calisan_id`, `talep_no`, `talep_turu`, `talep_tarihi`, `aciklama`, `toplam_tutar`, `durum` (O, Y, G); `masraf_kalemi`: `kalem_id`, `talep_id`, `kategori_id`, `harcama_tarihi`, `satici_adi`, `belge_no`, `tutar`, `belge_ekli`, `kalem_aciklama` (O, Y, G). |
| **Eylem Düğmeleri ve Hedefler** | `+ Kalem Ekle`, `Taslak Kaydet` (`durum='Taslak'`), `Onaya Gönder` (`K1..K4` geçerse `durum='Yonetici_Onayinda'` → `E-02`), `İptal` (→ `E-02`) |
| **Karşılanan İhtiyaçlar** | `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07` |

#### Kopyala-Yapıştır Hazır Google Stitch İstemi (E-03)

```text
EgeMasraf için Masaüstü Web (1440x900) "E-03 Yeni Masraf / Avans Talebi ve Kalem Girişi" ekranını tasarla. Kullanıcı rolü: Çalışan (Caner Kılıç, EGE-1008, Satış ve İş Geliştirme — SATIS).
[TASARIM DİLİ]: Aynı sol 240px lacivert (#0F2D52) menü (Aktif: "E-03 Yeni Masraf / Avans Talebi"). Üst çubukta "durum: Taslak" rozeti ve sağda üç düğme: "İptal" (ikincil), "Taslak Kaydet" (kenarlıklı lacivert), "Onaya Gönder" (birincil lacivert #0F2D52).
Ana içerik iki sütunlu yerleşim (Sol %70 form ve kalem tablosu, Sağ %30 sabit Anlık İş Kuralı Denetim Paneli):
- Sol Üst Kart "1. Talep Üst Bilgileri":
  * Salt okunur alanlar: talep_no ("MSF-2026-0004"), ad_soyad & sicil_no ("Caner Kılıç (EGE-1008)"), departman_adi ("Satış ve İş Geliştirme (SATIS)"), durum ("Taslak").
  * Düzenlenebilir alanlar: talep_turu (iki seçenekli düğme: "Masraf" seçili / "Avans"), talep_tarihi ("10.12.2026"), aciklama ("Denizli müşteri kurulum toplantısı konaklama ve 4 kişilik müşteri yemeği gideri.").
- Sol Alt Kart "2. Harcama Kalemleri" (sağ üstte mavi "+ Kalem Ekle" düğmesi):
  * Sütunlar: kategori_id/kategori_adi & ust_limit, harcama_tarihi, satici_adi, belge_ekli (onay kutusu/rozet), belge_no, tutar (₺), kalem_aciklama.
  * Örnek 2 satır: (1) KONAK — Otel ve Konaklama (Limit 6.000,00 ₺, Belge Zorunlu), 09.12.2026, Pamukkale İş Oteli, Ekli (1), FTR-2026-4412, 4.500,00 ₺; (2) YEMEK — Yemek ve İaşe (Limit 1.500,00 ₺ — kehribar vurgulu AŞIM +350 ₺), 10.12.2026, Ege Sofrası Restoran, Ekli (1), FIS-2026-8821, 1.850,00 ₺.
  * Altında yeni kalem ekleme boş satırı ve en altta koyu lacivert şeritte otomatik hesaplanan salt okunur toplam_tutar: "6.350,00 ₺".
- Sağ Panel "Anlık İş Kuralı Denetimi (K1–K4)":
  * SATIS Departmanı aylık bütçe barı: aylik_butce 85.000,00 ₺, Önceki + Bu Talep 24.850,00 ₺ (%29,2), Kalan 60.150,00 ₺.
  * 4 kural kartı: K1 Zorunlu Belge & Mükerrer Fiş (Yeşil — GEÇTİ), K2 Kategori Üst Limiti (Kehribar — UYARI A2: YEMEK 1.850 ₺ > 1.500 ₺), K3 Departman Aylık Bütçesi (Yeşil — GEÇTİ), K4 Tutar Eşiği >5.000 ₺ (Kehribar — KADEMELİ A3: Muhasebe Ön İnceleme).
Dosya sürükle-bırak yükleyici, KDV oranı, döviz kuru veya proje kodu alanı EKLEME.
```

#### Veri Sözlüğü Doğrulama ve Elle Yapılacak Kontrol Notu (E-03)
- **Kontrol Edilecekler:** `masraf_kalemi` tablosunun tüm kullanıcı alanları (`kategori_id`, `harcama_tarihi`, `satici_adi`, `belge_ekli`, `belge_no`, `tutar`, `kalem_aciklama`) ve `masraf_talebi.toplam_tutar` otomatik toplamı görünmelidir.
- **Stitch Fazlalığı Varsa Silinecekler:** Stitch sıkça *"Fiş Fotoğrafı Sürükle-Bırak (PDF/JPG)"*, *"KDV (%20)"*, *"Para Birimi (TRY/USD/EUR)"* veya *"Maliyet Merkezi"* alanları ekleyebilir; veri sözlüğünde `belge_ekli` ve `belge_no` tutulduğundan fazladan bu alanlar silinmelidir.

---

### Ekran E-04 — Yönetici Onay Kuyruğu ve Talep İnceleme (`ekranlar/E-04-yonetici-onay.png`)

#### Ekran Tanım Kartı (E-04)

| Özellik | Değer |
|---|---|
| **Ekran Kodu / Dosya** | `E-04` — `ekranlar/E-04-yonetici-onay.png` |
| **Kullanıcı Rolü** | Departman Yöneticisi (`Yonetici`) |
| **Amaç** | Yöneticinin yalnızca kendi departmanına ait `Yonetici_Onayinda` taleplerini departman aylık bütçe doluluğu ve kural uyarılarıyla birlikte incelemesi, açıklama ekleyerek onaylaması (`Muhasebe_Incelemede`) veya reddetmesi (`Reddedildi`). |
| **Veri Sözlüğü Alanları** | `departman`: `departman_id`, `departman_kodu`, `departman_adi`, `aylik_butce`, `yonetici_adi` (O); `calisan`: `calisan_id`, `sicil_no`, `ad_soyad`, `unvan`, `departman_id` (O); `masraf_kategorisi`: `kategori_id`, `kategori_adi`, `ust_limit`, `belge_zorunlu` (O); `masraf_talebi`: `talep_id`, `talep_no`, `talep_turu`, `talep_tarihi`, `aciklama`, `toplam_tutar`, `durum` (O, G); `masraf_kalemi`: `kalem_id`, `harcama_tarihi`, `satici_adi`, `belge_no`, `tutar`, `belge_ekli`, `kalem_aciklama` (O); `onay_odeme`: `islem_id`, `talep_id`, `islem_yapan_id`, `asama`, `karar`, `islem_tarihi`, `aciklama` (O, Y). |
| **Eylem Düğmeleri ve Hedefler** | `Onayla ve Muhasebeye İlet` (`durum → Muhasebe_Incelemede`), `Reddet` (`durum → Reddedildi`, gerekçe zorunlu), `Bütçe Raporu` (→ `E-06`), `Çıkış Yap` (→ `E-01`) |
| **Karşılanan İhtiyaçlar** | `İ-05`, `İ-06`, `İ-07`, `İ-08` |

#### Kopyala-Yapıştır Hazır Google Stitch İstemi (E-04)

```text
EgeMasraf için Masaüstü Web (1440x900) "E-04 Yönetici Onay Kuyruğu ve Talep İnceleme" ekranını tasarla. Kullanıcı rolü: Departman Yöneticisi (Selin Yılmaz, EGE-1003, Satış ve İş Geliştirme — SATIS).
[TASARIM DİLİ]: Sol 240px lacivert (#0F2D52) menü (Aktif: "E-04 Yönetici Onay Kuyruğu", diğer öğe: "E-06 Departman Bütçe Raporu"). Üst çubukta "Rol: Yonetici • SATIS" rozeti ve "Bütçe Raporu" düğmesi.
Ana içerik (Üst Bütçe Şeridi + Alt Master-Detail İki Sütun):
1. Üst Departman Bütçe Kartı: departman_adi ("Satış ve İş Geliştirme (SATIS)"), yonetici_adi ("Selin Yılmaz"), aylik_butce ("85.000,00 ₺"), Onaylı Harcama ("18.500,00 ₺"), Kalan Bütçe ("60.150,00 ₺"), yatay doluluk çubuğu ("%29,2 Normal").
2. Sol Sütun (%35 — "Departman Onay Kuyruğu"): Yonetici_Onayinda durumundaki 2 talep kartı — (Seçili) MSF-2026-0004 (Caner Kılıç, EGE-1008, 6.350,00 ₺, kehribar "Üst Limit Aşımı" ve "> 5.000 ₺" rozetleri) ve MSF-2026-0010 (Caner Kılıç, 2.400,00 ₺, yeşil "Kural Uyarısı Yok").
3. Sağ Sütun (%65 — Seçili Talep İnceleme: MSF-2026-0004):
   * Başlıkta talep_no, talep_turu ("Masraf"), durum ("Yonetici_Onayinda"), çalışan bilgisi (ad_soyad, sicil_no, unvan), talep_tarihi ve büyük toplam_tutar ("6.350,00 ₺").
   * Çalışanın masraf_talebi.aciklama metni ve kehribar "Sistem Kural Uyarıları (R5)" kutusu (K2 YEMEK üst limit aşımı + K4 >5.000 ₺ muhasebe ön incelemesi).
   * Harcama Kalemleri tablosu: harcama_tarihi, kategori_adi (ust_limit), satici_adi, belge_no, belge_ekli, tutar, kalem_aciklama.
   * Alt bölümde "Yönetici Onay / Ret Kararı" (onay_odeme, asama='Yonetici_Onayi'): onay_odeme.aciklama çok satırlı metin alanı ve sağ altta iki eylem düğmesi — kırmızı kenarlıklı "Reddet" ve yeşil (#0F766E) "Onayla ve Muhasebeye İlet".
Toplu onay onay kutusu veya başka departman filtresi EKLEME (yönetici yalnızca kendi departmanını görür).
```

#### Veri Sözlüğü Doğrulama ve Elle Yapılacak Kontrol Notu (E-04)
- **Kontrol Edilecekler:** Departman bütçe çubuğu (`aylik_butce`), çalışan bilgileri (`sicil_no`, `ad_soyad`, `unvan`), kalem listesi ve `onay_odeme.aciklama` karar kutusu eksiksiz olmalıdır.
- **Stitch Fazlalığı Varsa Silinecekler:** Yöneticinin `dekont_no` veya çalışan `iban` bilgisini görmesine gerek yoktur (bunlar `E-05` Muhasebe ekranına aittir); Stitch eklerse kaldırılmalıdır.

---

### Ekran E-05 — Muhasebe Kontrol ve Ödeme Ekranı (`ekranlar/E-05-muhasebe-odeme.png`)

#### Ekran Tanım Kartı (E-05)

| Özellik | Değer |
|---|---|
| **Ekran Kodu / Dosya** | `E-05` — `ekranlar/E-05-muhasebe-odeme.png` |
| **Kullanıcı Rolü** | Muhasebe Uzmanı (`Muhasebe`) |
| **Amaç** | Yönetici onaylı (`Muhasebe_Incelemede`) taleplerin fiş/belge ve çalışan IBAN doğrulamasını yaparak muhasebe onayı/redi vermek; `Onaylandi` durumundaki taleplerin EFT/havale sonrası banka `dekont_no` bilgisini girip ödemeyi (`Odendi`) tamamlamak. |
| **Veri Sözlüğü Alanları** | `departman`: `departman_adi`, `departman_kodu`, `aylik_butce` (O); `calisan`: `calisan_id`, `sicil_no`, `ad_soyad`, `unvan`, `iban`, `eposta` (O); `masraf_kategorisi`: `kategori_adi`, `ust_limit`, `belge_zorunlu` (O); `masraf_talebi`: `talep_id`, `talep_no`, `talep_turu`, `talep_tarihi`, `aciklama`, `toplam_tutar`, `durum` (O, G); `masraf_kalemi`: `kalem_id`, `harcama_tarihi`, `satici_adi`, `belge_no`, `tutar`, `belge_ekli`, `kalem_aciklama` (O); `onay_odeme`: `islem_id`, `talep_id`, `islem_yapan_id`, `asama`, `karar`, `islem_tarihi`, `aciklama`, `dekont_no` (O, Y). |
| **Eylem Düğmeleri ve Hedefler** | `Muhasebe Onayı Ver` (`durum → Onaylandi`), `Reddet` (`durum → Reddedildi`), `Ödemeyi Kaydet` (`dekont_no` zorunlu, `durum → Odendi`), `Bütçe Raporu` (→ `E-06`), `Kategori & Bütçe` (→ `E-07`) |
| **Karşılanan İhtiyaçlar** | `İ-09` |

#### Kopyala-Yapıştır Hazır Google Stitch İstemi (E-05)

```text
EgeMasraf için Masaüstü Web (1440x900) "E-05 Muhasebe Kontrol ve Ödeme Ekranı" tasarla. Kullanıcı rolü: Muhasebe Uzmanı (Zeynep Karaca, EGE-1004, MUH).
[TASARIM DİLİ]: Sol 240px lacivert (#0F2D52) menü (Aktif: "E-05 Muhasebe Kontrol & Ödeme", diğerleri: "E-06 Departman Bütçe Raporu", "E-07 Kategori & Bütçe Tanımları"). Üst çubukta "Rol: Muhasebe • MUH" rozeti, "Bütçe Raporu" ve "Kategori & Bütçe" düğmeleri.
Ana içerik:
1. Üst 4 KPI Kartı: Muhasebe İncelemesinde ("1 Talep / 6.350,00 ₺"), Ödeme Bekleyen Onaylandi ("1 Talep / 3.200,00 ₺"), Bu Ay Ödenen ("16.950,00 ₺ / 3 talep"), Ödeme Modu ("Manuel EFT + Zorunlu Dekont No").
2. Alt İki Sütunlu Master-Detail Yapı:
   - Sol Sütun (%36 — "Kontrol ve Ödeme Kuyruğu"): Sekmeler (Tümü, İnceleme, Ödeme). Liste sütunları: talep_no & ad_soyad/sicil_no, departman_kodu, toplam_tutar, durum rozeti. Örnek 3 satır: (Seçili) MSF-2026-0003 (Merve Özkan, LOJ, 3.200,00 ₺, Onaylandi), MSF-2026-0004 (Caner Kılıç, SATIS, 6.350,00 ₺, Muhasebe_Incelemede), MSF-2026-0007 (Merve Özkan, LOJ, 4.900,00 ₺, Odendi).
   - Sağ Sütun (%64 — Seçili Talep Kontrol ve Ödeme Paneli: MSF-2026-0003):
     * Üst bilgide talep_no, talep_turu, durum, çalışan (Merve Özkan, EGE-1007, Lojistik Uzmanı, LOJ) ve toplam_tutar ("3.200,00 ₺").
     * Yeşil vurgulu "Çalışan Kayıtlı Ödeme Hesabı" kutusu: 26 karakter TR IBAN monospaced ("TR58 0006 2000 9876 5432 1098 76") ve eposta ("merve.ozkan@egelojistik.com.tr").
     * Harcama Kalemleri & Belge tablosu (harcama_tarihi, kategori_adi/ust_limit, satici_adi, belge_no, belge_ekli, tutar, kalem_aciklama).
     * Önceki Onay İzi şeridi (onay_odeme geçmişi: Yonetici_Onayi Hakan Demirtaş → Muhasebe_Kontrol Zeynep Karaca).
     * Alt form: "Banka Dekont Numarası (dekont_no *)" giriş alanı ("DKT-202612-004"), "Muhasebe / Ödeme Açıklaması (aciklama)" alanı ve üç düğme: kırmızı kenarlıklı "Reddet", lacivert kenarlıklı "Muhasebe Onayı Ver", yeşil (#0F766E) "Ödemeyi Kaydet".
Banka API otomatik transfer düğmesi veya vergi numarası alanı EKLEME (ödeme bankadan yapılır, dekont_no sisteme işlenir).
```

#### Veri Sözlüğü Doğrulama ve Elle Yapılacak Kontrol Notu (E-05)
- **Kontrol Edilecekler:** `calisan.iban` (26 karakter TR), `onay_odeme.dekont_no` (en az 4 karakter kısıtı hatırlatmasıyla), önceki onay izi (`asama`, `karar`, `islem_tarihi`, `aciklama`) ve üç işlem düğmesi görünmelidir.
- **Stitch Fazlalığı Varsa Silinecekler:** *"Banka Hesabı Seç"*, *"Otomatik EFT Başlat"*, *"VKN / TCKN"* veya *"Yevmiye Fişi Oluştur"* gibi kapsam dışı ERP/banka alanları üretilirse silinmelidir.

---

### Ekran E-06 — Departman Bütçe ve Masraf Raporu (`R-01`) (`ekranlar/E-06-departman-raporu.png`)

#### Ekran Tanım Kartı (E-06)

| Özellik | Değer |
|---|---|
| **Ekran Kodu / Dosya** | `E-06` — `ekranlar/E-06-departman-raporu.png` |
| **Kullanıcı Rolü** | Departman Yöneticisi (`Yonetici` — kendi departmanı) ve Muhasebe Uzmanı (`Muhasebe` — 6 departmanın tamamı) |
| **Amaç** | Ana özet rapor olan **`R-01` Departman Bazlı Aylık Bütçe ve Masraf Özet Raporu**nu KPI kartları, istisna renkli bütçe gerçekleşme tablosu ve kategori yatay çubuk grafiğiyle sunmak; alt sekmelerde `R-02` ve `R-03` raporlarına geçiş sağlamak. |
| **Veri Sözlüğü Alanları** | `departman`: `departman_id`, `departman_kodu`, `departman_adi`, `aylik_butce`, `yonetici_adi` (O); `calisan`: `calisan_id`, `departman_id`, `ad_soyad` (O); `masraf_kategorisi`: `kategori_id`, `kategori_kodu`, `kategori_adi`, `ust_limit` (O); `masraf_talebi`: `talep_id`, `talep_no`, `talep_turu`, `talep_tarihi`, `toplam_tutar`, `durum` (O); `masraf_kalemi`: `kalem_id`, `kategori_id`, `harcama_tarihi`, `tutar`, `belge_ekli` (O); `onay_odeme`: `asama`, `karar`, `islem_tarihi`, `dekont_no` (O). *(Hesaplanan rapor çıktıları: `talep_sayisi`, `gerceklesen_harcama`, `kalan_butce`, `kullanim_yuzdesi`, `butce_durumu`.)* |
| **Eylem Düğmeleri ve Hedefler** | `Filtrele`, `PDF / CSV İndir`, `Geri Dön` (→ `E-04` / `E-05`) |
| **Karşılanan İhtiyaçlar** | `İ-11` |

#### Kopyala-Yapıştır Hazır Google Stitch İstemi (E-06)

```text
EgeMasraf için Masaüstü Web (1440x900) "E-06 Departman Bazlı Aylık Bütçe ve Masraf Özet Raporu (R-01)" ekranını tasarla. Kullanıcı rolü: Muhasebe Uzmanı / Departman Yöneticisi.
[TASARIM DİLİ]: Aynı sol 240px lacivert (#0F2D52) menü (Aktif: "E-06 Departman Bütçe Raporu"). Üst çubukta "Rapor Tarihi: 18.12.2026" rozeti, "Geri Dön" ve birincil lacivert "PDF / CSV İndir" düğmesi.
Ana içerik (4 blok):
1. Rapor Sekme ve Filtre Şeridi: Solda 3 rapor sekmesi ("R-01 Departman Bütçe Özeti" aktif, "R-02 Kategori ve Limit Analizi", "R-03 Onay & Dekont Dökümü"); sağda Dönem ("Aralık 2026"), Departman ("Tüm Departmanlar"), Talep Türü ("Masraf + Avans") seçicileri ve mavi "Filtrele" düğmesi.
2. 4 Özet KPI Kartı: Toplam Aylık Bütçe ("420.000,00 ₺ — 6 Departman"), Toplam Gerçekleşen Harcama ("328.405,00 ₺ — 340 talep"), Toplam Kalan Bütçe ("91.595,00 ₺"), Ortalama Bütçe Kullanımı ("%78,2 — 1 Uyarı, 1 Aşım").
3. Alt Sol Geniş Kart (%65) — "Departman Bütçe Gerçekleşme Tablosu (R-01)":
   * Sütunlar: Kod (departman_kodu), Departman / Yönetici (departman_adi, yonetici_adi), Talep, Aylık Bütçe (aylik_butce), Gerçekleşen, Kalan Bütçe, Kullanım % (yatay ilerleme çubuğu + yüzde), Durum (Normal yeşil / Uyarı kehribar ≥%80 / Aşım kırmızı >%100).
   * 6 departman satırı: SATIS (%104,1 Aşım, kırmızı satır), SAHA (%86,5 Uyarı, kehribar satır), LOJ (%74,2 Normal), BILGI (%62,2 Normal), IK (%48,6 Normal), MUH (%38,0 Normal). En altta koyu lacivert "GENEL TOPLAM" satırı (340 talep, 420.000,00 ₺, 328.405,00 ₺, 91.595,00 ₺, %78,2, Sayfa 1/1).
4. Alt Sağ Kart (%35) — "Kategori Bazlı Harcama Dağılımı": Yüregir Şekil 7.5'e uygun yatay çubuk grafiği (değerler ve % çubuk üzerinde): YAKIT 112.400 ₺ (%34,2), KONAK 84.600 ₺ (%25,8), SAHA 61.850 ₺ (%18,8), ULASIM 34.250 ₺ (%10,4), YEMEK 28.105 ₺ (%8,6), DIGER 7.200 ₺ (%2,2); altında kehribar "İstisna Özeti" kutusu.
Pasta grafiği yerine yatay çubuk grafiği kullan; harita veya döviz karşılaştırma widget'ı EKLEME.
```

#### Veri Sözlüğü Doğrulama ve Elle Yapılacak Kontrol Notu (E-06)
- **Kontrol Edilecekler:** Rapor başlığı, rapor tarihi, sayfa altı genel toplam satırı (`GENEL TOPLAM`), istisna vurguları (`≥ %80 Uyarı`, `> %100 Aşım`) ve 6 departmanın tamamı Çizelge 7.2 kurallarına uygun olmalıdır.
- **Stitch Fazlalığı Varsa Silinecekler:** Pasta grafiği, yıllık tahmin çizgisi veya bütçe dışı "Kar/Zarar" metriği üretilirse kaldırılmalıdır.

---

### Ekran E-07 — Kategori ve Bütçe Tanımları (`ekranlar/E-07-kategori-butce.png`)

#### Ekran Tanım Kartı (E-07)

| Özellik | Değer |
|---|---|
| **Ekran Kodu / Dosya** | `E-07` — `ekranlar/E-07-kategori-butce.png` |
| **Kullanıcı Rolü** | Muhasebe Uzmanı (`Muhasebe`) |
| **Amaç** | Masraf kategorilerinin üst limit (`ust_limit`) ve zorunlu belge (`belge_zorunlu`) kurallarını, departman aylık bütçelerini (`aylik_butce`) ve çalışan rol, TR IBAN ve hesap aktiflik (`aktif_mi`) kayıtlarını tek merkezden tanımlayıp güncellemek. |
| **Veri Sözlüğü Alanları** | `masraf_kategorisi`: `kategori_id`, `kategori_kodu`, `kategori_adi`, `ust_limit`, `belge_zorunlu` (O, Y, G); `departman`: `departman_id`, `departman_kodu`, `departman_adi`, `aylik_butce`, `yonetici_adi` (O, Y, G); `calisan`: `calisan_id`, `departman_id`, `sicil_no`, `ad_soyad`, `eposta`, `rol`, `unvan`, `iban`, `aktif_mi` (O, Y, G). |
| **Eylem Düğmeleri ve Hedefler** | `+ Yeni Kategori`, `Kategoriyi Kaydet`, `Bütçeyi Güncelle`, `Çalışan Güncelle`, `Muhasebeye Dön` (→ `E-05`) |
| **Karşılanan İhtiyaçlar** | `İ-12` |

#### Kopyala-Yapıştır Hazır Google Stitch İstemi (E-07)

```text
EgeMasraf için Masaüstü Web (1440x900) "E-07 Kategori Üst Limitleri, Departman Bütçeleri ve Çalışan Tanımları" ekranını tasarla. Kullanıcı rolü: Yalnızca Muhasebe Uzmanı (Zeynep Karaca).
[TASARIM DİLİ]: Aynı sol 240px lacivert (#0F2D52) menü (Aktif: "E-07 Kategori & Bütçe Tanımları"). Üst çubukta "Yetki: Yalnızca Muhasebe" rozeti, "Muhasebeye Dön" ve birincil lacivert "+ Yeni Kategori" düğmesi.
Ana içerik 3 yönetimsel tablo kartından oluşur (üstte yan yana 2 kart, altta tam genişlik 1 kart):
1. Üst Sol Kart "1. Masraf Kategorileri (masraf_kategorisi)" — sağ üstte yeşil "Kategoriyi Kaydet" düğmesi:
   * Sütunlar: kategori_kodu, kategori_adi, ust_limit (düzenlenebilir ₺ giriş kutusu), belge_zorunlu ("Zorunlu (1)" yeşil / "İsteğe Bağlı (0)" gri rozet).
   * 6 satır: YAKIT (4.000,00 ₺, 1), KONAK (6.000,00 ₺, 1), YEMEK (1.500,00 ₺, 1 — seçili satır), ULASIM (3.500,00 ₺, 1), SAHA (5.000,00 ₺, 1), DIGER (750,00 ₺, 0).
2. Üst Sağ Kart "2. Departman Aylık Bütçeleri (departman)" — alt başlıkta "Toplam: 420.000,00 ₺", sağ üstte yeşil "Bütçeyi Güncelle" düğmesi:
   * Sütunlar: departman_kodu, departman_adi, yonetici_adi, aylik_butce (düzenlenebilir ₺ giriş kutusu).
   * 6 satır: SAHA (Kerem Aydın, 120.000,00 ₺), LOJ (Hakan Demirtaş, 110.000,00 ₺), SATIS (Selin Yılmaz, 85.000,00 ₺), BILGI (Burak Kaya, 45.000,00 ₺), IK (Deniz Şahin, 35.000,00 ₺), MUH (Zeynep Karaca, 25.000,00 ₺).
3. Alt Tam Genişlik Kart "3. Çalışan Ödeme (IBAN), Rol ve Hesap Aktiflik Yönetimi (calisan)" — sağ üstte sicil/ad arama kutusu ve lacivert "Çalışan Güncelle" düğmesi:
   * Sütunlar: sicil_no, ad_soyad, departman_id (departman kodu), unvan, eposta, rol (Calisan / Yonetici / Muhasebe rozeti), iban (26 karakter TR monospaced), aktif_mi ("Aktif (1)" / "Pasif (0)" rozeti).
   * 5 örnek çalışan satırı: EGE-1001 Kerem Aydın (Yonetici), EGE-1004 Zeynep Karaca (Muhasebe), EGE-1006 Emre Arslan (Calisan), EGE-1007 Merve Özkan (Calisan), EGE-1008 Caner Kılıç (Calisan).
Silme (DELETE) düğmesi koyma (referans bütünlüğü gereği pasife alma aktif_mi=0 kullanılır); maaş veya SGK bilgisi EKLEME.
```

#### Veri Sözlüğü Doğrulama ve Elle Yapılacak Kontrol Notu (E-07)
- **Kontrol Edilecekler:** `calisan` tablosunun 9 alanının tamamı (`calisan_id` arka planda, diğer 8 alan ekranda), `departman` tablosunun 5 alanı ve `masraf_kategorisi` tablosunun 5 alanı düzenlenebilir biçimde görünmelidir.
- **Stitch Fazlalığı Varsa Silinecekler:** *"Çalışanı Sil"* çöp kutusu simgesi (SQLite `ON DELETE RESTRICT` kuralına aykırıdır; yalnızca `aktif_mi = 0` yapılmalıdır), *"Maaş"*, *"İşe Giriş Tarihi"* veya *"Telefon"* alanları eklenirse silinmelidir.

---

### Veri Sözlüğü – Ekran %100 Kapsam Doğrulama Özeti (44 / 44 Alan)

Aşağıdaki doğrulama tablosu, `veritabani/01-tablolar.sql` şemasındaki **6 tablo ve 44 alanın tamamının** `E-01`..`E-07` ekranları ve `R-01`..`R-03` raporları tarafından sıfır eksik ve sıfır fazlalıkla kapsandığını özetler:

| Tablo | Alan Sayısı | Kapsanan Ekranlar | Doğrulama |
|---|---:|---|---|
| `departman` | 5 | `E-02`, `E-03`, `E-04`, `E-05`, `E-06`, `E-07` | 5 / 5 (%100) |
| `calisan` | 9 | `E-01`, `E-02`, `E-03`, `E-04`, `E-05`, `E-06`, `E-07` | 9 / 9 (%100) |
| `masraf_kategorisi` | 5 | `E-03`, `E-04`, `E-05`, `E-06`, `E-07` | 5 / 5 (%100) |
| `masraf_talebi` | 8 | `E-02`, `E-03`, `E-04`, `E-05`, `E-06` | 8 / 8 (%100) |
| `masraf_kalemi` | 9 | `E-03`, `E-04`, `E-05`, `E-06` | 9 / 9 (%100) |
| `onay_odeme` | 8 | `E-02`, `E-04`, `E-05`, `E-06` | 8 / 8 (%100) |
| **TOPLAM** | **44** | **7 Ekran (`E-01..E-07`) + 3 Rapor (`R-01..R-03`)** | **44 / 44 (%100 — Eşleşmesiz Alan Yok)** |
