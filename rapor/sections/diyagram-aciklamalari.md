# EgeMasraf — Diyagram Kataloğu ve Açıklamaları

Bu bölüm, **EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi** için hazırlanan tüm Mermaid (`.mmd`), yüksek çözünürlüklü görsel (`.png`, `.svg`) ve standart draw.io (`.drawio`) diyagramlarının dosya adlarını, akademik başlıklarını, 2–3 cümlelik açıklamalarını ve karşıladıkları numaralı ihtiyaçları (`İ-01` .. `İ-12`) tek bir başvuru dizini halinde sunar.

## Diyagram Envanteri ve Tutarlılık Özeti

| No | Kaynak Dosya | Görsel Çıktılar | Başlık | Kitap Referansı | Karşılanan İhtiyaçlar |
|---|---|---|---|---|---|
| 01 | `diyagramlar/01-gantt.mmd` | `01-gantt.png`, `.svg` | Proje Takvimi (Gantt Şeması) | 5.4.14, Çizelge 5.6 | Proje Planlama (Tüm Aşamalar) |
| 02 | `diyagramlar/02-ifad.mmd` | `02-ifad.png`, `.svg` | İş Fonksiyonları Ayrıştırma Diyagramı (İFAD) | 6.4.2, Şekil 6.4 | `İ-01` .. `İ-12` |
| 03 | `diyagramlar/03-vad-baglam.mmd` | `03-vad-baglam.png`, `.svg` | 0. Düzey Bağlam Veri Akış Diyagramı | 6.4.3, Şekil 6.5 | `İ-01` .. `İ-12` |
| 04 | `diyagramlar/04-vad-duzey1.mmd` | `04-vad-duzey1.png`, `.svg` | 1. Düzey Veri Akış Diyagramı (1. Düzey VAD) | 6.4.3, Şekil 6.5 | `İ-01` .. `İ-12` |
| 05 | `diyagramlar/05-er-diyagrami.mmd` | `05-er-diyagrami.png`, `.svg` | Varlık İlişki Diyagramı (VİD — 3NF) | 6.4.4, Şekil 6.6 | `İ-01`..`İ-06`, `İ-08`..`İ-12` |
| 06 | `diyagramlar/06-akis-cizelgesi.mmd` | `06-akis-cizelgesi.png`, `.svg` | Masraf/Avans Gönderim ve Onay Akış Çizelgesi | 6.4.7, Şekil 6.11 | `İ-04`, `İ-05`, `İ-06`, `İ-07` |
| 07 | `diyagramlar/07-ekran-hiyerarsisi.mmd` | `07-ekran-hiyerarsisi.png`, `.svg` | Ekran Hiyerarşi Diyagramı (`E-01..E-07`) | 7.4.1, Şekil 7.3 | `İ-01` .. `İ-12` |
| 08 | `diyagramlar/08-karar-agaci.mmd` | `08-karar-agaci.png`, `.svg` | Onay ve Yönlendirme Karar Ağacı (Seçmeli) | 7.4.2, Şekil 7.6 | `İ-04`, `İ-05`, `İ-06`, `İ-07` |
| 09 | `diyagramlar/09-uml-sinif.mmd` | `09-uml-sinif.png`, `.svg` | UML Sınıf Diyagramı (Seçmeli) | Bölüm 10.3 | `İ-01` .. `İ-12` |
| 10 | `diyagramlar/10-sistem-konfigurasyonu.mmd` | `10-sistem-konfigurasyonu.png`, `.svg` | 3 Katmanlı Sistem Konfigürasyonu (Seçmeli) | 3.5.3, Çizelge 7.9 | `İ-01` .. `İ-12` |
| 11a | `diyagramlar/drawio/03-vad-baglam-gane-sarson.drawio` | Standart draw.io XML | Bağlam VAD — Gane-Sarson Notasyonu | 6.4.3, Şekil 6.5 | `İ-01` .. `İ-12` |
| 11b | `diyagramlar/drawio/04-vad-duzey1-gane-sarson.drawio` | Standart draw.io XML | 1. Düzey VAD — Gane-Sarson Notasyonu | 6.4.3, Şekil 6.5 | `İ-01` .. `İ-12` |
| 11c | `diyagramlar/drawio/11-rol-aktivite-diyagrami.drawio` | `drawio/11-rol-aktivite-diyagrami.png`, `.svg` | Rol Aktivite Diyagramı — RAD (Seçmeli) | 6.4.5, Şekil 6.8 | `İ-02`, `İ-04` .. `İ-10` |

---

## 1. Proje Takvimi — Gantt Şeması (`diyagramlar/01-gantt.mmd` / `01-gantt.png`)

**Başlık:** Şekil 1 — EgeMasraf 8 Saatlik Proje Takvimi (Gantt Şeması)

Bu Gantt şeması, EgeMasraf Sistem Tasarım Dosyası'nın 18.12.2026 tarihindeki 2 saatlik ilk ders oturumu, 18–24.12.2026 dönemindeki 4 saatlik ders dışı çalışma bloğu ve 25.12.2026 tarihindeki 2 saatlik final ders oturumu boyunca toplam 480 dakikada (8 saat) tamamlanmasını planlar. Planlama (Aşama 1 ara teslimi), analiz ve tasarım diyagramları, Google Stitch ekran prototipleri, SQLite veritabanı kurulumu, test çalıştırması ve final sunumu bağımlılık sırasıyla ve dönüm noktalarıyla gösterilmiştir.

* **Karşılanan İhtiyaçlar / Kapsam:** Aşama 1–4 Proje Yönetimi ve Takvim Kontrolü (Yüregir 5.4.14, Çizelge 5.6).

---

## 2. İş Fonksiyonları Ayrıştırma Diyagramı — İFAD (`diyagramlar/02-ifad.mmd` / `02-ifad.png`)

**Başlık:** Şekil 2 — EgeMasraf 3 Düzeyli İş Fonksiyonları Ayrıştırma Diyagramı (İFAD)

İFAD, EgeMasraf sisteminin "nasıl" değil "ne" yaptığını Yüregir Şekil 6.4 kurallarına uygun olarak üç hiyerarşik düzeyde (kök, 4 ana fonksiyon ve 8 alt iş fonksiyonu) ayrıştırır. Diyagramda yer alan her 3. düzey alt fonksiyon, 1. Düzey Veri Akış Diyagramındaki beş temel süreçle (`1.0 Talep ve Fiş Girişi`, `2.0 Bütçe ve Limit Kontrolü`, `3.0 Yönetici Onayı`, `4.0 Muhasebe İnceleme ve Ödeme`, `5.0 Masraf ve Bütçe Raporlama`) birebir eşleştirilmiştir. Bu yapı, süreç modellemesine geçilmeden önce iş kapsamının eksiksiz ve çakışmasız biçimde bölünmesini güvence altına alır.

* **Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`.

---

## 3. 0. Düzey Bağlam Veri Akış Diyagramı (`diyagramlar/03-vad-baglam.mmd` / `03-vad-baglam.png` ve `drawio/03-vad-baglam-gane-sarson.drawio`)

**Başlık:** Şekil 3 — EgeMasraf 0. Düzey Bağlam Veri Akış Diyagramı (Bağlam VAD)

Bağlam VAD, EgeMasraf sistemini tek bir merkez süreç (`0 EgeMasraf`) olarak çerçeveleyerek sistem sınırını ve dış çevresiyle kurduğu tüm veri alışverişini tanımlar. Sistemin üç dış varlığı olan **Çalışan**, **Departman Yöneticisi** ve **Muhasebe Uzmanı** ile merkez süreç arasındaki 12 dış veri akışı (`F1`–`F12`) karar kutusu, döngü veya dış varlıklar arası doğrudan bağlantı olmaksızın açıkça adlandırılmıştır. Aynı diyagramın Yüregir Şekil 6.5'teki gerçek Gane-Sarson notasyonuna (kare dış varlıklar ve üst şeritli yuvarlatılmış süreç kutusu) sahip düzenlenebilir sürümü `diyagramlar/drawio/03-vad-baglam-gane-sarson.drawio` dosyasında yer almaktadır.

* **Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`.

---

## 4. 1. Düzey Veri Akış Diyagramı (`diyagramlar/04-vad-duzey1.mmd` / `04-vad-duzey1.png` ve `drawio/04-vad-duzey1-gane-sarson.drawio`)

**Başlık:** Şekil 4 — EgeMasraf 1. Düzey Veri Akış Diyagramı (1. Düzey VAD)

1. Düzey VAD, merkez sistem sürecini beş alt sürece (`1.0`–`5.0`) ayrıştırarak bu süreçlerin altı veri deposu (`D1 Departmanlar` .. `D6 Onay ve Ödeme Kayıtları`) ile gerçekleştirdiği tüm okuma/yazma akışlarını ve süreçler arası veri geçişlerini modeller. Denge kuralı gereği 0. Düzey Bağlam VAD'daki 12 dış akışın tamamı (`F1`–`F12`) birebir aynı ad ve yönde korunmuş; hiçbir dış varlık doğrudan veri deposuna veya başka bir dış varlığa, hiçbir veri deposu da başka bir veri deposuna bağlanmamıştır. Her veri deposu (`D1`–`D6`), Varlık İlişki Diyagramındaki altı 3NF veritabanı tablosuyla birebir eşleşmekte olup Gane-Sarson notasyonlu sağ ucu açık veri depolu sürümü `diyagramlar/drawio/04-vad-duzey1-gane-sarson.drawio` dosyasında sunulmuştur.

* **Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`.

---

## 5. Varlık İlişki Diyagramı — VİD (`diyagramlar/05-er-diyagrami.mmd` / `05-er-diyagrami.png`)

**Başlık:** Şekil 5 — EgeMasraf Varlık İlişki Diyagramı (VİD — 3NF, Kaz Ayağı Notasyonu)

Varlık İlişki Diyagramı, sistemin üçüncü normal formda (3NF) tasarlanan altı ilişkisel varlığını (`departman`, `calisan`, `masraf_kategorisi`, `masraf_talebi`, `masraf_kalemi`, `onay_odeme`), toplam 44 fiziksel veri sözlüğü alanını, birincil/yabancı/tekil anahtarları (`PK`, `FK`, `UK`) ve altı adet bire-çok (`1:N`) ilişkiyi bütünlük kurallarıyla birlikte gösterir. `masraf_talebi` ile `masraf_kategorisi` arasındaki doğal çoka-çok (`M:N`) ilişki, ara varlık olan **`masraf_kalemi`** ile iki ayrı `1:N` ilişkiye çözülerek veri tekrarı ve güncelleme anomalileri ortadan kaldırılmıştır.

> **Notasyon Eşlemesi (Yüregir Şekil 6.6 / Chen ↔ Mermaid Kaz Ayağı):** Kaynak kitap (Yüregir, 2001, Şekil 6.6) varlıklar arası ilişkilerde Kaz Ayağı (`1 —< çok`) ve anahtar işaretlemesinde `*` (birincil anahtar) / `**` (yabancı anahtar) notasyonunu kullanmakta olup klasik Chen notasyonundaki `1:N` ilişkilerinin de güncel karşılığı olan Mermaid `erDiagram` kaz ayağı sembolleri (`||--|{` zorunlu `1 : 1..N`, `||--o{` zorunlu `1 : 0..N`, `PK`, `FK`, `UK`) bu standartla birebir örtüşmektedir.

* **Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`.

---

## 6. Akış Çizelgesi — Kritik İş Kuralı Algoritması (`diyagramlar/06-akis-cizelgesi.mmd` / `06-akis-cizelgesi.png`)

**Başlık:** Şekil 6 — Masraf / Avans Talebi Gönderim ve Onay Değerlendirme Akış Çizelgesi

Bu algoritma akış çizelgesi (Yüregir Şekil 6.11), bir çalışanın masraf veya iş avansı talebini onaya gönderdiği anda sistemin yürüttüğü dört aşamalı otomatik denetim mantığını (`K1` zorunlu belge ve `belge_no` kontrolü, `K2` kategori `ust_limit` kontrolü, `K3` departman `aylik_butce` yeterliliği ve `K4` 5.000 TL yüksek tutar eşiği) gösterir. Zorunlu belgesi eksik olan talepler `A4` eylemiyle engellenip `Taslak` durumunda tutulurken, belgeleri eksiksiz talepler olası üst limit (`A2`) ve muhasebe ön inceleme (`A3`) işaretleriyle birlikte `Yonetici_Onayinda` durumuna alınarak (`A1`) departman yöneticisine iletilir. Diyagramdaki tüm karar dalları Karar Tablosu, Karar Ağacı ve `T-01`–`T-05` veritabanı test senaryolarıyla birebir eşleşir.

* **Karşılanan İhtiyaçlar:** `İ-04`, `İ-05`, `İ-06`, `İ-07`.

---

## 7. Ekran Hiyerarşi Diyagramı (`diyagramlar/07-ekran-hiyerarsisi.mmd` / `07-ekran-hiyerarsisi.png`)

**Başlık:** Şekil 7 — EgeMasraf Ekran Hiyerarşi Diyagramı (`E-01` .. `E-07`)

Ekran Hiyerarşi Diyagramı, Yüregir Şekil 7.3 notasyonuna bağlı kalarak rol bazlı gezinme menülerini altıgen (`⬡`), fiziksel uygulama ekranlarını ise dikdörtgen (`▭`) sembolleriyle ayırır. Kullanıcılar ortak giriş ekranı (`E-01`) üzerinden aktif hesap ve rol doğrulaması sonrası yetkilerine göre Çalışan (`E-02` → `E-03`), Departman Yöneticisi (`E-04` → `E-06`) veya Muhasebe Uzmanı (`E-05` → `E-06`, `E-07`) ekran akışlarına yönlendirilir. Diyagramdaki yedi ekran kodu Google Stitch ekran tasarımları ve Ekran–Veri Çapraz Listesi (Çizelge 7.7) ile %100 tutarlıdır.

* **Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`.

---

## 8. Karar Ağacı — Seçmeli (`diyagramlar/08-karar-agaci.mmd` / `08-karar-agaci.png`)

**Başlık:** Şekil 8 — Masraf / Avans Onay ve Yönlendirme Karar Ağacı

Karar Ağacı (Yüregir 7.4.2, Şekil 7.6), Akış Çizelgesi ve Karar Tablosundaki aynı dört koşulu (`K1`–`K4`) soldan sağa dallandırarak tüm $2^4 = 16$ olası karar kombinasyonunun yedi sadeleştirilmiş kural (`R1`–`R7`) altında çakışmasız ve boşluksuz biçimde nasıl sonuçlandığını görselleştirir. Özellikle `K1 = Hayır` durumunun tek dalda 8 kombinasyonu `R1 (A4)` ile sonlandırması ve `K3 = Hayır` (bütçe aşımı) durumunun `K4` tutar eşiğinden bağımsız olarak `A3` Muhasebe Ön İnceleme işareti eklemesi iş kuralının şeffaflığını artırır.

* **Karşılanan İhtiyaçlar:** `İ-04`, `İ-05`, `İ-06`, `İ-07`.

---

## 9. UML Sınıf Diyagramı — Seçmeli (`diyagramlar/09-uml-sinif.mmd` / `09-uml-sinif.png`)

**Başlık:** Şekil 9 — EgeMasraf UML Sınıf Diyagramı

Kaynak kitaptaki Nesne Yönelimli Metodoloji (Bölüm 10.3, Coad & Yourdon Sınıf-&-Nesne gösterimi) yaklaşımının güncel UML 2.5 karşılığı olarak hazırlanan bu sınıf diyagramı, altı alan sınıfını (`Departman`, `Calisan`, `MasrafKategorisi`, `MasrafTalebi`, `MasrafKalemi`, `OnayOdeme`) tüm özel öznitelikleri (`-`) ve iş metotlarıyla (`+`) birlikte tanımlar. `MasrafTalebi` ile `MasrafKalemi` ve `OnayOdeme` arasındaki yaşam döngüsü bağımlılığı bileşim (`*--`), `Departman` ile `Calisan` arasındaki yapısal birliktelik ise kümelenme (`o--`) ilişkisiyle gösterilmiştir.

* **Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`.

---

## 10. Sistem Konfigürasyonu — Seçmeli (`diyagramlar/10-sistem-konfigurasyonu.mmd` / `10-sistem-konfigurasyonu.png`)

**Başlık:** Şekil 10 — EgeMasraf 3 Katmanlı İstemci–Sunucu Sistem Konfigürasyonu

Yüregir Bölüm 3.5.3 (Şekil 3.11) ve Çizelge 7.9 ilkelerine göre tasarlanan bu mimari diyagram; İzmir Merkez Ofis, Manisa OSB Saha Ofisi ve Denizli Operasyon Merkezindeki 120 kullanıcının web tarayıcıları üzerinden HTTPS/TLS 1.3 ile eriştiği üç katmanlı İstemci–Sunucu yapısını gösterir. Orta katmanda Ubuntu 24.04 LTS üzerinde çalışan Nginx Reverse Proxy, REST API ve İş Kuralı Motoru (4 vCPU, 8 GB RAM, 100 GB NVMe), veri katmanında ise WAL modu ve `PRAGMA foreign_keys = ON` etkin SQLite 3.x veritabanı, şifreli fiş dosya deposu ve günlük saat 02:00 otomatik NAS/bulut yedekleme mekanizması yer alır.

* **Karşılanan İhtiyaçlar:** `İ-01`, `İ-02`, `İ-03`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09`, `İ-10`, `İ-11`, `İ-12`.

---

## 11. Rol Aktivite Diyagramı (RAD) — Seçmeli (`diyagramlar/drawio/11-rol-aktivite-diyagrami.drawio` / `drawio/11-rol-aktivite-diyagrami.png`)

**Başlık:** Şekil 11 — EgeMasraf Rol Aktivite Diyagramı (RAD)

Yüregir Bölüm 6.4.5 (Şekil 6.8) notasyonuna uygun olarak draw.io ile hazırlanan Rol Aktivite Diyagramı, bir masraf veya avans talebinin yaşam döngüsü boyunca **Çalışan**, **Departman Yöneticisi** ve **Muhasebe Uzmanı** rollerinin hangi eylemleri (`■`) üstlendiğini, roller arası etkileşim noktalarını (`□`), koşula bağlı dallanmaları (`∇`) ve altı iş akışı durumunu (`Taslak` → `Yonetici_Onayinda` → `Muhasebe_Incelemede` → `Onaylandi` → `Odendi` / `Reddedildi`) kulvarlar (swimlane) halinde ortaya koyar. Bu diyagram, süreçteki rol devirlerinin ve ret/iade geri dönüşlerinin hiçbir belirsizliğe yer bırakmadan izlenmesini sağlar.

* **Karşılanan İhtiyaçlar:** `İ-02`, `İ-04`, `İ-05`, `İ-06`, `İ-07`, `İ-08`, `İ-09`, `İ-10`.
