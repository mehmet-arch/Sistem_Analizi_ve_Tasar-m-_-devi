# Bölüm 2: Analiz (Aşama 2)

Analiz aşaması, mevcut iş sürecinin kantitatif ve kalitatif verilerle incelenmesini, kullanıcı ihtiyaçlarının belgelenmesini ve önerilen sistemin *"nasıl görüneceğinden"* ziyade **"ne yapacağının"** süreç ve veri modelleriyle ortaya konmasını amaçlar (Yüregir, 2001, Bölüm 6.1–6.3). Bu bölümde toplanan simüle saha verileri, numaralı İhtiyaç Analizi Raporu (`İ-01..İ-12`), dengeli süreç/veri diyagramları, karar tablosu, yapısal iş mantığı ve çapraz tutarlılık doğrulamaları sunulmaktadır.

## 2.1 Simüle Veri Toplama Özeti

Kurgusal kurum Ege Lojistik ve Mühendislik A.Ş. için kullanıcı ihtiyaçları, kaynak kitaptaki veri toplama kurallarına uygun biçimde tasarlanan **üç simülasyon tekniği** ile toplanmıştır. Tüm veri toplama belgeleri **SİMÜLASYON** etiketiyle Ekler bölümünde tam metin olarak sunulmakta olup temel bulgular **Tablo 2.1**'de özetlenmiştir.

**Tablo 2.1:** Simüle Veri Toplama Teknikleri ve Temel Bulgular Özeti *(SİMÜLASYON)*

| Kod & Teknik | Kitap Referansı | Kapsam / Katılımcı Profili (SİMÜLASYON) | Elde Edilen Kritik Bulgular | Ek Referansı |
|---|---|---|---|---|
| **G-1:** Simüle Görüşme *(Zorunlu)* | Çizelge 6.3 | **Zeynep Karaca** — Muhasebe ve Finans Kıdemli Uzmanı (6 yıl kıdem, İzmir Merkez Ofis); haftada 80–85 formu işleyen süreç sahibi. 8 önceden hazırlanmış soru (`S1..S8`). | Kâğıt `FR-MUH-04` ve WhatsApp/kargo akışında 9–12 iş günü gecikme; %14 eksik/hatalı fiş iadesi; yıllık ~48.000 TL mükerrer fiş riski; ay sonuna kadar bütçe körlüğü; 5.000 TL üzeri taleplerde muhasebe ön incelemesi ve `dekont_no` paylaşımı ihtiyacı. | **Ek-1** |
| **A-1..A-8:** Simüle Anket *(Zorunlu)* | Çizelge 6.5 | Veritabanındaki `calisan` kayıtlarıyla birebir uyumlu **10 kurgusal katılımcı (`K01..K10`)**: 3 Departman Yöneticisi, 2 Muhasebe Uzmanı, 5 Çalışan (İzmir, Manisa, Denizli). 8 kapalı uçlu soru. | En büyük darboğaz geri ödeme gecikmesi (%50) ve eksik fiş iadesi (%30); %90 anlık durum ve bütçe doluluğu izleme talebi; %80 çoklu kalem ve otomatik belge/limit kontrolü desteği (`K06`'nın acil saha harcamaları için esnek uyarı talebi); %70 5.000 TL kademeli onay desteği. | **Ek-2** |
| **B-1:** Belge İnceleme *(Seçmeli)* | Çizelge 6.8 | Mevcut kâğıt form **`FR-MUH-04`** ve haftalık izleme dosyası **`Masraf_Takip_2026.xlsx`**. | Tekrarlayan kalem satırları, serbest metin kategori adları (*"benzin"*, *"yakıt"*, *"akaryakıt"*), elle toplama hataları, her formda tekrar yazılan IBAN ve farklı aylarda kontrol edilemeyen fiş numaraları (3NF veri modeline doğrudan girdi). | **Ek-3** |

## 2.2 İhtiyaç Analizi Raporu

Simüle görüşme (`G-1`), simüle anket (`A-1..A-8`) ve belge inceleme (`B-1`) bulgularından türetilen **12 numaralı sistem ihtiyacı (`İ-01..İ-12`)**, Yüregir (2001, Bölüm 6.4.1, Çizelge 6.2) İhtiyaç Analizi Raporu yapısına uygun olarak **Tablo 2.2**'de listelenmiştir. Her ihtiyacın türü, önceliği, ilgili kullanıcı rolü, doğrulanan simülasyon kaynağı ve izlenebilirlik bağı açıkça belirtilmiştir.

**Tablo 2.2:** EgeMasraf Numaralı İhtiyaç Analizi Raporu (`İ-01` .. `İ-12`, Çizelge 6.2)

| İhtiyaç No | Tür | İhtiyaç Tanımı | Öncelik | İlgili Rol | Kaynak (Simülasyon) | İlgili Diyagram / Ekran / Test |
|---|---|---|---|---|---|---|
| **İ-01** | Güvenlik / İşlevsel | Rol bazlı giriş (`Calisan`, `Yonetici`, `Muhasebe`), aktif kullanıcı kontrolü (`aktif_mi = 1`) ve yetkiye göre ekran yönlendirmesi | Yüksek | Tüm Roller | Görüşme `G-1/S1, S8`; Anket `A-3` (%90) | VAD 1.0–5.0, VİD (`calisan`), `E-01`, `T-07` |
| **İ-02** | İşlevsel | Çalışanın `Masraf` veya `Avans` türünde yeni talep oluşturması, `Taslak` kaydetmesi ve onaya göndermesi | Yüksek | Çalışan | Görüşme `G-1/S1`; Belge `B-1` | İFAD 1.1, VAD 1.0, VİD (`masraf_talebi`), `E-03`, `T-01` |
| **İ-03** | İşlevsel | Tek talebe farklı kategorilerden birden fazla harcama kalemi eklenmesi ve `toplam_tutar` değerinin otomatik hesaplanması | Yüksek | Çalışan | Anket `A-4` (%80); Belge `B-1` | İFAD 1.1, VAD 1.0, VİD (`masraf_kalemi`), `E-03`, `T-01` |
| **İ-04** | İş Kuralı | Belge zorunlu kategorilerde (`belge_zorunlu = 1`) fiş ekli değilse veya `belge_no` eksikse gönderimin engellenmesi ve mükerrer fiş (`satici_adi`, `belge_no`) engeli | Yüksek | Çalışan / Sistem | Görüşme `G-1/S2, S3`; Anket `A-5` (%80) | İFAD 2.1, VAD 2.0, Akış `K1`, Karar Tablosu `R1`, `E-03`, `T-02`, `T-07` |
| **İ-05** | İş Kuralı | Her harcama kaleminin `masraf_kategorisi.ust_limit` ile denetlenmesi; aşım halinde gönderimi kilitlemeden ek gerekçe / üst limit uyarısı üretilmesi | Yüksek | Çalışan / Yönetici | Görüşme `G-1/S3`; Anket `A-5` (%80, `K06` notu) | İFAD 2.1, VAD 2.0, Akış `K2`, Karar Tablosu `R4–R5/R7`, `E-03`, `E-04`, `T-03` |
| **İ-06** | İş Kuralı | Departmanın ilgili aydaki toplam harcaması + talep tutarının `departman.aylik_butce` ile karşılaştırılması ve bütçe aşım uyarısı üretilmesi | Yüksek | Yönetici / Muhasebe | Görüşme `G-1/S4`; Anket `A-6` (%90) | İFAD 2.1, VAD 2.0–3.0, Akış `K3`, Karar Tablosu `R6–R7`, `E-03`, `E-04`, `T-04` |
| **İ-07** | İş Kuralı | `toplam_tutar ≤ 5.000 TL` ve kurallara tam uyan taleplerin standart yönetici onayına, `> 5.000 TL` veya bütçe uyarılı taleplerin kademeli muhasebe ön inceleme işaretiyle iletilmesi | Yüksek | Yönetici / Muhasebe | Görüşme `G-1/S5`; Anket `A-7` (%70) | İFAD 2.1, VAD 2.0, Akış `K4`, Karar Tablosu `R2–R7`, `E-03`, `E-04`, `T-01`, `T-05` |
| **İ-08** | İşlevsel | Departman Yöneticisinin kendi departmanına ait bekleyen talepleri kalemleriyle inceleyip açıklama ile onaylaması (`Muhasebe_Incelemede`) veya reddetmesi (`Reddedildi`) | Yüksek | Departman Yöneticisi | Görüşme `G-1/S1, S5`; Anket `A-6` (%90) | İFAD 2.2, VAD 3.0, VİD (`onay_odeme`), `E-04`, `T-06` |
| **İ-09** | İşlevsel | Muhasebe Uzmanının belge ve çalışan IBAN kontrolü sonrası onay (`Onaylandi`) / ret (`Reddedildi`) vermesi ve banka `dekont_no` girerek ödemeyi (`Odendi`) kaydetmesi | Yüksek | Muhasebe Uzmanı | Görüşme `G-1/S6`; Anket `A-8` (%30) | İFAD 3.1–3.2, VAD 4.0, VİD (`onay_odeme`), `E-05`, `T-06`, `T-07` |
| **İ-10** | İşlevsel | Çalışanın kendi taleplerinin güncel durumunu, onay/ret notlarını ve ödeme dekont numarasını anlık izlemesi; tüm aşamaların tarih ve kişi bazlı loglanması | Yüksek | Çalışan / Tüm Roller | Görüşme `G-1/S6`; Anket `A-3` (%90), `A-8` (%30) | İFAD 1.2, VAD 1.0, VİD (`masraf_talebi`, `onay_odeme`), `E-02`, `T-06` |
| **İ-11** | Raporlama | Yönetici ve Muhasebe için dönem/departman/kategori bazlı bütçe, gerçekleşen harcama, kalan bütçe ve kullanım yüzdesi raporu (`R-01..R-03`) üretilmesi | Orta | Yönetici / Muhasebe | Görüşme `G-1/S4, S7`; Anket `A-8` (%50, %20) | İFAD 4.1, VAD 5.0, `E-06`, `R-01..R-03`, `T-08` |
| **İ-12** | Yönetimsel | Muhasebe Uzmanının masraf kategorisi üst limitlerini, belge zorunluluğunu, departman aylık bütçelerini ve çalışan IBAN/aktiflik bilgilerini tanımlayıp güncellemesi | Orta | Muhasebe Uzmanı | Görüşme `G-1/S3, S7`; Belge `B-1` | İFAD 4.2, VAD 2.0, VİD (`departman`, `masraf_kategorisi`, `calisan`), `E-07`, `T-08` |

**Hizmet Seviyesi (SLA) ve Organizasyonel Etki Notu (Çizelge 6.2):** **Tablo 2.2**'deki ihtiyaçlar, tasarım ve kabul testleri için bağlayıcı ölçüt oluşturmaktadır. Yeni sistem mevcut departman hiyerarşisini değiştirmeden İzmir, Manisa ve Denizli ofisleri arasındaki kargo/ıslak imza beklemesini ortadan kaldıracak; rapor üretim süresini 2 günden 5 saniyenin altına indirecektir.

## 2.3 Analiz Diyagramları

Analiz aşamasında sistemin fonksiyonel ayrıştırması, veri akışları, veri modeli, kritik karar algoritması, nesne yönelimli sınıf yapısı ve rol etkileşimleri yedi tamamlayıcı diyagramla modellenmiştir.

### 2.3.1 İş Fonksiyonları Ayrıştırma Diyagramı (İFAD)

Yüregir (2001, Bölüm 6.4.2, Şekil 6.4) kurallarına göre 3 düzey olarak hazırlanan ve sistemde *"nasıl"* değil **"ne yapıldığını"** hiyerarşik biçimde gösteren İş Fonksiyonları Ayrıştırma Diyagramı **Şekil 2.1**'de sunulmaktadır.

![Şekil 2.1: EgeMasraf İş Fonksiyonları Ayrıştırma Diyagramı (İFAD)](../diyagramlar/02-ifad.png)

**Şekil 2.1**, *EgeMasraf Masraf ve Avans Yönetimi* kök fonksiyonunu **4 ana iş fonksiyonuna** (*1. Talep İşlemleri*, *2. Kontrol ve Onay İşlemleri*, *3. Muhasebe ve Ödeme İşlemleri*, *4. Raporlama ve Parametre Yönetimi*) ve toplam **8 alt iş fonksiyonuna** (`1.1`, `1.2`, `2.1`, `2.2`, `3.1`, `3.2`, `4.1`, `4.2`) ayrıştırmaktadır. Diyagram yalnızca fonksiyonel hiyerarşiyi gösterir, işlem sırası veya karar akışı içermez; 3. düzeydeki her alt fonksiyon, 1. Düzey VAD'daki beş süreçten (`1.0..5.0`) birine doğrudan eşlenmektedir.

**Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`

### 2.3.2 Veri Akış Diyagramı — 0. Düzey Bağlam Diyagramı

Sistemin dış çevreyle olan sınırını ve tüm giriş–çıkış veri akışlarını tek bir merkez süreç (`0 EgeMasraf`) etrafında gösteren Bağlam Diyagramı **Şekil 2.2**'de yer almaktadır (Yüregir, 2001, Bölüm 6.4.3, Şekil 6.5).

![Şekil 2.2: EgeMasraf 0. Düzey Bağlam Veri Akış Diyagramı (VAD)](../diyagramlar/03-vad-baglam.png)

**Şekil 2.2**, sistemle etkileşime giren **3 dış varlığı** (`Çalışan`, `Departman Yöneticisi`, `Muhasebe Uzmanı`) ve sistem sınırını geçen **12 dış veri akışını (`F1..F12`)** göstermektedir. VAD sözdizimi gereği diyagramda hiçbir karar kutusu, döngü veya dış varlıklar arası doğrudan bağlantı bulunmamaktadır; tüm akışların bir ucu `0 EgeMasraf` sürecine bağlıdır. Bu diyagramın kaynak kitap Şekil 6.5 ile birebir uyumlu standart **Gane-Sarson** notasyonlu (kare dış varlık, yatay başlıklı yuvarlatılmış süreç kutusu) çizimi `diyagramlar/drawio/03-vad-baglam-gane-sarson.drawio` dosyasında teslim paketine eklenmiştir.

**Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`

### 2.3.3 Veri Akış Diyagramı — 1. Düzey VAD ve Denge Doğrulaması

Bağlam diyagramındaki `0 EgeMasraf` sürecinin iç veri akışlarını, beş temel süreci (`1.0..5.0`) ve altı veri deposunu (`D1..D6`) açarak gösteren 1. Düzey VAD **Şekil 2.3**'te sunulmaktadır.

![Şekil 2.3: EgeMasraf 1. Düzey Veri Akış Diyagramı (VAD)](../diyagramlar/04-vad-duzey1.png)

**Şekil 2.3**, verinin `1.0 Talep ve Fiş Girişi`, `2.0 Bütçe ve Limit Kontrolü`, `3.0 Yönetici Onayı`, `4.0 Muhasebe İnceleme ve Ödeme` ve `5.0 Masraf ve Bütçe Raporlama` süreçleri ile `D1 Departmanlar`..`D6 Onay ve Ödeme Kayıtları` veri depoları arasındaki hareketini modellemektedir. Her veri akışının en az bir ucunda mutlaka bir süreç yer almakta; veri deposundan veri deposuna veya dış varlıktan doğrudan veri deposuna hiçbir ok çizilmemektedir. Standart **Gane-Sarson** notasyonlu (sağ ucu açık veri deposu sembollü) çizim `diyagramlar/drawio/04-vad-duzey1-gane-sarson.drawio` dosyasında mevcuttur.

**Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`

Yüregir (2001, Bölüm 6.4.3) **birebirlik (denge) kuralı** uyarınca 0. Düzey Bağlam Diyagramı ile 1. Düzey VAD arasındaki 12 dış veri akışının tamamının aynı ad ve yönde korunduğu **Tablo 2.3**'te doğrulanmıştır.

**Tablo 2.3:** 0. Düzey Bağlam VAD ↔ 1. Düzey VAD Denge Doğrulama Tablosu (12/12 Eşleşme)

| Akış Kodu | Kaynak → Hedef (0. Düzey) | Tam Veri Akışı Adı (0. Düzey = 1. Düzey) | Bağlandığı 1. Düzey Süreci | Denge Durumu |
|---|---|---|---|---|
| **F1** | `Çalışan` → `0 EgeMasraf` | `masraf/avans talep ve fiş bilgileri` | → `1.0 Talep ve Fiş Girişi` | Eşleşti |
| **F2** | `0 EgeMasraf` → `Çalışan` | `talep durumu ve dekont bilgisi` | `1.0 Talep ve Fiş Girişi` → | Eşleşti |
| **F3** | `0 EgeMasraf` → `Çalışan` | `belge/limit kontrol uyarısı` | `2.0 Bütçe ve Limit Kontrolü` → | Eşleşti |
| **F4** | `Departman Yöneticisi` → `0 EgeMasraf` | `yönetici onay/ret kararı` | → `3.0 Yönetici Onayı` | Eşleşti |
| **F5** | `0 EgeMasraf` → `Departman Yöneticisi` | `onay bekleyen talep ve bütçe özeti` | `3.0 Yönetici Onayı` → | Eşleşti |
| **F6** | `Departman Yöneticisi` → `0 EgeMasraf` | `departman rapor isteği` | → `5.0 Masraf ve Bütçe Raporlama` | Eşleşti |
| **F7** | `0 EgeMasraf` → `Departman Yöneticisi` | `departman bütçe ve masraf raporu` | `5.0 Masraf ve Bütçe Raporlama` → | Eşleşti |
| **F8** | `Muhasebe Uzmanı` → `0 EgeMasraf` | `kategori, bütçe ve çalışan parametreleri` | → `2.0 Bütçe ve Limit Kontrolü` | Eşleşti |
| **F9** | `Muhasebe Uzmanı` → `0 EgeMasraf` | `muhasebe kontrol ve ödeme dekontu` | → `4.0 Muhasebe İnceleme ve Ödeme` | Eşleşti |
| **F10** | `0 EgeMasraf` → `Muhasebe Uzmanı` | `onaylı ödeme kuyruğu ve belge özeti` | `4.0 Muhasebe İnceleme ve Ödeme` → | Eşleşti |
| **F11** | `Muhasebe Uzmanı` → `0 EgeMasraf` | `kurumsal rapor isteği` | → `5.0 Masraf ve Bütçe Raporlama` | Eşleşti |
| **F12** | `0 EgeMasraf` → `Muhasebe Uzmanı` | `kurumsal bütçe ve masraf raporu` | `5.0 Masraf ve Bütçe Raporlama` → | Eşleşti |

### 2.3.4 Varlık İlişki Diyagramı (VİD)

Sistemin kavramsal ve mantıksal veri modeli, 3. Normal Form (3NF) ilkelerine göre 6 varlık ve 6 bire-çok (`1:N`) ilişki ile **Şekil 2.4**'te modellenmiştir (Yüregir, 2001, Bölüm 6.4.4, Şekil 6.6).

![Şekil 2.4: EgeMasraf Varlık İlişki Diyagramı (VİD — 3NF)](../diyagramlar/05-er-diyagrami.png)

**Şekil 2.4**, `departman`, `calisan`, `masraf_kategorisi`, `masraf_talebi`, `masraf_kalemi` ve `onay_odeme` varlıklarını, tüm birincil (`PK`) ve yabancı (`FK`) anahtarlarını ve ilişki kardinalitelerini göstermektedir. `masraf_talebi` ile `masraf_kategorisi` arasındaki doğal çoka-çok (`M:N`) ilişki, **`masraf_kalemi`** ara varlığı ile iki adet bire-çok (`1:N`) ilişkiye çözülmüştür; böylece modelde hiçbir `M:N` ilişki bırakılmamıştır.

**Notasyon Eşleme Notu:** Kaynak kitap (Yüregir, 2001, Şekil 6.6) varlık-ilişki diyagramında *kaz ayağı (crow's foot)* sembolü (`1 —< çok`) ile `*` (Birincil Anahtar) ve `**` (Yabancı Anahtar) gösterimini kullanmakta olup geleneksel Chen notasyonundaki `1:N` ilişkilerine karşılık gelmektedir; **Şekil 2.4**'te kullanılan Mermaid `erDiagram` notasyonundaki `||--o{` (zorunlu bir, sıfır veya çok), `||--|{` (zorunlu bir, en az bir veya çok), `PK` ve `FK` işaretleri kaynak kitabın kaz ayağı notasyonuyla ve Chen `1:N` kardinalite anlamıyla birebir örtüşmektedir.

**Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`

### 2.3.5 Akış Çizelgesi (Talep Gönderim ve Kural Değerlendirme Algoritması)

Sistemin en kritik iş kuralı olan *"Masraf / Avans Talebi Gönderim ve Onay Değerlendirme Algoritması"*, Yüregir (2001, Bölüm 6.4.7, Şekil 6.11) sembol standartlarına uygun olarak **Şekil 2.5**'teki akış çizelgesiyle modellenmiştir.

![Şekil 2.5: Masraf ve Avans Talebi Gönderim ve Kural Değerlendirme Akış Çizelgesi](../diyagramlar/06-akis-cizelgesi.png)

**Şekil 2.5**, bir talep onaya gönderildiğinde sırasıyla dört karar düğümünün denetlendiğini göstermektedir: **K1** zorunlu belge ve `belge_no` eksikse işlem doğrudan engellenir ve talep `Taslak` durumunda bırakılır (`A4`); belge tam ise **K2** kategori `ust_limit` aşımında ek gerekçe uyarısı (`A2`), **K3** departman `aylik_butce` aşımında ve **K4** `toplam_tutar > 5.000 TL` durumunda muhasebe ön inceleme işareti (`A3`) eklenerek talep `Yonetici_Onayinda` durumuna geçirilir (`A1`). Bu algoritmadaki dört karar koşulunun tamamı Bölüm 2.4'teki Karar Tablosu, Bölüm 3'teki Karar Ağacı ve Bölüm 4'teki `T-01..T-05` test senaryolarıyla birebir eşleşmektedir.

**Karşılanan İhtiyaçlar:** `İ-04`, `İ-05`, `İ-06`, `İ-07`

### 2.3.6 UML Sınıf Diyagramı *(Seçmeli — Kitap Bölüm 10.3)*

Kaynak kitapta Coad ve Yourdon (1991) üç bölmeli *Sınıf-&-Nesne* yaklaşımıyla açıklanan Nesne Yönelimli Metodoloji'nin (Yüregir, 2001, Bölüm 10.3, Şekil 10.5) güncel standardı olan **UML Sınıf Diyagramı**, **Şekil 2.6**'da verilmiştir.

![Şekil 2.6: EgeMasraf UML Sınıf Diyagramı](../diyagramlar/09-uml-sinif.png)

**Şekil 2.6**, veri modelindeki altı varlığı (`Departman`, `Calisan`, `MasrafKategorisi`, `MasrafTalebi`, `MasrafKalemi`, `OnayOdeme`) özel (`-`) öznitelikleri ve genel (`+`) iş metotlarıyla (`kalanButceHesapla`, `kimlikDogrula`, `limitKontrolEt`, `toplamTutarHesapla`, `onayaGonder`, `belgeGecerliMi`, `odemeDekontKaydet`) paketleyerek (enkapsülasyon) nesne yönelimli yazılım katmanına doğrudan geçiş imkânı sunar. `MasrafTalebi` ile `MasrafKalemi` arasındaki yaşam döngüsü bağımlılığı bileşim (`*--`) ilişkisiyle temsil edilmiştir.

**Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`

### 2.3.7 Rol Aktivite Diyagramı — RAD *(Seçmeli — Kitap 6.4.5, Şekil 6.8)*

Süreçte üç farklı kullanıcı rolünün el değiştiren sorumluluklarını ve karşılıklı etkileşim noktalarını *"kim, neyi, kiminle yapar"* perspektifiyle göstermek amacıyla Huckvale ve Ould (1995) ile Yüregir (2001, Bölüm 6.4.5, Şekil 6.8) notasyonuna uygun **Rol Aktivite Diyagramı (RAD)** hazırlanmıştır. Standart RAD sembollerini (rol çerçevesi, siyah iç eylem karesi, beyaz karşılıklı etkileşim karesi ve alternatif karar üçgenleri) içeren çizim `diyagramlar/drawio/11-rol-aktivite-diyagrami.drawio` dosyasında teslim edilmekte olup üç rol arasındaki el değiştirme zinciri **Tablo 2.4**'te özetlenmektedir.

**Tablo 2.4:** Rol Aktivite Diyagramı (RAD) Rol–Eylem–Etkileşim Özeti (Şekil 6.8)

| Aşama | Aktif Rol | İç Eylem (Rol Sorumluluğu) | Karşılıklı Etkileşim / Karar Dallanması |
|---|---|---|---|
| **1. Talep Oluşturma** | `Çalışan` | Talep başlığı (`Masraf`/`Avans`) ve harcama kalemlerini girer, fiş numarası ekler. | Onaya Gönder → Sistem `K1..K4` kontrolü yapar; eksik belgede `Çalışan`'a döner (`Taslak`), geçerse `Departman Yöneticisi`'ne iletilir (`Yonetici_Onayinda`). |
| **2. Yönetici İncelemesi** | `Departman Yöneticisi` | Departman bütçe doluluğunu, kalemleri ve kural uyarılarını inceler. | **Ret:** `Reddedildi` kararı ve gerekçe `Çalışan`'a iletilir.<br>**Onay:** `Muhasebe_Incelemede` durumuna alınarak `Muhasebe Uzmanı`'na aktarılır. |
| **3. Muhasebe Kontrolü** | `Muhasebe Uzmanı` | Fiş belgelerini, kategori limitlerini ve çalışan IBAN bilgisini doğrular. | **Ret:** `Reddedildi` kararı ve gerekçe `Çalışan`'a iletilir.<br>**Onay:** Talep `Onaylandi` durumuna alınır ve ödeme sırasına girer. |
| **4. Ödeme ve Kapanış** | `Muhasebe Uzmanı` → `Çalışan` | Banka EFT/havalesi sonrası `dekont_no` sisteme girilir (`Odendi`). | `Çalışan` kendi panelinde (`E-02`) `Odendi` durumunu ve banka dekont numarasını görüntüler. |

**Karşılanan İhtiyaçlar:** `İ-02`, `İ-04`, `İ-07`, `İ-08`, `İ-09`, `İ-10`

## 2.4 Karar Tablosu

Talep gönderim sürecindeki dört mantıksal koşulun (`K1..K4`) tüm olası bileşimlerinin (2⁴ = **16 kombinasyon**) çakışma ve boşluk olmaksızın hangi eylemleri (`A1..A4`) tetiklediğini göstermek için Yüregir (2001, Bölüm 6.4.13, Şekil 6.18) formatında **Karar Tablosu** oluşturulmuştur. Sadeleştirilmiş **7 kurallı** karar matrisi **Tablo 2.5**'te sunulmaktadır.

**Tablo 2.5:** Masraf / Avans Talebi Gönderim ve Onay Değerlendirme Karar Tablosu (Şekil 6.18)

| Koşullar ve Eylemler | R1 (8 kom.) | R2 (1 kom.) | R3 (1 kom.) | R4 (1 kom.) | R5 (1 kom.) | R6 (2 kom.) | R7 (2 kom.) |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| **K1:** Zorunlu belge (`belge_zorunlu = 1`) ve `belge_no` eksiksiz mi? | **H** | E | E | E | E | E | E |
| **K2:** Tüm kalemler kategori `ust_limit` dahilinde mi? | — | E | E | **H** | **H** | E | **H** |
| **K3:** Departman `aylik_butce` yeterli mi? | — | E | E | E | E | **H** | **H** |
| **K4:** Talep `toplam_tutar ≤ 5.000 TL` mi? | — | E | **H** | E | **H** | — | — |
| **A1:** Otomatik Yöneticiye İlet (`durum = 'Yonetici_Onayinda'`) | | **X** | **X** | **X** | **X** | **X** | **X** |
| **A2:** Ek Gerekçe / Kategori Üst Limit Uyarısı İşaretle | | | | **X** | **X** | | **X** |
| **A3:** Muhasebe Ön İnceleme İşareti Ekle (Bütçe Aşımı / > 5.000 TL) | | | **X** | | **X** | **X** | **X** |
| **A4:** Direkt Ret / Eksik Belge İadesi (`durum = 'Taslak'`) | **X** | | | | | | |

**Tablo 2.5**'teki kuralların kapsadığı kombinasyon toplamı `8 + 1 + 1 + 1 + 1 + 2 + 2 = 16 = 2⁴` olup tüm mantıksal olasılıklar eksiksiz kapsanmıştır. Özellikle `K1 = H` durumunda diğer koşulların sonucu değiştirmediği (`—`), `K3 = H` (departman bütçe aşımı) durumunda ise tutarın 5.000 TL altında ya da üstünde olmasından bağımsız olarak `A3` (Muhasebe Ön İnceleme) eyleminin zaten tetiklendiği görülmektedir.

**Karşılanan İhtiyaçlar:** `İ-04`, `İ-05`, `İ-06`, `İ-07`

## 2.5 Yapısal Türkçe / Yapısal İngilizce İş Kuralı Mantığı *(Seçmeli — Kitap 6.4.14)*

McLeod (1993) ve Yüregir (2001, Bölüm 6.4.14) standardına uygun olarak, **Şekil 2.5** ve **Tablo 2.5**'te tanımlanan talep gönderim, belge/limit kontrolü ve bütçe değerlendirme algoritmasının sahte kod (pseudocode) karşılığı aşağıda verilmiştir:

```text
START TALEP_GONDERIM_VE_KURAL_KONTROLU (talep_id)
    READ masraf_talebi (talep_id, calisan_id, toplam_tutar, durum)
    READ calisan (calisan_id -> departman_id)
    READ departman (departman_id -> aylik_butce)
    READ masraf_kalemi_listesi WHERE talep_id = masraf_talebi.talep_id

    SET eksik_belge_var = FALSE
    SET ust_limit_asildi = FALSE
    SET toplam_hesap = 0.00
    SET uyari_listesi = []

    DO WHILE (masraf_kalemi_listesi içinde okunmamış kalem var)
        READ kalem (kategori_id, tutar, belge_ekli, belge_no, satici_adi)
        READ masraf_kategorisi (kategori_id -> ust_limit, belge_zorunlu)
        COMPUTE toplam_hesap = toplam_hesap + kalem.tutar

        IF (masraf_kategorisi.belge_zorunlu = 1 AND (kalem.belge_ekli = 0 OR kalem.belge_no IS NULL)) THEN
            SET eksik_belge_var = TRUE
        END IF

        IF (kalem.tutar > masraf_kategorisi.ust_limit) THEN
            SET ust_limit_asildi = TRUE
        END IF
    END DO

    /* K1: Zorunlu belge kontrolü (Kural R1 -> Eylem A4) */
    IF (eksik_belge_var = TRUE) THEN
        WRITE "HATA: Zorunlu belge veya belge_no eksik. Talep Taslak durumunda bırakıldı."
        UPDATE masraf_talebi SET toplam_tutar = toplam_hesap, durum = 'Taslak'
        STOP
    END IF

    /* K2: Kategori üst limit kontrolü (Kurallar R4, R5, R7 -> Eylem A2) */
    IF (ust_limit_asildi = TRUE) THEN
        APPEND uyari_listesi, "UST_LIMIT_ASIMI: Ek gerekçe ve yönetici incelemesi gerekli (A2)"
    END IF

    /* K3: Departman aylık bütçe kontrolü (Kurallar R6, R7 -> Eylem A3) */
    COMPUTE departman_aylik_harcama = SUM(masraf_talebi.toplam_tutar)
            WHERE departman_id = calisan.departman_id
              AND durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
              AND strftime('%Y-%m', talep_tarihi) = strftime('%Y-%m', masraf_talebi.talep_tarihi)

    IF (departman_aylik_harcama + toplam_hesap > departman.aylik_butce) THEN
        APPEND uyari_listesi, "BUTCE_ASIMI: Muhasebe Ön İnceleme İşareti (A3)"
    END IF

    /* K4: 5.000 TL kademeli onay eşiği (Kurallar R3, R5 -> Eylem A3) */
    IF (toplam_hesap > 5000.00) THEN
        APPEND uyari_listesi, "YUKSEK_TUTAR_>5000TL: Muhasebe Ön İnceleme İşareti (A3)"
    END IF

    /* Eylem A1: Talebi yönetici onay kuyruğuna ilet */
    UPDATE masraf_talebi SET toplam_tutar = toplam_hesap, durum = 'Yonetici_Onayinda'
    WRITE "Talep yönetici onayına iletildi.", uyari_listesi
STOP
```

## 2.6 Veri Sözlüğü Özeti ve Analiz Tutarlılık Kontrolü

Kaynak kitaptaki **Şekil 6.7** Veri Sözlüğü üst bilgi yapısına (varlık hacmi ve aylık dinamizm) uygun olarak her varlığın özet profili ve analiz diyagramları arası çapraz eşleşmesi **Tablo 2.6**'da sunulmaktadır. 6 tablo ve **44 alanın** tamamını SQLite veri tipleri, uzunluk/CHECK/UNIQUE kısıtları, `NULL` kuralları ve varsayılan değerleriyle birlikte içeren **Tam Fiziksel Veri Sözlüğü** ile `0NF → 1NF → 2NF → 3NF` normalizasyon adımları, tekrarı önlemek ve doğrudan SQL şemasıyla ilişkilendirmek amacıyla **Bölüm 4.1**'de ayrıntılı biçimde yer almaktadır.

**Tablo 2.6:** Veri Sözlüğü Varlık Özeti (Şekil 6.7) ve Analiz Diyagramları Çapraz Tutarlılık Matrisi

| VAD Veri Deposu | VİD Varlığı (Tablo) | Alan Sayısı | Min / Maks Kayıt (Şekil 6.7) | Aylık İlave / Değişiklik | Okuyan VAD Süreçleri | Yazan VAD Süreçleri | İlgili İFAD Alt Fonksiyonları |
|---|---|---:|---:|---:|---|---|---|
| **`D1 Departmanlar`** | `departman` | 5 | 6 / 20 | 0 / 1 | 2.0, 3.0, 5.0 | 2.0 | `2.1`, `2.2`, `4.1`, `4.2` |
| **`D2 Çalışanlar`** | `calisan` | 9 | 10 / 250 | 3 / 5 | 1.0, 3.0, 4.0, 5.0 | 2.0 | `1.1`, `2.2`, `3.1`, `4.1`, `4.2` |
| **`D3 Masraf Kategorileri`** | `masraf_kategorisi` | 5 | 6 / 25 | 0 / 2 | 1.0, 2.0, 5.0 | 2.0 | `1.1`, `2.1`, `4.1`, `4.2` |
| **`D4 Masraf Talepleri`** | `masraf_talebi` | 8 | 8 / 15.000 | 340 / 680 | 1.0, 2.0, 3.0, 4.0, 5.0 | 1.0, 2.0, 3.0, 4.0 | `1.1`, `1.2`, `2.1`, `2.2`, `3.1`, `3.2`, `4.1` |
| **`D5 Masraf Kalemleri`** | `masraf_kalemi` | 9 | 14 / 45.000 | 680 / 60 | 2.0, 3.0, 4.0, 5.0 | 1.0 | `1.1`, `2.1`, `2.2`, `3.1`, `4.1` |
| **`D6 Onay ve Ödeme Kayıtları`** | `onay_odeme` | 8 | 10 / 45.000 | 950 / 0 | 1.0, 4.0, 5.0 | 3.0, 4.0 | `1.2`, `2.2`, `3.1`, `3.2`, `4.1` |
| **Toplam (6 Varlık)** | **6 Tablo (3NF)** | **44 Alan** | — | — | **5 Süreç Tam Kapsam** | **Tümü Yazılır** | **8 Alt Fonksiyon Tam Kapsam** |

**Analiz Tutarlılık Doğrulaması:** **Tablo 2.3** ve **Tablo 2.6** üzerinden dört temel analiz tutarlılık kuralı eksiksiz doğrulanmıştır:
1. **Bağlam ↔ 1. Düzey VAD Dengesi:** `F1..F12` dış akışlarının 12'si de her iki düzeyde aynı ad ve yönde mevcuttur.
2. **VAD Veri Depoları ↔ VİD Varlıkları:** `D1..D6` veri depoları, 3NF VİD'deki 6 tabloyla 1'e 1 eşleşmektedir; karşılıksız depo veya varlık yoktur.
3. **1. Düzey VAD Süreçleri ↔ İFAD Fonksiyonları:** `1.0..5.0` süreçlerinin tamamı İFAD'daki 3. düzey alt iş fonksiyonlarına karşılık gelmektedir.
4. **İhtiyaç İzlenebilirliği:** `İ-01..İ-12` numaralı tüm ihtiyaçlar en az bir analiz diyagramı, bir tasarım ekranı/raporu ve bir doğrulama testiyle ilişkilendirilmiştir.
