<!-- Kapak Sayfası ve Yönetici Özeti -->

<div class="cover-page">

# EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi

### Sistem Tasarım Dosyası

**Bilişim Sistemleri ve Teknolojileri Bölümü**  
**Sistem Analizi ve Tasarımı — Dönem Sonu Ödevi**

| Proje Künyesi | Bilgi |
|---|---|
| **Sistem Adı** | EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi |
| **Kurgusal Kurum** | Ege Lojistik ve Mühendislik A.Ş. |
| **Ders** | Bilişim Sistemleri ve Teknolojileri Bölümü – Sistem Analizi ve Tasarımı |
| **Öğretim Elemanı** | Tuncay Sevindik |
| **Hazırlayan** | MEHMET ÇAĞLAR |
| **Öğrenci No** | 2501022006 |
| **Teslim Tarihi** | 25.12.2026 |
| **Kaynak Kitap** | Oya H. Yüregir, *Bilişimde Sistem Analizi ve Tasarımı* (Nobel Kitabevi, 2001) |
| **Veritabanı / Arayüz** | SQLite 3 (`PRAGMA foreign_keys = ON`) / Google Stitch (Masaüstü Kurumsal Web) |

</div>

---

## Bireysel Görev Dağılımı ve 8 Saatlik Zaman Planı

Bu dönem sonu ödevi, **bireysel çalışma** biçiminde yürütülmüş olup 18.12.2026 (2 saat ders oturumu), 18–24.12.2026 (4 saat ders dışı çalışma) ve 25.12.2026 (2 saat ders oturumu) tarihlerini kapsayan toplam **8 saatlik (480 dakika)** iş planına göre tamamlanmıştır. Aşama bazlı bireysel sorumluluklar ve çalışma dilimi çıktıları **Tablo 0.1**'de sunulmaktadır.

**Tablo 0.1:** Bireysel Görev Dağılımı ve 8 Saatlik Çalışma Zaman Planı

| Çalışma Dilimi | Tarih / Saat | Süre | Bireysel Sorumluluk ([Ad Soyad] — [Öğrenci No]) | Dilim Çıktısı |
|---|---|---:|---|---|
| **Oturum 1 (Ders)** | 18.12.2026 13:00–13:20 | 20 dk | Konu onayı (`EgeMasraf`) ve kurgusal kurum profilinin netleştirilmesi | Onaylı konu başlığı |
| **Oturum 1 (Ders)** | 18.12.2026 13:20–15:00 | 100 dk | Sistem teklifi, SWOT, KBF, Ağırlıklı Sıralama Analizi, Başabaş/NŞD, Gantt şeması | **Aşama 1 (Ara Teslim)** |
| **Ders Dışı Çalışma** | 21.12.2026 13:00–13:45 | 45 dk | Simüle görüşme (`G-1`), simüle anket (10 yanıt), belge inceleme (`B-1`), İhtiyaç Analizi Raporu (`İ-01..İ-12`) | Veri toplama ve ihtiyaçlar |
| **Ders Dışı Çalışma** | 21.12.2026 13:45–15:30 | 105 dk | İFAD, Bağlam VAD, 1. Düzey VAD, VİD, Veri Sözlüğü, Normalizasyon, Akış Çizelgesi, Karar Tablosu, UML Sınıf, RAD | **Aşama 2 Tamamı** |
| **Ders Dışı Çalışma** | 21.12.2026 15:30–16:30 | 60 dk | Ekran Hiyerarşisi (`E-01..E-07`), Google Stitch ekranları, Rapor (`R-01`), Çapraz Listeler, Karar Ağacı, Sistem Konfigürasyonu | **Aşama 3 Tamamı** |
| **Ders Dışı Çalışma** | 21.12.2026 16:30–17:00 | 30 dk | Fiziksel SQLite şemasının yazılması ve kısıtların doğrulanması (`01-tablolar.sql`) | Veritabanı şeması |
| **Oturum 2 (Ders)** | 25.12.2026 13:00–13:45 | 45 dk | Örnek veri (`02-ornek-veri.sql`), rapor/analiz sorguları (`03-sorgular.sql`), test senaryoları (`T-01..T-08`) çalıştırma | **Aşama 4 Tamamı** |
| **Oturum 2 (Ders)** | 25.12.2026 13:45–14:15 | 30 dk | Sistem Tasarım Dosyası PDF birleştirme, geçiş stratejisi, kılavuz, YZ beyanı, teslim kontrol listesi | Final PDF ve GitHub deposu |
| **Oturum 2 (Ders)** | 25.12.2026 14:15–15:00 | 45 dk | Bireysel sistem sunumu ve diyagram/veritabanı canlı gösterimi | **Final Teslim ve Sunum** |
| **Toplam** | **18–25.12.2026** | **480 dk (8 saat)** | **Tüm SGYD Aşamaları (Planlama, Analiz, Tasarım, Veritabanı ve Test)** | **Sistem Tasarım Dosyası** |

---

## Yönetici Özeti

**Kurumsal Sorun:** Endüstriyel tesis kurulumu, teknik bakım-onarım mühendisliği ve bölgesel proje lojistiği alanında faaliyet gösteren **Ege Lojistik ve Mühendislik A.Ş.**, İzmir Merkez Ofis (Bornova) ile Manisa OSB ve Denizli saha ofislerinde **120 çalışan** ve **6 departman** ile hizmet vermektedir. Kurumda aylık ortalama **340 masraf ve iş avansı talebi** (aylık **400.000 TL**, yıllık **4.800.000 TL** harcama; aylık toplam **420.000 TL** departman bütçe tavanı) kâğıt tabanlı `FR-MUH-04` formları, WhatsApp üzerinden iletilen fiş fotoğrafları, haftalık kargo gönderimleri ve elle yönetilen `Masraf_Takip_2026.xlsx` dosyalarıyla yürütülmektedir. Bu parçalı yapı; ortalama **9 iş gününü** (saha ofislerinde **12 iş gününü**) bulan geri ödeme gecikmelerine, **%14** düzeyinde eksik/hatalı belge iade oranına, yılda **4–5 kez** ay sonu plansız departman bütçe aşımına, yıllık tahmini **48.000 TL** mükerrer fiş riskine ve muhasebe (42 saat/ay) ile yönetici/çalışanlar (68 saat/ay) için toplam **110 saat/ay** manuel işgücü kaybına yol açmaktadır.

**Önerilen Sistem:** Bu Sistem Tasarım Dosyası, Yüregir (2001) Sistem Geliştirme Yaşam Döngüsü (SGYD) ve Çizelge 7.1 yapısı izlenerek tasarlanan **EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi**'ni tanımlamaktadır. Sistem; **Çalışan (`Calisan`)**, **Departman Yöneticisi (`Yonetici`)** ve **Muhasebe Uzmanı (`Muhasebe`)** olmak üzere 3 kullanıcı rolüne ayrılmış merkezi bir masaüstü web uygulamasıdır. Ağırlıklı Sıralama Analizinde **Özel Geliştirme (8,45/10)**, Bulut SaaS Hazır Paket (6,85/10) ve Mevcut Durumu İyileştirme (5,90/10) seçeneklerinin önünde seçilmiştir.

**Finansal Yapılabilirlik ve Beklenen Yararlar:** İlk yatırım maliyeti **240.000 TL**, yıllık işletme/bakım maliyeti **48.000 TL**, yıllık brüt faydası **228.000 TL** ve yıllık net nakit akışı **180.000 TL** olan projenin başabaş noktası **16 ay**dır. %20 iskonto oranıyla 3 yıllık **Net Şimdiki Değer (NŞD) = +139.166,67 TL**, iskontolu geri ödeme süresi **20,6 ay** ve **Fayda/Maliyet oranı 1,41** olarak hesaplanmıştır. Sistem devreye alındığında geri ödeme süresinin **≤ 3 iş gününe**, hata/iade oranının **≤ %2**'ye, plansız bütçe aşımının **0**'a indirilmesi ve tüm onay/ödeme işlemlerinde **%100 dijital denetim izi** sağlanması hedeflenmektedir.

**Mimari, Veritabanı ve Prototip Özeti:** Simüle görüşme (`G-1`), 10 katılımcılı simüle anket (`A-1..A-8`) ve belge inceleme (`B-1`) bulgularından türetilen **12 numaralı ihtiyaç (`İ-01..İ-12`)**; 3 düzeyli İFAD, 12 dış akışı birebir dengelenmiş 0. ve 1. Düzey VAD (Mermaid ve standart Gane-Sarson `.drawio`), 3. Normal Formda (3NF) **6 tablo ve 44 alandan** oluşan VİD/SQLite veritabanı (`departman`, `calisan`, `masraf_kategorisi`, `masraf_talebi`, `masraf_kalemi`, `onay_odeme`), 4 koşul (`K1..K4`) ve 7 kuraldan (`R1..R7`) oluşan Akış Çizelgesi/Karar Tablosu/Karar Ağacı, UML Sınıf Diyagramı ve Rol Aktivite Diyagramı ile tutarlı biçimde modellenmiştir. Google Stitch ile veri sözlüğüne %100 uyumlu **7 kurumsal ekran (`E-01..E-07`)** ve **3 rapor görünümü (`R-01..R-03`)** tasarlanmış; SQLite üzerinde 5 analitik sorgu ve tüm karar dallarını kapsayan **8 test senaryosu (`T-01..T-08`)** doğrulanmıştır. Uygulamaya geçiş, en yüksek hacimli `SAHA` ve `MUH` departmanlarında 2 haftalık **Pilot Geçiş** ve ardından 3. haftada tüm kuruma aşamalı yaygınlaştırma stratejisiyle planlanmıştır.
