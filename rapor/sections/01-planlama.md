# Bölüm 1: Planlama (Aşama 1)

Sistem Geliştirme Yaşam Döngüsü'nün (SGYD) ilk aşaması olan planlama; mevcut kurumsal sorunun netleştirilmesini, sistemin sınırları ile kısıtlarının tanımlanmasını, teknik, finansal, finansal olmayan, işletimsel, zamansal ve hukuksal olabilirlik (fizibilite) boyutlarının incelenmesini ve proje takviminin oluşturulmasını kapsar (Yüregir, 2001, Bölüm 5.1–5.3). Kaynak kitapta planlama aşamasının toplam proje süresinin yaklaşık %10–15'ini oluşturması ve gereksiz ayrıntıya inmeden karar vericilere açık bir Sistem Teklifi sunması gerektiği vurgulanmaktadır.

## 1.1 Kurgusal Kurumun ve Sorunun Tanımı

**Kurum Profili:** **Ege Lojistik ve Mühendislik A.Ş.**, endüstriyel tesis kurulumu, teknik bakım-onarım mühendisliği ve bölgesel proje lojistiği alanlarında faaliyet gösteren orta ölçekli bir kuruluştur. Şirketin organizasyon yapısı; İzmir Merkez Ofis (Bornova) ile birlikte **Manisa OSB Saha Ofisi** ve **Denizli Operasyon Merkezi** olmak üzere 3 coğrafi lokasyona dağılmıştır. Kurum bünyesinde toplam **120 çalışan** ve **6 departman** bulunmaktadır.

Saha ekiplerinin yoğun seyahat, akaryakıt, konaklama ve acil teknik sarf malzemesi harcamaları nedeniyle kurumda aylık ortalama **340 masraf ve iş avansı talebi** (günlük yaklaşık 15–16 talep) işlenmektedir. Aylık gerçekleşen masraf ve avans hacmi ortalama **400.000 TL** (yıllık yaklaşık **4.800.000 TL**) düzeyindedir; 6 departman için tanımlanan toplam aylık bütçe tavanı ise **420.000 TL** (yıllık **5.040.000 TL**) olarak belirlenmiştir. Kurumun departman bazlı çalışan sayıları, aylık bütçe tavanları ve sorumlu yöneticileri **Tablo 1.1**'de gösterilmektedir.

**Tablo 1.1:** Ege Lojistik ve Mühendislik A.Ş. Departman Yapısı ve Aylık Bütçe Tavanları

| Departman Kodu | Departman Adı | Çalışan Sayısı | Aylık Bütçe (TL) | Sorumlu Yönetici |
|---|---|---:|---:|---|
| `SAHA` | Saha Mühendisliği | 38 | 120.000,00 | Kerem Aydın |
| `LOJ` | Lojistik Operasyonları | 32 | 110.000,00 | Hakan Demirtaş |
| `SATIS` | Satış ve İş Geliştirme | 20 | 85.000,00 | Selin Yılmaz |
| `BILGI` | Bilgi Teknolojileri | 12 | 45.000,00 | Burak Kaya |
| `IK` | İnsan Kaynakları ve İdari İşler | 10 | 35.000,00 | Deniz Şahin |
| `MUH` | Muhasebe ve Finans | 8 | 25.000,00 | Zeynep Karaca |
| **Toplam** | **6 Departman** | **120** | **420.000,00** | — |

**Mevcut İşleyiş (As-Is):** Kurumda masraf ve iş avansı süreci tamamen kâğıt formlara, mesajlaşma uygulamalarına ve elle güncellenen elektronik tablolara dayanmaktadır:

1. Çalışan, kâğıt tabanlı **`FR-MUH-04` Masraf ve İş Avansı Talep Formu**'nu elle doldurmakta, fiziksel fiş/faturaları forma zımbalayarak departman yöneticisine teslim etmektedir. Manisa OSB ve Denizli saha ofislerindeki personel ise fiş fotoğraflarını WhatsApp üzerinden göndermekte, belge asıllarını haftada bir kargo ile İzmir Merkez Ofise ulaştırmaktadır.
2. Departman yöneticisi WhatsApp veya e-posta aracılığıyla ön onay vermekte; ancak ıslak imza ve belge aslı beklendiği için formlar masa üzerinde günlerce beklemektedir.
3. Muhasebe departmanındaki 2 uzman, onaylı formları haftalık periyotlarla `Masraf_Takip_2026.xlsx` çalışma kitabına elle aktarmakta, çalışan IBAN bilgilerini ayrı bir İnsan Kaynakları dosyasından kopyalayarak banka kanalından manuel EFT/havale gerçekleştirmektedir.

**Ölçülebilir Sorunlar:** Yüregir (2001) çerçevesinde belirti (semptom) ile kök neden ayrımı yapıldığında, merkezi olmayan kâğıt/Excel altyapısı ve kural denetimi eksikliği aşağıdaki beş ölçülebilir soruna yol açmaktadır:

* **Geri Ödeme Gecikmesi:** Talep girişi ile çalışan hesabına ödeme geçişi arasında ortalama **9 iş günü** geçmekte; Manisa ve Denizli saha ofislerinde kargo ve imza gecikmeleri nedeniyle bu süre **12 iş gününe** kadar uzamaktadır.
* **Yüksek Hata ve Kayıp Belge Oranı:** Taleplerin **%14**'ünde eksik veya okunaksız fiş, elle toplama hatası, kategori üst limit aşımı ya da yanlış IBAN nedeniyle iade ve yeniden işlem yapılmaktadır.
* **Bütçe Körlüğü:** Departmanların aylık bütçe doluluk oranı yalnızca ay sonu Excel kapatıldığında görülebilmekte, bu nedenle yılda ortalama **4–5 kez** ay sonu sürpriz bütçe aşımı yaşanmaktadır.
* **Mükerrer Fiş Riski:** Aynı satıcı ve belge numarasıyla farklı dönemlerde tekrar masraf girilmesi manuel Excel kontrolünde gözden kaçabilmekte, yıllık tahmini **48.000 TL** tutarsızlık ve finansal kayıp riski doğurmaktadır.
* **Yüksek Manuel İşgücü Kaybı:** Muhasebe ekibi ayda **42 saat**, departman yöneticileri ve çalışanlar ise toplam ayda **68 saat** (toplam **110 saat/ay**) kâğıt/Excel veri girişi, belge takibi ve durum sorma yazışmalarıyla harcamaktadır.

## 1.2 Sistem Teklifi

Planlama aşamasının temel çıktısı olan Sistem Teklifi, kaynak kitaptaki **Çizelge 5.1** yapısına uygun biçimde sistemin amacını, kapsam içi ve kapsam dışı sınırlarını, kullanıcı rollerini, kısıtlarını ve beklenen yararlarını tanımlayacak şekilde **Tablo 1.2**'de özetlenmiştir (Yüregir, 2001, Çizelge 5.1).

**Tablo 1.2:** EgeMasraf Sistem Teklifi Özeti (Çizelge 5.1 Uyarlaması)

| Teklif Bileşeni | Tanım ve Kapsam Detayı |
|---|---|
| **Sistem Adı** | **EgeMasraf** — Kurumsal Masraf, Harcama ve Avans Onay Sistemi |
| **Sistemin Amacı** | Ege Lojistik ve Mühendislik A.Ş. bünyesindeki tüm çalışan masraf ve iş avansı taleplerinin dijital olarak girilmesi; zorunlu belge, kategori üst limiti, departman aylık bütçesi, mükerrer fiş ve 5.000 TL kademeli onay kurallarının otomatik denetlenmesi; iki aşamalı yönetici–muhasebe onay ve ödeme dekont süreçlerinin izlenebilir hale getirilmesi ve anlık bütçe raporlarının üretilmesi. |
| **Kullanıcı Rolleri (3 Rol)** | 1. **Çalışan (`Calisan`):** Çoklu kalemli masraf/avans talebi oluşturur, taslak kaydeder, onaya gönderir, talep durumunu ve ödeme dekont numarasını izler.<br>2. **Departman Yöneticisi (`Yonetici`):** Kendi departmanının anlık bütçe durumunu ve onay bekleyen talepleri kalemleriyle inceler, kural uyarılarını görerek onaylar veya gerekçeli reddeder, departman bütçe raporunu görüntüler.<br>3. **Muhasebe Uzmanı (`Muhasebe`):** Yönetici onaylı taleplerin belge ve IBAN kontrollerini yapar, muhasebe onayı/redi verir, ödeme sonrası banka `dekont_no` bilgisini kaydeder, kurumsal raporları alır ve kategori/bütçe/çalışan parametrelerini yönetir. |
| **Kapsam İçi (In-Scope)** | • Rol bazlı kimlik doğrulama ve yetkilendirme (`Calisan`, `Yonetici`, `Muhasebe`)<br>• Çoklu kalemli `Masraf` ve `Avans` talep girişi ile taslak yönetimi<br>• Otomatik zorunlu belge (`belge_zorunlu`), kategori üst limiti (`ust_limit`), departman aylık bütçesi (`aylik_butce`), mükerrer fiş (`satici_adi`, `belge_no`) ve 5.000 TL eşik kontrolü<br>• İki aşamalı onay (Yönetici → Muhasebe), ödeme/dekont numarası kaydı ve tam denetim izi (`onay_odeme`)<br>• Departman ve kategori bazlı anlık bütçe/masraf raporlaması (`R-01`, `R-02`, `R-03`)<br>• Kategori üst limiti, departman aylık bütçesi ve çalışan IBAN/aktiflik parametre yönetimi |
| **Kapsam Dışı (Out-of-Scope)** | • Bordro, maaş hesaplama ve SGK tahakkuk işlemleri<br>• Gelir İdaresi Başkanlığı (GİB) e-Fatura / e-Arşiv canlı web servis entegrasyonu<br>• ERP genel muhasebe yevmiye fişi otomatik aktarımı<br>• Banka API üzerinden otomatik EFT/havale tetikleme (ödeme bankadan yapılır, `dekont_no` sisteme kaydedilir)<br>• OCR ile fiş görüntüsünden otomatik metin okuma ve yerel mobil (iOS/Android) uygulama geliştirme |
| **Sistem Kısıtları** | • **Bütçe:** İlk yatırım üst sınırı 240.000 TL, yıllık bakım üst sınırı 48.000 TL.<br>• **Zaman:** Analiz, tasarım, veritabanı ve prototip teslimi 8 saatlik dönem sonu takviminde (18–25.12.2026); kurum içi pilot yaygınlaştırma 3 hafta.<br>• **Teknoloji & Hukuk:** 4–6 varlık ve 2–3 rol kapsam sınırı; SQLite 3 ilişkisel veri bütünlüğü; KVKK gereği çalışan IBAN ve finansal kayıtların yalnızca yetkili rollerce görüntülenmesi. |
| **Beklenen Yararlar ve Etkiler** | • **Ölçülebilir:** Geri ödeme süresinin 9 iş gününden ≤ 3 iş gününe inmesi, hata/iade oranının %14'ten ≤ %2'ye düşmesi, yılda 75 saat/aylık yönetsel/muhasebe zaman tasarrufu (162.000 TL/yıl), mükerrer fiş kayıplarının önlenmesi (48.000 TL/yıl) ve kâğıt/kargo tasarrufu (18.000 TL/yıl).<br>• **Ölçülemez:** Saha çalışanı memnuniyeti, yönetici karar hızı, denetimlerde tam şeffaflık ve kurumsal veri disiplini. |

## 1.3 SWOT Analizi

Önerilen sistemin kurum içi güçlü/zayıf yönlerini (7M kaynak boyutları: insan, bilgi, yöntem, para, yönetim) ve dış çevreden kaynaklanan fırsat/tehditleri değerlendirmek amacıyla Porter (1980) ve Yüregir (2001, Bölüm 5.4.4, Şekil 5.4) temel alınarak SWOT Analizi yapılmıştır. Bulgular **Tablo 1.3**'te 2×2 matris biçiminde sunulmaktadır.

**Tablo 1.3:** EgeMasraf SWOT Analizi Matrisi (Şekil 5.4 Uyarlaması)

| | Olumlu Etkenler | Olumsuz Etkenler |
|---|---|---|
| **İç Faktörler (Kurum İçi)** | **Güçlü Yönler (Strengths)**<br>• Üst yönetimin masraf süreçlerinin dijitalleşmesine tam desteği.<br>• 120 çalışan ve 6 departmandan oluşan yönetilebilir kurumsal ölçek.<br>• Mevcut iş kurallarının (kategori üst limitleri, departman aylık bütçeleri, 5.000 TL onay eşiği) kurum içinde net tanımlı olması.<br>• Kurum içi Bilgi Teknolojileri (`BILGI`) ekibinin temel sunucu ve yedekleme bakım kapasitesine sahip olması. | **Zayıf Yönler (Weaknesses)**<br>• İzmir, Manisa OSB ve Denizli'ye yayılmış saha ofislerinin dağınık yapısı ve yerleşik kâğıt form alışkanlığı.<br>• Mevcut geçmiş verilerin standart dışı ve dağınık Excel (`Masraf_Takip_2026.xlsx`) dosyalarında tutulması.<br>• İki kişilik muhasebe ekibinin yoğun dönemlerde sistem eğitimi ve paralel kontrol için kısıtlı zamana sahip olması. |
| **Dış Faktörler (Çevre ve Süreç)** | **Fırsatlar (Opportunities)**<br>• Geri ödeme süresinin 9 iş gününden ≤ 3 iş gününe inmesiyle saha çalışanı memnuniyetinin ve bağlılığının artması.<br>• Anlık departman bütçe takibi sayesinde yıllık maliyet disiplini ve tasarruf sağlanması.<br>• Mükerrer fiş ve eksik belge kaynaklı yıllık tahmini 48.000 TL finansal kayıp riskinin ortadan kaldırılması.<br>• İç ve dış mali denetimlerde tam tarihli/kişi bazlı dijital denetim izine sahip olunması. | **Tehditler (Threats)**<br>• Saha personelinin yeni dijital sisteme geçişte kullanıcı direnci göstermesi.<br>• Geçişin ilk döneminde fiş numarası ve kategori seçimlerinin hatalı veya eksik girilmesi.<br>• Manisa OSB ve Denizli saha ofislerinde geçici internet kesintilerinin yaşanabilmesi.<br>• Enflasyonist ortamda kategori üst limitleri ve departman bütçelerinin sık güncellenme gereksinimi. |

## 1.4 Kritik Başarı Faktörleri (KBF)

Bullen ve Rockart (1981) ile Yüregir (2001, Bölüm 5.4.1, Çizelge 5.2) uyarınca, başarıldığında EgeMasraf'ın iş hedeflerine ulaşmasını garanti altına alan 4 adet Kritik Başarı Faktörü (KBF) belirlenmiştir. Her faktörün desteklediği ana kararlar, bilgi ihtiyaçları ve tasarım aşamasındaki raporlara doğrudan girdi olacak ölçülebilir performans ölçütleri (KPI) **Tablo 1.4**'te yer almaktadır.

**Tablo 1.4:** EgeMasraf Kritik Başarı Faktörleri ve Performans Ölçütleri (Çizelge 5.2)

| KBF Kodu | Kritik Başarı Faktörü | Ana Kararlar ve Bilgi İhtiyaçları | Ölçülebilir Performans Ölçütü (KPI) | Mevcut Değer | Hedef Değer |
|---|---|---|---|---|---|
| **KBF-01** | Hızlı Onay ve Geri Ödeme Döngüsü | Yönetici ve muhasebe darboğazlarını tespit etme; talep oluşturma ve ödeme zaman damgaları (`talep_tarihi`, `islem_tarihi`) | Ortalama talep gönderimi ile ödeme tamamlanması arasındaki iş günü sayısı | 9 iş günü (sahada 12 gün) | ≤ 3 iş günü |
| **KBF-02** | Belge ve Tutar Doğruluğu | Eksik/mükerrer fişleri gönderim öncesi engelleme; `belge_ekli`, `belge_no`, `ust_limit` uyarı kayıtları | Eksik fiş, hatalı tutar veya mükerrer belge kaynaklı iade/hata oranı | %14 | ≤ %2 |
| **KBF-03** | Gerçek Zamanlı Bütçe Kontrolü | Aşım riski taşıyan departmanlara ay bitmeden müdahale etme; departman `aylik_butce` ve gerçekleşen harcama toplamı (`R-01`) | Ay sonu plansız departman bütçe aşımı sayısı ve bütçe rapor üretim süresi | Yılda 4–5 kez / 2 gün | Yılda 0 kez / < 5 sn |
| **KBF-04** | Kullanıcı Benimsemesi ve Denetim İzi | Pilot sonrası yaygınlaştırma ve denetim uyumu kararı; aktif kullanıcı giriş oranları ve `onay_odeme` log bütünlüğü | Geçişten 30 gün sonra sistem kullanım oranı ve loglanan onay/ödeme oranı | %0 (Kâğıt/Excel) | ≥ %95 kullanım, %100 log |

## 1.5 Ağırlıklı Sıralama Analizi (ASA)

Kurumun ihtiyacını karşılamak üzere üç çözüm alternatifi belirlenmiştir: **A1: Mevcut Durumu İyileştirme (Standart Excel Şablonu + E-posta)**, **A2: Hazır Paket Yazılım (Bulut SaaS Masraf Uygulaması)** ve **A3: Özel Geliştirme (EgeMasraf Web + SQLite)**. Alternatifler, Yüregir (2001, Bölüm 5.4.10, Çizelge 5.3) kurallarına göre 1–10 puan ölçeğinde değerlendirilmiştir.

**Kriter ve Ağırlık Seçim Gerekçesi:** Kurumun kademeli onay (5.000 TL eşiği), kategori üst limiti ve departman aylık bütçe kurallarına tam uyum sağlaması birincil öncelik olduğu için *İş Süreci ve Kural Uyumu* (0,30) en yüksek ağırlığı almıştır. 120 kullanıcı için döviz bazlı tekrarlı SaaS lisans maliyeti nedeniyle *Toplam Sahip Olma Maliyeti (3 Yıl)* (0,25), saha personelinin hızlı adaptasyonu için *Kullanım Kolaylığı ve Adaptasyon* (0,20), geri ödeme darboğazının ivedilikle çözülmesi için *Uygulamaya Geçiş Süresi* (0,15) ve finansal verilerin kurum içi kontrolü için *Bakım, Güvenlik ve Veri Kontrolü* (0,10) kriterleri seçilmiştir; toplam ağırlık **1,00 (%100)**'dür. Değerlendirme sonuçları **Tablo 1.5**'te sunulmaktadır.

**Tablo 1.5:** Ağırlıklı Sıralama Analizi Karşılaştırma Tablosu (Çizelge 5.3)

| Değerlendirme Kriteri | Ağırlık | A1: Mevcut Durumu İyileştirme (Puan / Ağırlıklı) | A2: Hazır Paket Yazılım — Bulut SaaS (Puan / Ağırlıklı) | A3: Özel Geliştirme — EgeMasraf (Puan / Ağırlıklı) |
|---|---:|---:|---:|---:|
| İş Süreci ve Kural Uyumu | 0,30 | 4 / 1,20 | 7 / 2,10 | 9 / 2,70 |
| Toplam Sahip Olma Maliyeti (3 Yıl) | 0,25 | 9 / 2,25 | 5 / 1,25 | 8 / 2,00 |
| Kullanım Kolaylığı ve Adaptasyon | 0,20 | 4 / 0,80 | 8 / 1,60 | 9 / 1,80 |
| Uygulamaya Geçiş Süresi | 0,15 | 9 / 1,35 | 8 / 1,20 | 7 / 1,05 |
| Bakım, Güvenlik ve Veri Kontrolü | 0,10 | 3 / 0,30 | 7 / 0,70 | 9 / 0,90 |
| **TOPLAM PUAN** | **1,00** | **5,90** | **6,85** | **8,45 (Seçilen)** |

**Karar Özeti:** **Tablo 1.5** sonuçlarına göre **A3: Özel Geliştirme (EgeMasraf)**, **8,45** toplam ağırlıklı puan ile en yüksek skoru elde ederek seçilmiştir. A1 seçeneği (5,90) düşük başlangıç maliyetine karşın bütçe körlüğünü ve mükerrer fiş riskini çözemediği için elenmiş; A2 seçeneği (6,85) ise 120 kullanıcıda yıllık yinelenen bulut lisans maliyetleri ve kuruma özgü kademeli onay/bütçe uyarısı esnekliğinin sınırlı kalması nedeniyle ikinci sırada kalmıştır.

## 1.6 Proje Takvimi (Gantt Şeması)

EgeMasraf Sistem Tasarım Dosyası'nın 8 saatlik çalışma takvimi, Yüregir (2001, Bölüm 5.4.14, Çizelge 5.6) ilkeleri doğrultusunda üç ana çalışma dilimine bölünmüş ve kritik aşama bağımlılıkları **Şekil 1.1**'deki Gantt şemasında modellenmiştir.

![Şekil 1.1: EgeMasraf 8 Saatlik Proje Takvimi (Gantt Şeması)](../diyagramlar/01-gantt.png)

**Şekil 1.1**, 18.12.2026 tarihli 1. ders oturumunda (120 dk) konu onayı ile Aşama 1 planlama çıktılarının ara teslim olarak tamamlandığını göstermektedir. 21.12.2026 tarihli 4 saatlik (240 dk) ders dışı blokta ise birbirine zincirleme bağlı olarak önce veri toplama ve ihtiyaç analizi (45 dk), ardından analiz diyagramları (105 dk), ekran hiyerarşisi ile Google Stitch arayüzleri (60 dk) ve `01-tablolar.sql` veritabanı şeması (30 dk) üretilmektedir. Son olarak 25.12.2026 tarihli 2. ders oturumunda (120 dk) örnek veri, SQL sorguları ve `T-01..T-08` testleri çalıştırılmakta (45 dk), tüm bölümler tek PDF dosyasında birleştirilmekte (30 dk) ve canlı sunumla proje tamamlanmaktadır (45 dk).

**Başlıca Kilometre Taşları:**
* **M1 — Aşama 1 Ara Teslim (18.12.2026, 15:00):** Onaylı konu, kurum tanımı, sistem teklifi, SWOT, KBF, ASA, NŞD/Başabaş ve Gantt şeması.
* **M2 — Analiz, Tasarım ve Veritabanı Şeması (21.12.2026, 17:00):** `İ-01..İ-12`, tüm analiz/tasarım diyagramları, 7 Stitch ekranı ve `01-tablolar.sql`.
* **M3 — Final Teslim ve Sunum (25.12.2026, 15:00):** Doğrulanmış SQLite betikleri, test çıktıları, Sistem Tasarım Dosyası PDF'i ve GitHub deposu.

## 1.7 Finansal Yapılabilirlik: Başabaş Noktası ve Net Şimdiki Değer (NŞD) Analizi *(Seçmeli)*

Seçilen **A3: Özel Geliştirme (EgeMasraf)** alternatifinin ekonomik olabilirliğini nicel olarak doğrulamak amacıyla Yüregir (2001, Bölüm 5.4.11–5.4.12, Çizelge 5.4) yöntemleriyle Başabaş Noktası (Geri Ödeme Süresi) ve 3 yıllık Net Şimdiki Değer (NŞD) analizi gerçekleştirilmiştir.

**Maliyet ve Fayda Bileşenleri:**
* **İlk Yatırım Maliyeti (Yıl 0, C₀):** **240.000,00 TL** — Özel geliştirme ve SQLite veri katmanı (170.000 TL) + Sunucu/SSL/Test ortamı (30.000 TL) + Kullanıcı eğitimi ve pilot uygulama (25.000 TL) + Teknik/kullanıcı dokümantasyonu (15.000 TL).
* **Yıllık İşletme ve Bakım Maliyeti (Mₜ):** **48.000,00 TL/yıl** (4.000 TL/ay — sunucu barındırma, yedekleme ve bakım desteği).
* **Yıllık Brüt Fayda (Fₜ):** **228.000,00 TL/yıl** (19.000 TL/ay) — Muhasebe ve yönetici zaman tasarrufu (75 saat/ay × 180 TL/saat = **162.000 TL/yıl**) + mükerrer fiş ve hatalı işlem önleme (**48.000 TL/yıl**) + kâğıt form, kargo ve fiziksel arşiv tasarrufu (**18.000 TL/yıl**).
* **Yıllık Net Nakit Akışı (Nₜ = Fₜ − Mₜ):** `228.000 − 48.000` = **180.000,00 TL/yıl** (**15.000,00 TL/ay**).

**Başabaş Noktası Hesabı (Bölüm 5.4.12):**
> Basit Başabaş Noktası = C₀ / Nₜ = 240.000 / 180.000 = **1,33 yıl = 16 ay**

McLeod (1993) yazılım başabaş yaklaşımına göre ilk 16 ay *yatırım dönemi*, 17. aydan itibaren ise işletmeye net kâr sağlayan *geriye dönüş dönemi*dir.

**Net Şimdiki Değer (NŞD) Hesabı (Bölüm 5.4.11, 3 Yıl, İskonto Oranı r = %20):**
> NŞD = ∑ₜ₌₁³ [ (Fₜ − Mₜ) / (1 + 0,20)ᵗ ] − C₀  
> ŞD(Fayda) = 228.000 × (0,8333 + 0,6944 + 0,5787) = **480.277,78 TL**  
> ŞD(Maliyet) = 240.000 + 48.000 × (0,8333 + 0,6944 + 0,5787) = **341.111,11 TL**  
> **NŞD** = 480.277,78 − 341.111,11 = **+139.166,67 TL** | **Fayda/Maliyet Oranı (B/C)** = 480.277,78 / 341.111,11 = **1,41**

Yıllara göre nakit akışları, iskonto faktörleri ve kümülatif iskontolu değerler **Tablo 1.6**'da ayrıntılı olarak verilmiştir.

**Tablo 1.6:** EgeMasraf 3 Yıllık Nakit Akışı, Başabaş ve Net Şimdiki Değer (NŞD) Analizi (r = %20)

| Dönem | Maliyet (TL) | Brüt Fayda (TL) | Net Nakit Akışı (TL) | İskonto Faktörü 1/(1,20)ᵗ | İskontolu Net Nakit Akışı (TL) | Kümülatif İskontolu Nakit (TL) |
|---|---:|---:|---:|---:|---:|---:|
| **Yıl 0** | 240.000,00 | 0,00 | -240.000,00 | 1,0000 | -240.000,00 | -240.000,00 |
| **Yıl 1** | 48.000,00 | 228.000,00 | +180.000,00 | 0,8333 | +150.000,00 | -90.000,00 |
| **Yıl 2** | 48.000,00 | 228.000,00 | +180.000,00 | 0,6944 | +125.000,00 | +35.000,00 |
| **Yıl 3** | 48.000,00 | 228.000,00 | +180.000,00 | 0,5787 | +104.166,67 | **+139.166,67** |
| **Toplam** | **384.000,00** | **684.000,00** | **+300.000,00** | — | **NŞD = +139.166,67 TL** | **Fayda/Maliyet = 1,41** |

**Tablo 1.6** incelendiğinde, iskontolu geri ödeme süresinin `1 + (90.000 / 125.000) = 1,72 yıl ≈ 20,6 ay` olduğu görülmektedir. 3 yıllık dönemde **NŞD = +139.166,67 TL > 0** ve **Fayda/Maliyet oranı = 1,41 > 1** olduğundan EgeMasraf projesi finansal açıdan açık biçimde yapılabilirdir.
