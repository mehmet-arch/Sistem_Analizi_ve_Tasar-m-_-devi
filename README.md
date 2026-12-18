# EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi

**EgeMasraf**, **Ege Lojistik ve Mühendislik A.Ş.** (İzmir Merkez, Manisa OSB ve Denizli saha ofisleri; 120 çalışan, 6 departman, aylık ~340 talep, 420.000 TL/ay bütçe tavanı) için kâğıt `FR-MUH-04` formları, WhatsApp ve manuel `Masraf_Takip_2026.xlsx` tabanlı harcama süreçlerini dijitalleştirmek üzere **Sistem Geliştirme Yaşam Döngüsü (SGYD)** ilkeleriyle hazırlanmış dönem sonu **Sistem Tasarım Dosyası**, çalışan **SQLite 3** veritabanı ve **Google Stitch** arayüz prototip deposudur.

| Künye Alanı | Bilgi |
|---|---|
| **Sistem Adı** | EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi |
| **Kurgusal Kurum** | Ege Lojistik ve Mühendislik A.Ş. |
| **Ders** | Bilişim Sistemleri ve Teknolojileri Bölümü – Sistem Analizi ve Tasarımı |
| **Öğretim Elemanı** | Tuncay Sevindik |
| **Hazırlayan** | `[Ad Soyad]` |
| **Öğrenci No** | `[Öğrenci No]` |
| **Teslim Tarihi** | 25.12.2026 |
| **Kaynak Kitap** | Oya H. Yüregir, *Bilişimde Sistem Analizi ve Tasarımı* (Nobel Kitabevi, 2001) |

---

## Klasör Yapısı

```text
Sistem_Analizi_ve_Tasar-m-_-devi/
├── README.md                                        # Proje özeti, kurulum, Stitch ve SQLite rehberi
├── rapor/
│   ├── sistem-tasarim-dosyasi.pdf                   # Final Sistem Tasarım Dosyası (Çizelge 7.1, A4)
│   ├── build_pdf.py                                 # Markdown + PNG → PDF otomatik derleme betiği
│   └── sections/
│       ├── 00-kapak-ozet.md                         # Kapak künyesi, görev dağılımı ve yönetici özeti
│       ├── 01-planlama.md                           # Aşama 1: Kurum, Teklif, SWOT, KBF, ASA, Gantt, NŞD
│       ├── 02-analiz.md                             # Aşama 2: İhtiyaçlar (İ-01..İ-12), İFAD, VAD, VİD, Akış, Karar Tablosu, UML, RAD
│       ├── 03-tasarim.md                            # Aşama 3: Ekran Hiyerarşisi, E-01..E-07, R-01, Çapraz Listeler, Karar Ağacı, Konfigürasyon
│       ├── 04-veritabani-test-gecis.md              # Aşama 4: 0NF→3NF, 44 Alanlı Veri Sözlüğü, SQL/R-01 Çıktısı, T-01..T-08, Geçiş & Kılavuz
│       ├── 05-degerlendirme-kaynakca-ekler.md       # Değerlendirme, Kaynakça, Ek-1..Ek-5 (Simülasyonlar, Stitch, YZ Beyanı)
│       └── diyagram-aciklamalari.md                 # Diyagram envanteri ve ihtiyaç izlenebilirliği referansı
├── diyagramlar/
│   ├── 01-gantt.{mmd,png,svg}                       # 8 saatlik proje takvimi (Gantt)
│   ├── 02-ifad.{mmd,png,svg}                        # 3 düzeyli İş Fonksiyonları Ayrıştırma Diyagramı
│   ├── 03-vad-baglam.{mmd,png,svg}                  # 0. Düzey Bağlam VAD (12 dış akış: F1..F12)
│   ├── 04-vad-duzey1.{mmd,png,svg}                  # 1. Düzey VAD (5 süreç, 6 depo, 12/12 dengeli)
│   ├── 05-er-diyagrami.{mmd,png,svg}                # 3NF Varlık İlişki Diyagramı (6 tablo, 44 alan)
│   ├── 06-akis-cizelgesi.{mmd,png,svg}              # Talep gönderim ve K1..K4 kural akış çizelgesi
│   ├── 07-ekran-hiyerarsisi.{mmd,png,svg}           # Ekran Hiyerarşisi (Yüregir Şekil 7.3)
│   ├── 08-karar-agaci.{mmd,png,svg}                 # K1..K4 → R1..R7 Karar Ağacı
│   ├── 09-uml-sinif.{mmd,png,svg}                   # UML Sınıf Diyagramı (6 sınıf)
│   ├── 10-sistem-konfigurasyonu.{mmd,png,svg}       # 3 Katmanlı İstemci–Sunucu Mimarisi
│   └── drawio/
│       ├── 03-vad-baglam-gane-sarson.drawio         # Standart Gane-Sarson 0. Düzey VAD
│       ├── 04-vad-duzey1-gane-sarson.drawio         # Standart Gane-Sarson 1. Düzey VAD
│       └── 11-rol-aktivite-diyagrami.{drawio,png,svg} # Rol Aktivite Diyagramı (RAD — Şekil 6.8)
├── ekranlar/
│   ├── stitch-istemleri.md                          # Kopyala-yapıştır hazır Google Stitch istemleri (Ek-4)
│   ├── E-01-giris.png                               # Giriş Ekranı
│   ├── E-02-calisan-paneli.png                      # Çalışan Ana Paneli
│   ├── E-03-yeni-talep.png                          # Yeni Masraf / Avans Talebi ve Kalem Girişi
│   ├── E-04-yonetici-onay.png                       # Yönetici Onay Kuyruğu ve Talep İnceleme
│   ├── E-05-muhasebe-odeme.png                      # Muhasebe Kontrol ve Ödeme Ekranı
│   ├── E-06-departman-raporu.png                    # Departman Bütçe ve Masraf Raporu (R-01)
│   └── E-07-kategori-butce.png                      # Kategori Üst Limitleri ve Bütçe Tanımları
└── veritabani/
    ├── 01-tablolar.sql                              # 3NF DDL (6 tablo, 44 alan, FK/CHECK/UNIQUE)
    ├── 02-ornek-veri.sql                            # 79 satırlık gerçekçi Ege Lojistik örnek verisi
    ├── 03-sorgular.sql                              # R-01..R-03 raporları, onay kuyruğu, KBF-01 ve K1..K4 sorguları
    ├── 04-testler.sql                               # T-01..T-08 karar dalı ve kısıt doğrulama testleri
    └── test-sonuclari.txt                           # Boş SQLite veritabanında alınmış gerçek çıktı günlüğü
```

---

## Kapak Bilgilerini (`[Ad Soyad]`, `[Öğrenci No]`) Güncelleme

Teslim öncesinde kendi ad soyad ve öğrenci numaranızı işlemek için şu dosyalardaki `[Ad Soyad]` ve `[Öğrenci No]` yer tutucularını güncelleyin:

1. `rapor/sections/00-kapak-ozet.md` (Kapak künyesi ve Görev Dağılımı Tablosu)
2. `rapor/sections/04-veritabani-test-gecis.md` (Bölüm 4.2 Test Spesifikasyonu üst bilgisi)
3. `README.md` (Üstteki künye tablosu)

Ardından depo kök dizininde tek komutla PDF'i yeniden üretin:

```bash
python3 rapor/build_pdf.py
```

---

## Google Stitch (`https://stitch.google.com/`) ile Kendi Ekranlarınızı Üretme ve PDF'i Yenileme

Depodaki `ekranlar/E-01..E-07*.png` dosyaları, veri sözlüğündeki 44 alanla %100 uyumlu yüksek çözünürlüklü referans ekran prototipleridir. Kendi Google Stitch hesabınızda yeni ekran görüntüleri üretip raporu tek adımda yenilemek için:

1. **İstemleri Kopyalayın:** `ekranlar/stitch-istemleri.md` dosyasını açın; **`https://stitch.google.com/`** üzerinde *Web / Desktop (`1440×900`)* projesi başlatarak *Birleşik Tasarım Dili* bloğunu ve `E-01`..`E-07` ekran istemlerini sırayla uygulayın. Üretilen ekranları her istemin altındaki *Veri Sözlüğü Kontrol Notu* ile karşılaştırıp fazla alanları temizleyin.
2. **PNG Olarak Kaydedin:** Onaylanan ekranları `ekranlar/` klasöründeki mevcut dosyaların üzerine birebir aynı adlarla (`E-01-giris.png`, `E-02-calisan-paneli.png`, `E-03-yeni-talep.png`, `E-04-yonetici-onay.png`, `E-05-muhasebe-odeme.png`, `E-06-departman-raporu.png`, `E-07-kategori-butce.png`) kaydedin.
3. **PDF'i Yenileyin:** Depo kök dizininden aşağıdaki komutu çalıştırarak yeni PNG'leri ve güncel `stitch-istemleri.md` içeriğini `rapor/sistem-tasarim-dosyasi.pdf` dosyasına otomatik yansıtın:

```bash
python3 rapor/build_pdf.py
```

---

## SQLite Veritabanını Sıfırdan Çalıştırma ve Test Etme

Tüm SQL betikleri standart **SQLite 3** (`PRAGMA foreign_keys = ON;`) ile sıfırdan boş bir veritabanında hatasız çalışacak şekilde doğrulanmıştır:

```bash
# 1. Temiz veritabanı oluştur ve şemayı (6 tablo, 44 alan) kur
rm -f egemasraf.db
sqlite3 -bail egemasraf.db < veritabani/01-tablolar.sql

# 2. 79 kayıtlık Ege Lojistik örnek verisini yükle ve bütünlüğü doğrula
sqlite3 -bail egemasraf.db < veritabani/02-ornek-veri.sql
sqlite3 egemasraf.db "PRAGMA foreign_keys = ON; PRAGMA foreign_key_check; PRAGMA integrity_check;"

# 3. R-01..R-03 raporlarını, onay kuyruğunu ve K1..K4 denetim sorgularını çalıştır
sqlite3 -header -column egemasraf.db < veritabani/03-sorgular.sql

# 4. T-01..T-08 karar dalı ve negatif kısıt testlerini yürüt
sqlite3 -header -column egemasraf.db < veritabani/04-testler.sql
```

Canlı SQLite çalıştırma günlüğü ve `8/8 GEÇTİ` doğrulama kayıtları [`veritabani/test-sonuclari.txt`](veritabani/test-sonuclari.txt) dosyasında arşivlenmiştir.