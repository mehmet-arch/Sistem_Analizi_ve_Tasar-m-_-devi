# Bölüm 5: Değerlendirme — Sistemin Sınırlılıkları ve Gelecek Geliştirmeler

**EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi**, Ege Lojistik ve Mühendislik A.Ş.'nin kâğıt ve Excel tabanlı masraf sürecindeki tüm temel darboğazları (`İ-01..İ-12`) 3. Normal Formda ilişkisel veritabanı, dengeli süreç modelleri ve veri sözlüğüne %100 uyumlu kurumsal ekranlarla çözmektedir. Bununla birlikte, dönem sonu kapsam sınırı (6 varlık, 3 rol, 8 saatlik geliştirme çerçevesi) gereği mevcut tasarımın bilinçli sınırlılıkları ve gelecekteki sürümler için önerilen genişletme yol haritası aşağıda değerlendirilmektedir (Yüregir, 2001, Çizelge 7.1).

## 5.1 Mevcut Sistemin Sınırlılıkları

* **Harici Banka Ödeme Entegrasyonunun Bulunmaması:** Sistem, onaylanan talepler için banka üzerinden otomatik EFT/havale başlatmamaktadır. Ödeme işlemi muhasebe uzmanı tarafından banka kanalından yapıldıktan sonra `dekont_no` değeri `E-05` ekranından sisteme girilmektedir.
* **Manuel Fiş Bilgi Girişi:** Harcama kalemlerine ait satıcı adı, tarih, belge numarası ve tutar bilgileri çalışan tarafından `E-03` ekranından elle girilmekte; fiş görselinden otomatik veri çıkarımı (OCR) yapılmamaktadır.
* **Resmî Mali ve ERP Sistemlerinden Bağımsızlık:** Gelir İdaresi Başkanlığı (GİB) e-Fatura/e-Arşiv doğrulaması ve kurumun genel muhasebe ERP yazılımına otomatik yevmiye fişi aktarımı kapsam dışında tutulmuştur.
* **Tek Para Birimi ve Masaüstü Web Odağı:** Mevcut veri şeması yalnızca Türk Lirası (`TL`) bazlı tutarları saklamakta; arayüzler 1440×900 masaüstü kurumsal web düzeni için optimize edilmiş olup çevrimdışı çalışan yerel mobil uygulama içermemektedir.
* **Eşzamanlı Yazma Ölçeği:** SQLite 3 (WAL modu) 120 çalışanlı ve en fazla ~25 eşzamanlı oturumlu mevcut ölçek için fazlasıyla yeterlidir; ancak şube ve kullanıcı sayısının 1.000'in üzerine çıkması durumunda istemci-sunucu tabanlı bir VTYS'ye (ör. PostgreSQL) geçiş gerekecektir.

## 5.2 Gelecekte Eklenebilecek Özellikler

Sistemin sonraki sürümlerinde eklenebilecek iyileştirmeler, öncelik düzeyi ve beklenen kurumsal katkılarıyla birlikte **Tablo 5.1**'de özetlenmiştir.

**Tablo 5.1:** EgeMasraf Gelecek Sürüm Geliştirme Yol Haritası

| Öncelik | Önerilen Özellik | Teknik Kapsam ve Kurumsal Katkı |
|---|---|---|
| **1 (Kısa Vade)** | **Yapay Zekâ Destekli OCR Fiş Okuma** | Yüklenen fiş/fatura fotoğrafından `satici_adi`, `harcama_tarihi`, `belge_no` ve `tutar` alanlarının otomatik ayrıştırılması; çalışan veri giriş süresinin %60 azaltılması. |
| **2 (Kısa Vade)** | **GİB e-Fatura / e-Arşiv Entegrasyonu** | Girilen `belge_no` ve vergi kimlik numarasının GİB servisleriyle doğrulanarak sahte, iptal edilmiş veya hatalı KDV'li belgelerin anında yakalanması. |
| **3 (Orta Vade)** | **ERP (Logo / SAP / Mikro) Muhasebe Aktarımı** | `Odendi` durumuna geçen taleplerin hesap planı kodlarıyla otomatik yevmiye fişine dönüştürülerek muhasebe kayıt tekrarının tamamen sıfırlanması. |
| **4 (Orta Vade)** | **Yerel Mobil Uygulama (iOS / Android)** | Manisa OSB ve Denizli saha ekiplerinin internet kesintisinde dahi çevrimdışı taslak fiş kaydedip bağlantı kurulduğunda eşitlemesi (senkronizasyon). |
| **5 (Uzun Vade)** | **Çoklu Döviz (USD / EUR) ve PostgreSQL Ölçekleme** | Yurt dışı saha projeleri için TCMB günlük kur çevrimi eklenmesi ve 1.000+ kullanıcı ölçeğinde PostgreSQL + Açık Bankacılık toplu ödeme API entegrasyonu. |

---

# Bölüm 6: Kaynakça

* Bullen, C. V., & Rockart, J. F. (1981). *A primer on critical success factors* (CISR Working Paper No. 69). Massachusetts Institute of Technology, Sloan School of Management.
* diagrams.net (draw.io). (2026). *draw.io documentation — Diagramming and flowcharting software*. https://www.drawio.com/doc/
* Google. (2026). *Google Stitch — AI-powered UI design and prototyping documentation*. https://stitch.withgoogle.com/
* Huckvale, T., & Ould, M. (1995). Process modelling — Who, what and how: Role Activity Diagramming. İçinde V. Grover & W. J. Kettinger (Ed.), *Business process change: Reengineering concepts, methods and technologies* (ss. 330–349). Idea Group Publishing.
* Kotter, J. P., & Schlesinger, L. A. (1979). Choosing strategies for change. *Harvard Business Review*, 57(2), 106–114.
* McLeod, R. (1993). *Management information systems: A study of computer-based information systems* (5. baskı). Macmillan Publishing.
* Mermaid.js. (2026). *Mermaid diagramming and charting tool documentation*. https://mermaid.js.org/
* Porter, M. E. (1980). *Competitive strategy: Techniques for analyzing industries and competitors*. Free Press.
* SQLite Consortium. (2026). *SQLite 3 documentation — SQL syntax, foreign key support and constraints*. https://www.sqlite.org/docs.html
* Yüregir, O. H. (2001). *Bilişimde Sistem Analizi ve Tasarımı* (1. Baskı). Adana: Nobel Kitabevi. ISBN: 975-85-61-05-7.

---

# Ekler

## Ek-1: Simüle Görüşme Dökümü (`G-1`)

> **ETİKET: SİMÜLASYON**  
> Bu belge, kurgusal kurum **Ege Lojistik ve Mühendislik A.Ş.** senaryosu ve Oya H. Yüregir (2001, Çizelge 6.3) görüşme hazırlık kuralları temel alınarak üretilmiş bir kullanıcı görüşmesi simülasyonudur.

Görüşme öncesi kurum profili ve mevcut formlar incelenmiş, görüşme gündemi ile 8 standart soru katılımcıya önceden iletilmiş, teknik jargondan kaçınılmış ve görüşme notları katılımcı onayıyla derlenmiştir (Yüregir, 2001, Çizelge 6.3). Görüşme künyesi ve persona bilgileri **Tablo E1.1**'de sunulmaktadır.

**Tablo E1.1:** Simüle Görüşme (`G-1`) Künyesi ve Persona Kartı *(SİMÜLASYON)*

| Alan | Bilgi |
|---|---|
| **Görüşme Kodu / Etiketi** | `G-1` — **SİMÜLASYON** |
| **Persona Adı Soyadı** | Zeynep Karaca (`EGE-1004`) |
| **Görev ve Departman** | Muhasebe ve Finans Kıdemli Uzmanı — Muhasebe ve Finans (`MUH`) |
| **Kıdem ve Lokasyon** | 6 yıl kıdem — İzmir Merkez Ofis (Bornova) |
| **Görüşme Tarihi ve Süresi** | 21.12.2026, 13:00–13:35 (35 dakika, yüz yüze) |
| **Senaryo Özeti** | Haftada ortalama 80–85 adet kâğıt `FR-MUH-04` masraf/avans formunu kontrol edip `Masraf_Takip_2026.xlsx` dosyasına işleyen ve ödemeleri yöneten birincil süreç sahibi. |

### Görüşme Soru-Cevap Dökümü (`S1` .. `S8`)

**S1 (Analist):** *Zeynep Hanım, mevcut masraf ve iş avansı sürecinin günlük işleyişini başından sonuna anlatabilir misiniz?*  
**Zeynep Karaca:** Şu an 120 çalışanımız ve 6 departmanımız için ayda yaklaşık 340 masraf ve iş avansı talebi geliyor; bu da haftada 80–85 form demek. Çalışanlar kâğıt `FR-MUH-04` formunu elle doldurup fişleri zımbalıyor ve departman yöneticisine veriyor. Manisa OSB ve Denizli'deki saha arkadaşlarımız fiş fotoğrafını WhatsApp'tan atıyor, asıllarını haftada bir kargo ile İzmir'e yolluyor. Yöneticiler WhatsApp'tan "uygundur" yazıyor ama ıslak imzalı form bize gelene kadar günler geçiyor. Sonra ben ve Murat Bey bu formları haftalık olarak `Masraf_Takip_2026.xlsx` dosyasına elle işliyoruz. Süreçte net üç rol var: talebi giren çalışan, onaylayan departman yöneticisi ve kontrol/ödeme yapan muhasebe. *(Kaynak: `İ-01`, `İ-02`, `İ-08`)*

**S2 (Analist):** *Süreçte en çok hata oluşan veya size en fazla zaman kaybettiren adımlar hangileridir?*  
**Zeynep Karaca:** En büyük sorunumuz eksik veya okunaksız fişler ile elle toplama hataları. Gelen taleplerin neredeyse %14'ünü eksik fiş, yanlış toplam ya da hatalı IBAN yüzünden geri çevirmek zorunda kalıyoruz. Daha kritik olanı mükerrer fiş riski: geçen yıl aynı akaryakıt istasyonuna ait aynı fiş numarasının iki ay arayla tekrar işlendiğini tesadüfen fark ettik. Excel'de satır satır bakarken gözden kaçıyor; yıllık tahmini 48.000 TL civarında tutarsızlık ve kayıp riski oluşuyor. Sırf bu kâğıt-Excel aktarımı ve durum sorma telefonları için muhasebe ekibi ayda 42 saat harcıyor. *(Kaynak: `İ-04`)*

**S3 (Analist):** *Fiş/fatura zorunluluğunu ve kategori bazlı harcama üst limitlerini şu an nasıl denetliyorsunuz?*  
**Zeynep Karaca:** Aslında kurum içi harcama politikamız çok net: Akaryakıt (`4.000 TL`), Konaklama (`6.000 TL`), Yemek (`1.500 TL`), Ulaşım (`3.500 TL`) ve Saha Malzemesi (`5.000 TL`) kategorilerinde fiş/fatura kesinlikle zorunlu. Sadece `750 TL`'ye kadar olan küçük idari/harcırah giderlerinde belge isteğe bağlı. Fakat çalışanlar kâğıt formda bu limitleri bilmiyor ya da fiş numarasını yazmadan gönderiyor. Yeni sistemde belge zorunlu kategoride fiş ve belge numarası yoksa talep hiç gönderilememeli. Kategori üst limitini aşan acil saha harcamalarında ise sistem talebi tamamen kilitlememeli ama kırmızı bir uyarı ve çalışan gerekçesiyle yöneticinin önüne düşürmeli. *(Kaynak: `İ-04`, `İ-05`, `İ-12`)*

**S4 (Analist):** *Departmanların aylık bütçe doluluğunu ne zaman ve nasıl görebiliyorsunuz?*  
**Zeynep Karaca:** İşte en büyük kör noktamız burası. Toplam 420.000 TL aylık bütçe tavanımız var; örneğin Saha Mühendisliği'nin 120.000 TL, Lojistik'in 110.000 TL, Muhasebe'nin 25.000 TL limiti bulunuyor. Ancak yöneticiler onay verirken o ay ne kadar harcandığını anlık göremiyor. Biz ancak ay sonunda Excel'i kapatırken fark ediyoruz ve yılda 4–5 kez sürpriz bütçe aşımıyla karşılaşıyoruz. Hem talep gönderilirken hem yönetici onay ekranında o departmanın kalan bütçesi anlık hesaplanmalı. *(Kaynak: `İ-06`, `İ-11`)*

**S5 (Analist):** *Yüksek tutarlı talepler için uyguladığınız ek bir onay veya kontrol kuralı var mı?*  
**Zeynep Karaca:** Evet, yönetim kurulu kararımız gereği **5.000 TL'nin üzerindeki** masraf veya iş avansı talepleri standart bir harcama gibi geçmemeli. 5.000 TL ve altındaki kurallara tam uyan talepler doğrudan departman yöneticisi onayından sonra ödeme kuyruğuna gelebilir; ancak 5.000 TL'yi aşan ya da bütçe aşımı yaratan talepler mutlaka *"Muhasebe Ön İnceleme"* bayrağıyla işaretlenip kademeli kontrolden geçmelidir. *(Kaynak: `İ-07`, `İ-08`)*

**S6 (Analist):** *Ödeme aşamasında IBAN, dekont ve çalışan bilgilendirmesinde hangi sorunlar yaşanıyor?*  
**Zeynep Karaca:** Çalışanların IBAN bilgisi İK'nın ayrı bir listesinde duruyor; her ödemede oradan kopyalıyoruz ve bazen eski IBAN'a para gönderme tehlikesi doğuyor. Ödeme süresi ortalama 9 iş gününü, Manisa ve Denizli'de 12 iş gününü bulduğu için çalışanlar günde onlarca kez telefonla *"talebin durumu ne, param yattı mı?"* diye soruyor. Biz ödemeyi bankadan yaptıktan sonra banka dekont numarasını sisteme girebilsek, çalışan da kendi ekranından anlık durumu, onay/ret notunu ve dekont numarasını görebilse telefon trafiğinin %90'ı biter. *(Kaynak: `İ-09`, `İ-10`)*

**S7 (Analist):** *Yeni bir sistemden öncelikli olarak hangi raporları ve yönetim özelliklerini beklersiniz?*  
**Zeynep Karaca:** İlk olarak ay ve departman seçip anlık *bütçe – gerçekleşen harcama – kalan bütçe – kullanım yüzdesi* tablosunu tek tıkla almak istiyoruz. Ayrıca kategori bazlı harcama ve üst limit aşım raporu ile tarihli ödeme/dekont dökümü çok değerli olur. Bir de enflasyon nedeniyle kategori üst limitlerini ve departman bütçelerini yılda birkaç kez güncelliyoruz; bunun için BT'ye talep açmadan muhasebe yetkisiyle kategori limitlerini, departman bütçelerini ve çalışan IBAN/aktiflik bilgilerini güncelleyebilmeliyiz. *(Kaynak: `İ-11`, `İ-12`)*

**S8 (Analist):** *Son olarak, yeni sisteme geçişte çalışanların veya yöneticilerin zorlanabileceği noktalar neler olabilir?*  
**Zeynep Karaca:** Özellikle Manisa ve Denizli'deki saha mühendisleri yıllardır WhatsApp'tan fotoğraf atmaya alışmış. Karmaşık bir ekran olursa direnç gösterirler. Her rol sadece kendi işini göreceği sade bir ekrana açılmalı; ayrıca tüm şirkete bir anda geçmek yerine ilk 2 hafta en yoğun departman olan Saha Mühendisliği ile Muhasebe'de pilot uygulama yaparsak geçiş çok sorunsuz olur. *(Kaynak: `İ-01`, Geçiş Stratejisi)*

---

## Ek-2: Simüle Anket Formu ve Sonuçları (`A-1` .. `A-8`)

> **ETİKET: SİMÜLASYON**  
> Bu anket formu ve 10 katılımcıya ait yanıt matrisi, Oya H. Yüregir (2001, Çizelge 6.5) anket hazırlama ilkelerine uygun olarak kurgusal kurum çalışanları için üretilmiş bir simülasyondur.

**Anket Kapak Bilgisi (Çizelge 6.5):** *Sayın Ege Lojistik ve Mühendislik A.Ş. Çalışanı, bu kısa anket (en fazla 2 sayfa, 8 kapalı uçlu soru) kurumsal masraf ve iş avansı süreçlerinin dijitalleştirilmesi amacıyla hazırlanmıştır. Anket soruları 2 kişilik pilot grupla test edilerek sadeleştirilmiştir. Yanıtlar yalnızca sistem analizi için kullanılacaktır. Son teslim tarihi: 21.12.2026 | İrtibat: Bilişim Sistemleri Analiz Birimi (Dahili: 1402).*

Ankette yöneltilen sekiz kapalı uçlu soru ve yanıt seçenekleri **Tablo E2.1**'de sunulmaktadır.

**Tablo E2.1:** Simüle Anket Soruları ve Kapalı Uçlu Seçenekleri (`A-1..A-8`, Çizelge 6.5) *(SİMÜLASYON)*

| Soru Kodu | Soru Metni | Seçenekler |
|---|---|---|
| **A-1** | Aylık ortalama kaç adet masraf/avans talebi oluşturuyor veya onaylıyorsunuz? | (a) 1–3 talep, (b) 4–8 talep, (c) 9+ talep/onay |
| **A-2** | Mevcut kâğıt/Excel sürecinde yaşadığınız en büyük darboğaz hangisidir? | (a) Geri ödeme gecikmesi, (b) Kayıp/eksik fiş iadesi, (c) Talep durumu belirsizliği |
| **A-3** | Talebinizin onay aşamasını ve ödeme durumunu sistemden anlık izlemek ister misiniz? | (a) Evet, (b) Kararsız, (c) Hayır |
| **A-4** | Tek bir masraf/avans talebine farklı kategorilerden birden fazla harcama kalemi ekleyebilmek ne kadar gereklidir? | (a) Kesinlikle Gerekli, (b) Kısmen, (c) Gereksiz |
| **A-5** | Sistemin zorunlu fiş ve kategori üst limitlerini gönderim anında otomatik kontrol etmesini destekliyor musunuz? | (a) Evet, (b) Kararsız, (c) Hayır *(Not alanı)* |
| **A-6** | Onay ve talep ekranlarında departmanın anlık aylık bütçe doluluk oranının görünmesi faydalı olur mu? | (a) Evet, (b) Kararsız, (c) Hayır |
| **A-7** | 5.000 TL üzerindeki taleplerin kademeli muhasebe ön incelemesine tabi tutulmasını uygun buluyor musunuz? | (a) Evet, (b) Kısmen, (c) Hayır |
| **A-8** | Yeni sistemde öncelikli olarak hangi rapor veya bilgi ekranını kullanırsınız? | (a) Departman bütçe ve masraf raporu, (b) Kişisel ödeme geçmişi ve dekont no, (c) Kategori bazlı harcama analizi |

Farklı departman, rol ve ofislerden seçilen 10 kurgusal katılımcının (`K01..K10`) bireysel anket yanıtları **Tablo E2.2**'de verilmiştir.

**Tablo E2.2:** 10 Kurgusal Katılımcının (`K01..K10`) Bireysel Yanıt Matrisi *(SİMÜLASYON)*

| Kod | Katılımcı (Departman / Rol / Ofis) | A-1 | A-2 | A-3 | A-4 | A-5 | A-6 | A-7 | A-8 |
|---|---|---|---|---|---|---|---|---|---|
| **K01** | Kerem Aydın (`SAHA` / Yönetici / İzmir) | 9+ | Eksik fiş | Evet | Kesinlikle | Evet | Evet | Evet | Dept. bütçe raporu |
| **K02** | Hakan Demirtaş (`LOJ` / Yönetici / İzmir) | 4–8 | Durum belirsiz | Evet | Kesinlikle | Evet | Evet | Evet | Dept. bütçe raporu |
| **K03** | Selin Yılmaz (`SATIS` / Yönetici / İzmir) | 4–8 | Durum belirsiz | Evet | Kesinlikle | Evet | Evet | Hayır | Dept. bütçe raporu |
| **K04** | Zeynep Karaca (`MUH` / Muhasebe / İzmir) | 9+ | Eksik fiş | Evet | Kesinlikle | Evet | Evet | Evet | Dept. bütçe raporu |
| **K05** | Murat Koç (`MUH` / Muhasebe / İzmir) | 9+ | Eksik fiş | Evet | Kesinlikle | Evet | Evet | Evet | Dept. bütçe raporu |
| **K06** | Emre Arslan (`SAHA` / Çalışan / Manisa) | 4–8 | Ödeme gecikme | Evet | Kesinlikle | Hayır* | Kararsız | Kısmen | Kişisel dekont |
| **K07** | Merve Özkan (`LOJ` / Çalışan / İzmir) | 1–3 | Ödeme gecikme | Evet | Kesinlikle | Evet | Evet | Evet | Kişisel dekont |
| **K08** | Caner Kılıç (`SATIS` / Çalışan / Denizli) | 1–3 | Ödeme gecikme | Evet | Kesinlikle | Kararsız | Evet | Kısmen | Kişisel dekont |
| **K09** | Buse Çelik (`BILGI` / Çalışan / İzmir) | 1–3 | Ödeme gecikme | Evet | Kısmen | Evet | Evet | Evet | Kategori analizi |
| **K10** | Elif Aksoy (`IK` / Çalışan / İzmir) | 1–3 | Ödeme gecikme | Kararsız | Kısmen | Evet | Evet | Evet | Kategori analizi |

*\*`K06` (Emre Arslan — Manisa Saha Mühendisi) açıklayıcı notu: "Acil saha malzeme alımlarında kategori üst limiti aşılabiliyor; sistem talebi tamamen kilitlememeli, gerekçe yazıp yönetici onayına gönderebilmeliyiz." Bu geri bildirim doğrudan `İ-05` ve Karar Tablosu `A2` (Ek Gerekçe / Üst Limit Uyarısı) kuralını şekillendirmiştir.*

**Tablo E2.2**'deki ham yanıtların yüzde dağılımları ve bu bulgulardan türetilen numaralı sistem ihtiyaçları **Tablo E2.3**'te özetlenmiştir.

**Tablo E2.3:** Simüle Anket Özet Dağılımı ve İhtiyaç Eşleştirmesi *(SİMÜLASYON)*

| Soru | Yanıt Dağılımı (n = 10) | Türetilen İhtiyaçlar |
|---|---|---|
| **A-1** | 1–3 talep: **%40** (4) \| 4–8 talep: **%30** (3) \| 9+ talep/onay: **%30** (3) | Hacim doğrulama |
| **A-2** | Geri ödeme gecikmesi: **%50** (5) \| Eksik fiş iadesi: **%30** (3) \| Durum belirsizliği: **%20** (2) | KBF-01, KBF-02, `İ-04`, `İ-10` |
| **A-3** | Evet: **%90** (9) \| Kararsız: **%10** (1 — `K10`) \| Hayır: %0 | `İ-01`, `İ-10` |
| **A-4** | Kesinlikle Gerekli: **%80** (8) \| Kısmen: **%20** (2 — `K09, K10`) \| Gereksiz: %0 | `İ-03` |
| **A-5** | Evet: **%80** (8) \| Kararsız: **%10** (1 — `K08`) \| Hayır: **%10** (1 — `K06`, esnek uyarı notu) | `İ-04`, `İ-05` |
| **A-6** | Evet: **%90** (9) \| Kararsız: **%10** (1 — `K06`) \| Hayır: %0 | `İ-06`, `İ-08` |
| **A-7** | Evet: **%70** (7) \| Kısmen: **%20** (2 — `K06, K08`) \| Hayır: **%10** (1 — `K03`) | `İ-07` |
| **A-8** | Departman bütçe raporu: **%50** (5) \| Kişisel ödeme/dekont: **%30** (3) \| Kategori analizi: **%20** (2) | `İ-09`, `İ-10`, `İ-11` |

---

## Ek-3: Simüle Belge İnceleme Örneği (`B-1`) *(Seçmeli — Kitap Çizelge 6.8)*

> **ETİKET: SİMÜLASYON**  
> Bu belge inceleme özeti, Yüregir (2001, Çizelge 6.8 ve s. 115) form inceleme soruları temel alınarak kurgusal kurumun mevcut `FR-MUH-04` kâğıt formu ve `Masraf_Takip_2026.xlsx` çalışma kitabı için simüle edilmiştir.

**İncelenen Belgeler ve Künye (Çizelge 6.8):**
* **Belge 1:** `FR-MUH-04` Kâğıt Masraf ve İş Avansı Talep Formu — Ayda ~340 kez çalışanlarca elle doldurulur, 1 asıl kopya halinde yönetici üzerinden muhasebeye gönderilir.
* **Belge 2:** `Masraf_Takip_2026.xlsx` — Muhasebe uzmanları tarafından haftalık güncellenen merkezi Excel tablosu.
* **Tespit Edilen Ham Alanlar:** `Form No`, `Talep Türü`, `Tarih`, `Sicil No`, `Ad Soyad`, `Departman`, `Yönetici`, `IBAN`, *[Tekrarlayan satırlar: Harcama Tarihi, Kategori, Satıcı, Fiş No, Tutar]*, `Elle Toplanan Genel Toplam`, `Durum`, `Yönetici İmza/Notu`, `Muhasebe İmza/Notu`, `Dekont No`.

Mevcut belgelerde saptanan yapısal ve veri kalitesi aksaklıkları **Tablo E3.1**'de somut iki kayıt kesiti üzerinden gösterilmiştir.

**Tablo E3.1:** Mevcut `Masraf_Takip_2026.xlsx` ve `FR-MUH-04` Örnek Kesiti ile Tespit Edilen Veri Sorunları *(SİMÜLASYON)*

| Form No | Çalışan & IBAN | Departman | Kalemler (Tek Hücre / Serbest Metin) | Elle Toplam | Durum & Dekont | Tespit Edilen Veri Kalitesi Sorunu |
|---|---|---|---|---:|---|---|
| `FR-2026-88` | Emre Arslan<br>`TR12 0006...` | Saha Müh. | `02.12 benzin Opet 2450 TL; 02.12 yemek Köfteci 800 TL` | `3.350 TL` | Ödendi *(Dekont yok)* | **1NF ihlali** (tekrarlayan kalemler tek hücrede); serbest metin kategori (`"benzin"`); **elle toplama hatası** (2.450 + 800 = 3.250 TL olmalı); eksik fiş numarası ve dekont no. |
| `FR-2026-91` | Caner Kılıç<br>`TR45 0001...` | Satış | `10.12 Otel Hilton Fiş:HLT-441 4500 TL; Akaryakıt Shell (Fiş kayıp) 1850 TL` | `6.350 TL` | Yönetici WhatsApp Onaylı | Zorunlu fiş kayıp olmasına rağmen onay sürecine girmiş; tutarsız kategori adlandırması (`"benzin"` vs `"Akaryakıt"`); IBAN her formda yeniden elle yazılmış; mükerrer fiş kontrolü yok. |

**Tablo E3.1**'de belgelenen bu bulgular, Bölüm 4.1'deki `0NF → 1NF → 2NF → 3NF` normalizasyon sürecinin ve SQLite veritabanı kısıtlarının (`UNIQUE`, `CHECK`, `FOREIGN KEY`) doğrudan dayanağını oluşturmuştur.

---

## Ek-4: Google Stitch İstemleri ve Ekran Tasarım Notları

Tüm masaüstü kurumsal web arayüzleri (`E-01` .. `E-07`) ve `R-01` rapor ekranı, önce Ekran Hiyerarşisi (`07-ekran-hiyerarsisi.mmd`) ve 44 alanlı Fiziksel Veri Sözlüğü kesinleştirildikten sonra ortak tasarım sistemi (Kurumsal Lacivert `#0F2D52`, Vurgu Mavisi `#1D63B8`, `Inter` yazı tipi, `1440 × 900 px` masaüstü ızgara, %100 Türkçe etiketler ve 6 standart durum rozeti) kullanılarak **Google Stitch** ile tasarlanmıştır. Stitch çıktılarının veri sözlüğüyle karşılaştırılması, silinen/eklenen alanlar ve her ekrana verilen birebir istemler aşağıda belgelenmiştir.

<!-- INCLUDE: ekranlar/stitch-istemleri.md -->

---

## Ek-5: Yapay Zekâ Kullanım Beyanı

Bu Sistem Tasarım Dosyası'nın hazırlanmasında yapay zekâ araçlarından simülasyon üretimi, diyagram/kod taslağı oluşturma, arayüz tasarımı ve tutarlılık doğrulama desteği alınmıştır. Üretilen her çıktı öğrenci tarafından ders kitabı (Yüregir, 2001), ödev rehberi ve kanonik veri sözlüğü esas alınarak tek tek incelenmiş, sayısal hesaplamalar ve SQL betikleri gerçek SQLite 3 ortamında çalıştırılarak doğrulanmıştır; teslim edilen tüm içeriğin doğruluğundan öğrenci sorumludur. Kullanılan araçlar, amaçlar, istem özetleri ve yapılan manuel düzeltmeler **Tablo E5.1**'de şeffaf biçimde beyan edilmektedir.

**Tablo E5.1:** Yapay Zekâ Kullanım Beyanı Tablosu

| Yapay Zekâ Aracı | Kullanım Amacı | Verilen İstem Özeti | Üretilen Çıktı Üzerinde Yapılan İnceleme ve Değişiklikler |
|---|---|---|---|
| **Gemini / Antigravity** | Simüle veri toplama belgelerinin (`G-1` görüşme, `A-1..A-8` 10 yanıtlı anket, `B-1` belge inceleme) kurgusal kurum profiline göre üretilmesi | *"Ege Lojistik ve Mühendislik A.Ş. (120 çalışan, 6 departman, 340 talep/ay) için Çizelge 6.3 ve 6.5 kurallarına uygun, `SİMÜLASYON` etiketli, farklı görüşler içeren görüşme ve 10 yanıtlı anket üret."* | Anket yanıtlarının homojenleşmemesi için `K06` (esnek saha uyarısı), `K03` ve `K10` farklı görüşleri eklendi; katılımcı adları `calisan` tablosundaki 10 kayıtla birebir eşleştirildi; tüm yüzdeler elle yeniden hesaplanarak `İ-01..İ-12` kaynak sütunlarıyla doğrulandı. |
| **Gemini / Antigravity** | Mermaid (`.mmd`) ve standart Gane-Sarson/RAD (`.drawio`) analiz–tasarım diyagram taslaklarının oluşturulması | *"0. ve 1. Düzey VAD'ı 12 dış akışla dengeli çiz; 6 varlıklı 3NF ER diyagramı, 3 düzey İFAD, 4 kararlı Akış Çizelgesi, Karar Ağacı, Ekran Hiyerarşisi ve UML Sınıf diyagramı üret."* | VAD taslaklarındaki olası karar/döngü ifadeleri ayıklandı; 0. ve 1. Düzey arasındaki `F1..F12` etiketleri harfiyen eşitlendi; Ekran Hiyerarşisi Yüregir Şekil 7.3'e göre altıgen menü + dikdörtgen ekran notasyonuna uyarlandı; tüm PNG/SVG çıktıları görsel olarak kontrol edildi. |
| **Gemini / Antigravity** | SQLite 3 fiziksel şema (`01-tablolar.sql`), örnek veri (`02-ornek-veri.sql`), rapor sorguları (`03-sorgular.sql`) ve `T-01..T-08` test doğrulaması | *"6 tablo ve 44 alanlı 3NF veri sözlüğünü `PRAGMA foreign_keys = ON`, `CHECK` ve kısmi `UNIQUE (satici_adi, belge_no)` kısıtlarıyla SQLite betiklerine dönüştür; 5 sorgu ve 8 test senaryosu çalıştır."* | Tüm SQL betikleri boş SQLite veritabanında sıfırdan çalıştırıldı; `masraf_talebi.toplam_tutar` değerlerinin `masraf_kalemi` toplamlarıyla kuruşu kuruşuna eşleştiği ve negatif testlerin (`T-02`, `T-07`) beklenen kısıt hatalarını ürettiği doğrulandı. |
| **Google Stitch** | Masaüstü kurumsal web arayüzleri (`E-01..E-07`) ve `R-01` bütçe raporu ekranlarının tasarlanması | *"EgeMasraf masaüstü web (`1440×900`, `#0F2D52` lacivert, `Inter`, %100 Türkçe) için ekran tanım kartı ve veri sözlüğü alanlarına göre `E-01..E-07` ekranlarını üret."* | Stitch tarafından üretilen ancak veri sözlüğünde karşılığı bulunmayan süsleme/ek alanlar (ör. para birimi seçici, dosya boyutu rozeti, parola sıfırlama bağlantısı vb.) kaldırıldı; tüm tablo başlıkları ve durum rozetleri (`Taslak..Reddedildi`) veri sözlüğüyle %100 hizalandı (ayrıntılar Ek-4'te). |
| **Gemini / Antigravity** | Sistem Tasarım Dosyası akademik Türkçe metin düzenleme, finansal NŞD/Başabaş doğrulaması ve Çizelge 7.1 PDF derlemesi | *"Tüm bölümleri Yüregir (2001) Çizelge 7.1 düzeninde, tablo/şekil numaralı ve metin içi atıflı olarak birleştir; 15–25 sayfa A4 PDF üret."* | NŞD (+139.166,67 TL), Başabaş (16 ay), B/C (1,41) ve ASA (8,45) hesaplamaları bağımsız olarak doğrulandı; kaynak kitabın ISBN (`975-85-61-05-7`) ve baskı bilgileri PDF künyesinden teyit edildi; tüm çapraz referanslar kontrol edildi. |
