# 4. Veritabanı, Test ve Uygulamaya Geçiş (Aşama 4 — Kitap Bölüm 8)

Bu bölümde, Analiz aşamasında geliştirilen kavramsal Varlık İlişki Diyagramı (VİD) ve Veri Sözlüğü, normalizasyon adımlarından geçirilerek üçüncü normal formda (3NF) çalışan bir **SQLite 3** fiziksel veritabanına dönüştürülmekte; rapor ve iş kuralı sorguları canlı olarak yürütülmekte, akış çizelgesindeki tüm karar dalları (`K1..K4`) test spesifikasyonu (`T-01..T-08`) ile doğrulanmakta ve Ege Lojistik ve Mühendislik A.Ş. için uygulamaya geçiş, kullanıcı kılavuzu ve değişim yönetimi planı sunulmaktadır (Yüregir, 2001, Bölüm 8).

---

## 4.1 VİD'den Veritabanına

### 4.1.1 Normalizasyon Süreci (0NF → 1NF → 2NF → 3NF)

Yüregir (2001, Bölüm 6.3 ve 6.4.3), normalizasyonu *farklı yerlerde tanımlanmış aynı veri elemanlarının tek bir varlıkta toplanması ve Veri Akış Diyagramındaki (VAD) veri depolarından tutarlı fiziksel veritabanı tablolarının türetilmesi* süreci olarak tanımlar. Ege Lojistik ve Mühendislik A.Ş.'nin mevcut kâğıt **`FR-MUH-04` Masraf ve İş Avansı Talep Formu** ile **`Masraf_Takip_2026.xlsx`** çalışma kitabından başlayan ilişkisel normalizasyon adımları aşağıda kanıtlanmıştır:

**0NF (Normalleştirilmemiş Ham Form Yapısı):**
Mevcut kâğıt formda çalışan, departman, çoklu harcama kalemleri ve onay/ödeme adımları tek bir kayıt içinde tekrarlayan gruplar `{...}` halinde tutulmaktadır:

```text
MASRAF_FORMU_HAM(
    talep_no, talep_turu, talep_tarihi,
    sicil_no, ad_soyad, eposta, rol, unvan, iban,
    departman_kodu, departman_adi, aylik_butce, yonetici_adi,
    { kategori_kodu, kategori_adi, ust_limit, belge_zorunlu,
      harcama_tarihi, satici_adi, belge_no, tutar, belge_ekli, kalem_aciklama },
    toplam_tutar, durum,
    { asama, karar, islem_yapan, islem_tarihi, onay_aciklama, dekont_no }
)
```
*Tespit Edilen Sorunlar:* Çok değerli (tekrarlayan) harcama kalemleri ve onay kayıtları tek satırda iç içe olduğundan ekleme, güncelleme ve silme anomalileri (örneğin bir çalışanın IBAN bilgisinin her formda yeniden yazılması, kategori adlarının serbest metinle tutarsız girilmesi ve aynı fişin tekrar kontrol edilememesi) oluşmaktadır.

**1NF (Birinci Normal Form — Atomik Alanlar ve Birincil Anahtar):**
Tekrarlayan harcama kalemi ve onay/ödeme grupları ayrı satırlara açılarak her hücrenin tek (atomik) değer taşıması sağlanır ve bileşik birincil anahtarlar tanımlanır:
* `TALEP_KALEM_1NF(talep_no [PK], kalem_sira_no [PK], talep_turu, talep_tarihi, sicil_no, ad_soyad, eposta, rol, unvan, iban, departman_kodu, departman_adi, aylik_butce, yonetici_adi, toplam_tutar, durum, kategori_kodu, kategori_adi, ust_limit, belge_zorunlu, harcama_tarihi, satici_adi, belge_no, tutar, belge_ekli, kalem_aciklama)`
* `ONAY_ISLEM_1NF(talep_no [PK], islem_sira_no [PK], islem_yapan_sicil, asama, karar, islem_tarihi, aciklama, dekont_no)`

*Kalan Sorun (Kısmi Bağımlılıklar):* `TALEP_KALEM_1NF` tablosunda `talep_turu`, `talep_tarihi`, `sicil_no`, `ad_soyad`, `departman_adi`, `toplam_tutar` ve `durum` alanları bileşik anahtarın tamamına `(talep_no, kalem_sira_no)` değil, **yalnızca `talep_no` parçasına** bağımlıdır.

**2NF (İkinci Normal Form — Kısmi Bağımlılıkların Giderilmesi):**
Yalnızca `talep_no`ya bağımlı başlık alanları talep tablosuna, kaleme özgü alanlar kalem tablosuna ve onay adımları onay/ödeme tablosuna ayrılır; yapay artan birincil anahtarlar (`talep_id`, `kalem_id`, `islem_id`) atanır:
* `masraf_talebi_2NF(talep_id [PK], talep_no [UQ], talep_turu, talep_tarihi, aciklama, toplam_tutar, durum, calisan_id, sicil_no, ad_soyad, eposta, rol, unvan, iban, aktif_mi, departman_id, departman_kodu, departman_adi, aylik_butce, yonetici_adi)`
* `masraf_kalemi_2NF(kalem_id [PK], talep_id [FK], kategori_id, kategori_kodu, kategori_adi, ust_limit, belge_zorunlu, harcama_tarihi, satici_adi, belge_no, tutar, belge_ekli, kalem_aciklama)`
* `onay_odeme(islem_id [PK], talep_id [FK], islem_yapan_id [FK], asama, karar, islem_tarihi, aciklama, dekont_no)`

*Kalan Sorun (Geçişli / Transitive Bağımlılıklar):* Anahtar olmayan alanlar arasında üç geçişli bağımlılık zinciri sürmektedir:
1. `talep_id → calisan_id → (sicil_no, ad_soyad, eposta, rol, unvan, iban, aktif_mi, departman_id)`
2. `calisan_id → departman_id → (departman_kodu, departman_adi, aylik_butce, yonetici_adi)`
3. `kalem_id → kategori_id → (kategori_kodu, kategori_adi, ust_limit, belge_zorunlu)`

**3NF (Üçüncü Normal Form — Geçişli Bağımlılıkların Giderilmesi):**
Yukarıdaki geçişli bağımlılıklar ayrı ana varlıklara (`departman`, `calisan`, `masraf_kategorisi`) çıkarılarak **6 tabloluk, çoka-çok ilişkisiz 3NF ilişkisel şema** elde edilir:
1. `departman(departman_id [PK], departman_kodu, departman_adi, aylik_butce, yonetici_adi)`
2. `calisan(calisan_id [PK], departman_id [FK], sicil_no, ad_soyad, eposta, rol, unvan, iban, aktif_mi)`
3. `masraf_kategorisi(kategori_id [PK], kategori_kodu, kategori_adi, ust_limit, belge_zorunlu)`
4. `masraf_talebi(talep_id [PK], calisan_id [FK], talep_no, talep_turu, talep_tarihi, aciklama, toplam_tutar, durum)`
5. `masraf_kalemi(kalem_id [PK], talep_id [FK], kategori_id [FK], harcama_tarihi, satici_adi, belge_no, tutar, belge_ekli, kalem_aciklama)`
6. `onay_odeme(islem_id [PK], talep_id [FK], islem_yapan_id [FK], asama, karar, islem_tarihi, aciklama, dekont_no)`

Bu yapıda `masraf_talebi` ile `masraf_kategorisi` arasındaki doğal çoka-çok (`M:N`) ilişki, **`masraf_kalemi`** çözüm tablosu aracılığıyla iki adet `1:N` ilişkiye dönüştürülmüştür. *(Tasarım Notu: `masraf_talebi.toplam_tutar` alanı, yüksek hızlı bütçe raporlaması ve onay anındaki tutar bütünlüğünün korunması amacıyla kontrollü özet alanı olarak tutulmakta ve kalem ekleme/güncelleme işlemlerinde senkronize edilmektedir.)*

---

### 4.1.2 Fiziksel Veri Sözlüğü (6 Tablo, 44 Alan — Şekil 6.7)

Yüregir (2001, Şekil 6.7) standardı uyarınca önce tüm varlıkların tahmini hacim ve aylık dinamizm profili **Tablo 4.1**'de, ardından 6 tablonun 44 alanına ait eksiksiz fiziksel veri sözlüğü (**Tablo 4.2 – Tablo 4.7**) sunulmaktadır.

**Tablo 4.1.** Varlık Hacim ve Aylık İşlem Dinamizmi Özeti (Şekil 6.7 Üst Bilgisi)

| Varlık (Tablo) Adı | VAD Deposu | Alan Sayısı | Min. Kayıt | Maks. Kayıt (3 Yıl) | İlave (adet/ay) | Değişiklik (adet/ay) | İptal (adet/ay) |
|---|---|---:|---:|---:|---:|---:|---:|
| `departman` | `D1 Departmanlar` | 5 | 6 | 15 | 0–1 | 1–2 | 0 |
| `calisan` | `D2 Çalışanlar` | 9 | 12 | 250 | 2–4 | 3–5 | 0 (pasifleştirme) |
| `masraf_kategorisi` | `D3 Masraf Kategorileri` | 5 | 6 | 25 | 0–1 | 1–2 | 0 |
| `masraf_talebi` | `D4 Masraf Talepleri` | 8 | 11 | 15.000 | ~340 | ~680 | ~5 (taslak) |
| `masraf_kalemi` | `D5 Masraf Kalemleri` | 9 | 23 | 40.000 | ~750 | ~60 | ~10 (taslak) |
| `onay_odeme` | `D6 Onay ve Ödeme Kayıtları` | 8 | 21 | 45.000 | ~950 | 0 (değişmez log) | 0 |

**Tablo 4.2.** Fiziksel Veri Sözlüğü — `departman` Tablosu (5 Alan)

| Alan Adı | Veri Tipi | Uzunluk / Kısıtlar | NULL | Anahtar | Varsayılan | İş Açıklaması |
|---|---|---|---|---|---|---|
| `departman_id` | `INTEGER` | `AUTOINCREMENT` | NOT NULL | PK | Otomatik | Departman benzersiz kimlik numarası |
| `departman_kodu` | `TEXT` | `UNIQUE`, `CHECK (length(departman_kodu) BETWEEN 2 AND 10)` | NOT NULL | UQ | — | Kısa departman kodu (ör. `SAHA`, `LOJ`) |
| `departman_adi` | `TEXT` | `CHECK (length(departman_adi) BETWEEN 2 AND 80)` | NOT NULL | — | — | Departmanın tam kurumsal adı |
| `aylik_butce` | `REAL` | `CHECK (aylik_butce > 0)` | NOT NULL | — | — | Aylık masraf ve iş avansı bütçe tavanı (TL) |
| `yonetici_adi` | `TEXT` | `CHECK (length(yonetici_adi) BETWEEN 3 AND 80)` | NOT NULL | — | — | Departmandan sorumlu yöneticinin adı soyadı |

**Tablo 4.3.** Fiziksel Veri Sözlüğü — `calisan` Tablosu (9 Alan)

| Alan Adı | Veri Tipi | Uzunluk / Kısıtlar | NULL | Anahtar | Varsayılan | İş Açıklaması |
|---|---|---|---|---|---|---|
| `calisan_id` | `INTEGER` | `AUTOINCREMENT` | NOT NULL | PK | Otomatik | Çalışan benzersiz kimlik numarası |
| `departman_id` | `INTEGER` | `REFERENCES departman(departman_id) ON UPDATE CASCADE ON DELETE RESTRICT` | NOT NULL | FK | — | Çalışanın bağlı olduğu departman kimliği |
| `sicil_no` | `TEXT` | `UNIQUE`, `CHECK (length(sicil_no) BETWEEN 4 AND 20)` | NOT NULL | UQ | — | Kurumsal çalışan sicil numarası (ör. `EGE-1001`) |
| `ad_soyad` | `TEXT` | `CHECK (length(ad_soyad) BETWEEN 3 AND 80)` | NOT NULL | — | — | Çalışanın adı ve soyadı |
| `eposta` | `TEXT` | `UNIQUE`, `CHECK (eposta LIKE '%@%' AND length(eposta) BETWEEN 6 AND 120)` | NOT NULL | UQ | — | Kurumsal e-posta adresi (sistem giriş kimliği) |
| `rol` | `TEXT` | `CHECK (rol IN ('Calisan','Yonetici','Muhasebe'))` | NOT NULL | — | `'Calisan'` | Sistem yetkilendirme rolü |
| `unvan` | `TEXT` | `CHECK (length(unvan) BETWEEN 2 AND 80)` | NOT NULL | — | — | Kurumsal görev unvanı |
| `iban` | `TEXT` | `CHECK (length(iban) = 26 AND iban LIKE 'TR%')` | NOT NULL | — | — | Masraf/avans ödemesi için 26 haneli TR IBAN |
| `aktif_mi` | `INTEGER` | `CHECK (aktif_mi IN (0, 1))` | NOT NULL | — | `1` | Hesap aktiflik durumu (`1`: Aktif, `0`: Pasif) |

**Tablo 4.4.** Fiziksel Veri Sözlüğü — `masraf_kategorisi` Tablosu (5 Alan)

| Alan Adı | Veri Tipi | Uzunluk / Kısıtlar | NULL | Anahtar | Varsayılan | İş Açıklaması |
|---|---|---|---|---|---|---|
| `kategori_id` | `INTEGER` | `AUTOINCREMENT` | NOT NULL | PK | Otomatik | Masraf kategorisi benzersiz kimlik numarası |
| `kategori_kodu` | `TEXT` | `UNIQUE`, `CHECK (length(kategori_kodu) BETWEEN 2 AND 15)` | NOT NULL | UQ | — | Kısa kategori kodu (ör. `YAKIT`, `KONAK`) |
| `kategori_adi` | `TEXT` | `CHECK (length(kategori_adi) BETWEEN 2 AND 60)` | NOT NULL | — | — | Masraf kategorisi adı |
| `ust_limit` | `REAL` | `CHECK (ust_limit > 0)` | NOT NULL | — | — | Tek harcama kalemi için izin verilen üst limit (TL) |
| `belge_zorunlu` | `INTEGER` | `CHECK (belge_zorunlu IN (0, 1))` | NOT NULL | — | `1` | Fiş/fatura zorunluluğu (`1`: Zorunlu, `0`: İsteğe Bağlı) |

**Tablo 4.5.** Fiziksel Veri Sözlüğü — `masraf_talebi` Tablosu (8 Alan)

| Alan Adı | Veri Tipi | Uzunluk / Kısıtlar | NULL | Anahtar | Varsayılan | İş Açıklaması |
|---|---|---|---|---|---|---|
| `talep_id` | `INTEGER` | `AUTOINCREMENT` | NOT NULL | PK | Otomatik | Masraf/avans talebi benzersiz kimlik numarası |
| `calisan_id` | `INTEGER` | `REFERENCES calisan(calisan_id) ON UPDATE CASCADE ON DELETE RESTRICT` | NOT NULL | FK | — | Talebi oluşturan çalışan kimliği |
| `talep_no` | `TEXT` | `UNIQUE`, `CHECK (length(talep_no) BETWEEN 6 AND 25)` | NOT NULL | UQ | — | Kurumsal talep takip kodu (ör. `MSF-2026-0001`) |
| `talep_turu` | `TEXT` | `CHECK (talep_turu IN ('Masraf','Avans'))` | NOT NULL | — | `'Masraf'` | Talebin türü (`Masraf` veya `Avans`) |
| `talep_tarihi` | `DATE` | ISO-8601 `YYYY-MM-DD`, `CHECK (length(talep_tarihi) = 10)` | NOT NULL | — | `(date('now'))` | Talebin oluşturulduğu tarih |
| `aciklama` | `TEXT` | `CHECK (length(aciklama) BETWEEN 5 AND 500)` | NOT NULL | — | — | Talebin iş amacı veya üst limit/yüksek tutar gerekçesi |
| `toplam_tutar` | `REAL` | `CHECK (toplam_tutar >= 0)` | NOT NULL | — | `0.0` | Talebe bağlı tüm kalemlerin toplam tutarı (TL) |
| `durum` | `TEXT` | `CHECK (durum IN ('Taslak','Yonetici_Onayinda','Muhasebe_Incelemede','Onaylandi','Odendi','Reddedildi'))` | NOT NULL | — | `'Taslak'` | Talebin iş akışındaki güncel durumu |

**Tablo 4.6.** Fiziksel Veri Sözlüğü — `masraf_kalemi` Tablosu (9 Alan — `M:N` Çözüm Tablosu)

| Alan Adı | Veri Tipi | Uzunluk / Kısıtlar | NULL | Anahtar | Varsayılan | İş Açıklaması |
|---|---|---|---|---|---|---|
| `kalem_id` | `INTEGER` | `AUTOINCREMENT` | NOT NULL | PK | Otomatik | Harcama kalemi benzersiz kimlik numarası |
| `talep_id` | `INTEGER` | `REFERENCES masraf_talebi(talep_id) ON UPDATE CASCADE ON DELETE CASCADE` | NOT NULL | FK | — | Kalemin bağlı olduğu talep kimliği |
| `kategori_id` | `INTEGER` | `REFERENCES masraf_kategorisi(kategori_id) ON UPDATE CASCADE ON DELETE RESTRICT` | NOT NULL | FK | — | Harcama kategorisi kimliği |
| `harcama_tarihi` | `DATE` | ISO-8601 `YYYY-MM-DD`, `CHECK (length(harcama_tarihi) = 10)` | NOT NULL | — | — | Harcamanın yapıldığı veya avansın planlandığı tarih |
| `satici_adi` | `TEXT` | `CHECK (length(satici_adi) BETWEEN 2 AND 100)` | NOT NULL | — | — | Harcama yapılan firma / satıcı adı |
| `belge_no` | `TEXT` | `ck_masraf_kalemi_belge_no` + Kısmi `UNIQUE (satici_adi, belge_no) WHERE belge_no IS NOT NULL` | NULL | UQ (kısmi) | `NULL` | Fiş/fatura numarası (`belge_ekli=1` iken zorunlu; mükerrer fişi engeller) |
| `tutar` | `REAL` | `CHECK (tutar > 0)` | NOT NULL | — | — | Harcama kaleminin tutarı (TL) |
| `belge_ekli` | `INTEGER` | `CHECK (belge_ekli IN (0, 1))` | NOT NULL | — | `0` | Fiş/fatura eklenme durumu (`1`: Ekli, `0`: Yok) |
| `kalem_aciklama` | `TEXT` | `CHECK (kalem_aciklama IS NULL OR length(kalem_aciklama) <= 250)` | NULL | — | `NULL` | Kaleme özgü kısa açıklama |

**Tablo 4.7.** Fiziksel Veri Sözlüğü — `onay_odeme` Tablosu (8 Alan)

| Alan Adı | Veri Tipi | Uzunluk / Kısıtlar | NULL | Anahtar | Varsayılan | İş Açıklaması |
|---|---|---|---|---|---|---|
| `islem_id` | `INTEGER` | `AUTOINCREMENT` | NOT NULL | PK | Otomatik | Onay veya ödeme işlemi benzersiz kimlik numarası |
| `talep_id` | `INTEGER` | `REFERENCES masraf_talebi(talep_id) ON UPDATE CASCADE ON DELETE CASCADE` | NOT NULL | FK | — | İşlemin ait olduğu talep kimliği |
| `islem_yapan_id` | `INTEGER` | `REFERENCES calisan(calisan_id) ON UPDATE CASCADE ON DELETE RESTRICT` | NOT NULL | FK | — | Onay/ret/ödeme işlemini gerçekleştiren yetkili çalışan |
| `asama` | `TEXT` | `CHECK (asama IN ('Yonetici_Onayi','Muhasebe_Kontrol','Odeme'))` | NOT NULL | — | — | İşlemin yapıldığı iş akışı aşaması |
| `karar` | `TEXT` | `CHECK (karar IN ('Onaylandi','Reddedildi','Odendi'))` + `ck_onay_odeme_asama_karar` | NOT NULL | — | — | Aşamada verilen karar veya ödeme sonucu |
| `islem_tarihi` | `DATETIME` | ISO-8601 `YYYY-MM-DD HH:MM:SS`, `CHECK (length(islem_tarihi) = 19)` | NOT NULL | — | `(datetime('now'))` | İşlemin gerçekleştiği tarih ve saat |
| `aciklama` | `TEXT` | `CHECK (aciklama IS NULL OR length(aciklama) <= 400)` | NULL | — | `NULL` | Onay notu, ret gerekçesi veya ödeme açıklaması |
| `dekont_no` | `TEXT` | `ck_onay_odeme_dekont_zorunlu` (`asama='Odeme'` iken zorunlu, `>= 4` karakter) | NULL | — | `NULL` | Banka EFT/havale dekont numarası |

---

### 4.1.3 SQL Betikleri, Örnek DDL ve R-01 Rapor Sorgusu Gerçek Çalışma Çıktısı

Fiziksel veritabanı dört modüler SQL betiği ve bir canlı doğrulama kaydı olarak `veritabani/` klasöründe konumlandırılmıştır. Tüm betikler sıfırdan oluşturulan boş bir SQLite 3.50.6 veritabanında `sqlite3 -bail` ile **sıfır hata** vererek yürütülmüştür (**Tablo 4.8** ve **Tablo 4.9**).

**Tablo 4.8.** Veritabanı Betik Envanteri (`veritabani/`)

| Dosya | İçerik ve Kapsam | Doğrulama Durumu |
|---|---|---|
| `veritabani/01-tablolar.sql` | `PRAGMA foreign_keys = ON;`, 6 tablo, 44 alan, tüm PK/FK/CHECK/UNIQUE kısıtları, mükerrer fiş kısmi tekil indeksi ve 8 performans indeksi | Boş DB'de **0 hata** |
| `veritabani/02-ornek-veri.sql` | Ege Lojistik için 6 departman, 12 çalışan, 6 kategori, 11 talep, 23 kalem ve 21 onay/ödeme kaydı (toplam 79 kayıt; her tabloda ≥ 6 kayıt) | Boş DB'de **0 hata**, 0 FK ihlali |
| `veritabani/03-sorgular.sql` | 6 rapor, onay kuyruğu, KBF-01 ödeme süresi ve K1–K4 iş kuralı denetim sorgusu (`JOIN`, `GROUP BY`, `HAVING`, `CASE`, `julianday`) | Boş DB'de **0 hata** |
| `veritabani/04-testler.sql` | `T-01 .. T-08` karar dalı ve negatif kısıt doğrulama test betiği | **8/8 GEÇTİ** (`test-sonuclari.txt`) |

**Tablo 4.9.** Canlı SQLite Bütünlük ve Kayıt Sayısı Özeti (`PRAGMA integrity_check = ok`, `PRAGMA foreign_key_check = 0 ihlal`)

| Tablo Adı | Alan Sayısı | Yüklenen Kayıt | Asgari Şart (≥ 5) | Bütünlük Durumu |
|---|---:|---:|:---:|---|
| `departman` | 5 | 6 | Sağlandı | 420.000,00 TL toplam aylık bütçe |
| `calisan` | 9 | 12 | Sağlandı | 10 anket katılımcısı (`K01..K10`) + `BILGI`/`IK` yöneticileri |
| `masraf_kategorisi` | 5 | 6 | Sağlandı | 5 belge zorunlu + 1 isteğe bağlı (`DIGER`) |
| `masraf_talebi` | 8 | 11 | Sağlandı | Tüm 6 `durum` ve `Masraf`/`Avans` türleri mevcut |
| `masraf_kalemi` | 9 | 23 | Sağlandı | 11/11 talep tutarı `SUM(tutar)` ile kuruşu kuruşuna eşit |
| `onay_odeme` | 8 | 21 | Sağlandı | 5 tamamlanmış ödeme (`DKT-202612-001`..`005`) ve 1 ret kaydı |
| **TOPLAM** | **44** | **79** | **6/6 Tablo** | **3NF ve Referans Bütünlüğü Tam** |

**Seçilmiş `CREATE TABLE` ve Kısmi Tekil İndeks Kesiti (`veritabani/01-tablolar.sql`):**

```sql
PRAGMA foreign_keys = ON;

CREATE TABLE masraf_kalemi (
    kalem_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    talep_id        INTEGER NOT NULL REFERENCES masraf_talebi(talep_id)
                            ON UPDATE CASCADE ON DELETE CASCADE,
    kategori_id     INTEGER NOT NULL REFERENCES masraf_kategorisi(kategori_id)
                            ON UPDATE CASCADE ON DELETE RESTRICT,
    harcama_tarihi  DATE    NOT NULL CHECK (length(harcama_tarihi) = 10),
    satici_adi      TEXT    NOT NULL CHECK (length(satici_adi) BETWEEN 2 AND 100),
    belge_no        TEXT    DEFAULT NULL,
    tutar           REAL    NOT NULL CHECK (tutar > 0),
    belge_ekli      INTEGER NOT NULL DEFAULT 0 CHECK (belge_ekli IN (0, 1)),
    kalem_aciklama  TEXT    DEFAULT NULL
                            CHECK (kalem_aciklama IS NULL OR length(kalem_aciklama) <= 250),
    CONSTRAINT ck_masraf_kalemi_belge_no
        CHECK (belge_ekli = 0 OR (belge_no IS NOT NULL AND length(trim(belge_no)) >= 3))
);

-- İ-04: Aynı satıcı ve belge numarasıyla mükerrer fiş girişini veritabanında engeller
CREATE UNIQUE INDEX uq_masraf_kalemi_mukerrer_belge
    ON masraf_kalemi(satici_adi, belge_no)
    WHERE belge_no IS NOT NULL;
```

**Ana Rapor Sorgusu — `R-01` Departman Bazlı Aylık Bütçe ve Masraf Özet Raporu (`veritabani/03-sorgular.sql` — Sorgu 1):**

```sql
SELECT
    d.departman_kodu                                                      AS departman_kodu,
    d.departman_adi                                                       AS departman_adi,
    d.yonetici_adi                                                        AS yonetici_adi,
    COUNT(DISTINCT CASE
        WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
        THEN mt.talep_id END)                                             AS talep_sayisi,
    ROUND(d.aylik_butce, 2)                                               AS aylik_butce_tl,
    ROUND(COALESCE(SUM(CASE
        WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
        THEN mt.toplam_tutar ELSE 0 END), 0), 2)                          AS gerceklesen_harcama_tl,
    ROUND(COALESCE(SUM(CASE
        WHEN mt.durum = 'Odendi' THEN mt.toplam_tutar ELSE 0 END), 0), 2) AS odenen_tutar_tl,
    ROUND(d.aylik_butce - COALESCE(SUM(CASE
        WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
        THEN mt.toplam_tutar ELSE 0 END), 0), 2)                          AS kalan_butce_tl,
    ROUND((COALESCE(SUM(CASE
        WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
        THEN mt.toplam_tutar ELSE 0 END), 0) * 100.0) / d.aylik_butce, 2) AS kullanim_yuzdesi,
    CASE
        WHEN (COALESCE(SUM(CASE
            WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
            THEN mt.toplam_tutar ELSE 0 END), 0) * 100.0) / d.aylik_butce > 100.0
            THEN 'Asim (> %100)'
        WHEN (COALESCE(SUM(CASE
            WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
            THEN mt.toplam_tutar ELSE 0 END), 0) * 100.0) / d.aylik_butce >= 80.0
            THEN 'Uyari (>= %80)'
        ELSE 'Normal'
    END                                                                   AS butce_durumu
FROM departman d
LEFT JOIN calisan c        ON c.departman_id = d.departman_id
LEFT JOIN masraf_talebi mt ON mt.calisan_id  = c.calisan_id
                          AND mt.talep_tarihi BETWEEN '2026-12-01' AND '2026-12-31'
GROUP BY d.departman_id, d.departman_kodu, d.departman_adi, d.yonetici_adi, d.aylik_butce
ORDER BY kullanim_yuzdesi DESC, d.departman_kodu ASC;
```

**Tablo 4.10.** `R-01` Rapor Sorgusunun Gerçek SQLite Çalışma Çıktısı (`veritabani/test-sonuclari.txt` — Aralık 2026)

| `departman_kodu` | `departman_adi` | `yonetici_adi` | `talep_sayisi` | `aylik_butce_tl` | `gerceklesen_harcama_tl` | `odenen_tutar_tl` | `kalan_butce_tl` | `kullanim_yuzdesi` | `butce_durumu` |
|---|---|---|---:|---:|---:|---:|---:|---:|---|
| `IK` | İnsan Kaynakları ve İdari İşler | Deniz Şahin | 2 | 35.000,00 | 28.700,00 | 14.900,00 | 6.300,00 | %82,00 | **Uyari (>= %80)** |
| `BILGI` | Bilgi Teknolojileri | Burak Kaya | 1 | 45.000,00 | 8.400,00 | 8.400,00 | 36.600,00 | %18,67 | Normal |
| `SAHA` | Saha Mühendisliği | Kerem Aydın | 2 | 120.000,00 | 12.050,00 | 12.050,00 | 107.950,00 | %10,04 | Normal |
| `SATIS` | Satış ve İş Geliştirme | Selin Yılmaz | 1 | 85.000,00 | 6.350,00 | 0,00 | 78.650,00 | %7,47 | Normal |
| `LOJ` | Lojistik Operasyonları | Hakan Demirtaş | 2 | 110.000,00 | 8.100,00 | 4.900,00 | 101.900,00 | %7,36 | Normal |
| `MUH` | Muhasebe ve Finans | Zeynep Karaca | 0 | 25.000,00 | 0,00 | 0,00 | 25.000,00 | %0,00 | Normal |
| **GENEL TOPLAM** | **6 Departman** | — | **8** | **420.000,00** | **63.600,00** | **40.250,00** | **356.400,00** | **%15,14** | **1 Uyarı / 0 Aşım** |

**Tablo 4.10** incelendiğinde `IK` departmanının İSG eğitim kampı (`AVN-2026-0009`: 14.900 TL) ve saha güvenlik ekipmanları (`MSF-2026-0010`: 13.800 TL) harcamalarıyla **%82,00** doluluk oranına ulaştığı ve istisnalarla yönetim (Yüregir, 2001, Çizelge 7.2) ilkesine uygun biçimde otomatik olarak `Uyari (>= %80)` bayrağı aldığı görülmektedir. Reddedilen (`AVN-2026-0006`), taslak (`MSF-2026-0008`) ve henüz yönetici onayındaki (`MSF-2026-0005`) talepler gerçekleşen harcamaya dahil edilmeyerek bütçe doğruluğu korunmuştur.

`veritabani/03-sorgular.sql` içindeki diğer beş sorgunun canlı çalışma bulguları (`veritabani/test-sonuclari.txt`):
* **Sorgu 2 (Onay Kuyruğu):** Aktif onay/ödeme bekleyen 4 talebi (`MSF-2026-0003`, `0004`, `0005`, `0010`) çalışan IBAN'ı, kalem sayısı ve `Kademeli Onay (>5.000 TL)` etiketiyle listelemiştir.
* **Sorgu 3 (`R-02` Kategori ve Limit Analizi):** 6 kategori içinde `KONAK` (20.200 TL) ve `SAHA` (19.600 TL) en yüksek harcama payına sahipken, yalnızca `YEMEK` kategorisinde (üst limit 1.500 TL) **2 kalemde üst limit aşımı** (`1.850 TL` ve `2.800 TL`) tespit edilmiştir.
* **Sorgu 4 (`R-03` Denetim Dökümü):** 21 onay/ödeme kaydını kronolojik sırada, yetkili rol ve banka dekont numaralarıyla (`DKT-202612-001`..`005`) raporlamıştır.
* **Sorgu 5 (`KBF-01` Ortalama Ödeme Süresi):** Ödemesi tamamlanan 5 talebin ortalama geri ödeme süresi **2,20 gün** (`Elif Aksoy`, `Emre Arslan`, `Merve Özkan`: 2,0 gün; `Buse Çelik`: 3,0 gün) olarak hesaplanmış ve `KBF-01` (≤ 3 iş günü) hedefinin sağlandığı kanıtlanmıştır.
* **Sorgu 6 (K1–K4 Otomatik İş Kuralı ve Mükerrer Fiş Denetimi):** 11 talebin tamamını Karar Tablosundaki `R1..R7` kurallarıyla eşleştirmiş, sıfır eksik zorunlu belge ve sıfır mükerrer belge doğrulaması üretmiştir.

---

## 4.2 Test Spesifikasyonu (Çizelge 8.3)

Yüregir (2001, Bölüm 8.3.d ve Çizelge 8.3), program ve veritabanı test senaryolarının **Akış Çizelgesi** ve **Karar Tablosundan** türetilerek hiçbir karar dalının sınanmadan bırakılmamasını zorunlu kılar. **Tablo 4.11**, Çizelge 8.3 yapısına uygun üst bilgiler ve `veritabani/04-testler.sql` betiğinin boş veritabanı üzerinde canlı yürütülmesinden (`veritabani/test-sonuclari.txt`) elde edilen gerçek sonuçları sunmaktadır.

* **Test Edilen Modül / Sistem:** EgeMasraf SQLite 3 Fiziksel Veritabanı, Kısıtlar ve İş Kuralı Sorguları (`01`–`04` SQL Betikleri)
* **Program / Veritabanı Zorluk Derecesi:** 3 / 4 (Çok aşamalı iş akışı, kısmi tekil indeks ve 4 koşullu karar kuralı)
* **Testi Yapan Kişi:** `MEHMET ÇAĞLAR` (`2501022006`) | **Test Tarihi:** 25.12.2026 | **Test Süresi:** 45 dk | **Ortam:** SQLite 3.50.6

**Tablo 4.11.** Test Spesifikasyonu ve Canlı Doğrulama Sonuçları (Çizelge 8.3 — `T-01..T-08`)

| Test No | İhtiyaç (`İ-xx`) | Akış Dalı / Kural | Senaryo | Girdi | Beklenen Sonuç | Gerçekleşen Sonuç (Canlı SQLite Çıktısı) |
|---|---|---|---|---|---|---|
| **T-01** | `İ-02`, `İ-03`, `İ-07` | `K1=E, K2=E, K3=E, K4=E` (Kural `R2` — Standart) | Çoklu kalemli standart masraf talebi oluşturma ve onaya gönderme | `Emre Arslan` (`SAHA`) için `YAKIT` 1.600 TL (`F-901`) + `YEMEK` 800 TL (`F-902`) = 2.400 TL | Talep ve 2 kalem oluşur; kural kontrolü 0 uyarı döndürür; durum `Yonetici_Onayinda` olur | **GEÇTİ:** `MSF-2026-0099` (2 kalem, `kalem_toplam=2400.0`), `k1=0`, `k2=0`, `k3=E`, `k4=E`; durum `Yonetici_Onayinda` oldu. |
| **T-02** | `İ-04` | **`K1=H`** (Kural `R1` / `A4` — Eksik Belge) | (a) Fiş ekli işaretli ama `belge_no` boş kalem girişi; (b) Belge zorunlu `YAKIT` kategorisinde fişsiz gönderim | (a) `belge_ekli=1, belge_no=NULL`; (b) `MSF-2026-0100`, `YAKIT` (`belge_zorunlu=1`), `belge_ekli=0` | (a) SQLite `CHECK` kaydı reddeder; (b) Sorgu `EKSIK_ZORUNLU_BELGE` döndürür, talep `Taslak` kalır | **GEÇTİ:** (a) `IntegrityError: CHECK constraint failed: ck_masraf_kalemi_belge_no`; (b) `k1_sonuc='EKSIK_ZORUNLU_BELGE'`, `guncel_durum='Taslak'`. |
| **T-03** | `İ-05` | **`K2=H`** (Kural `R4/R5` / `A2` — Üst Limit) | Kategori üst limitini aşan ancak belgeli harcama kaleminin denetlenmesi | `MSF-2026-0004` (`YEMEK`, `ust_limit=1.500 TL`, kalem tutarı `1.850 TL`, belge `KDR-2026-2915`) | `UST_LIMIT_ASIMI` bayrağı ve +350 TL aşım tutarı raporlanır (`A2` uyarısı) | **GEÇTİ:** `ust_limit_tl=1500.0`, `kalem_tutar_tl=1850.0`, `asim_tutari_tl=350.0`, `k2_sonuc='UST_LIMIT_ASIMI'`. |
| **T-04** | `İ-06` | **`K3=H`** (Kural `R6` / `A3` — Bütçe Aşımı) | Departman aylık bütçe tavanını aşan talep tutarının kontrolü | `MUH` departmanı (`aylik_butce=25.000 TL`, mevcut harcama `0 TL`) için `28.000 TL` tutarlı `AVN-2026-0104` | `kalan_butce = -3.000,00 TL` ve `BUTCE_ASIMI` / Muhasebe Ön İnceleme uyarısı üretilir | **GEÇTİ:** `aylik_butce_tl=25000.0`, `yeni_talep_tl=28000.0`, `kalan_butce_tl=-3000.0`, `k3_sonuc='BUTCE_ASIMI (Muhasebe On Inceleme - A3)'`. |
| **T-05** | `İ-07` | **`K4=H`** (Kural `R3` / `A3` — >5.000 TL Eşik) | Belgeli, limit ve bütçe dahilinde 5.000 TL üzeri saha avansının kontrolü | `AVN-2026-0002` (`7.400,00 TL`, `KONAK` 4.200 + `SAHA` 3.200, tüm belgeler tam) | `K1=E, K2=E` korunurken `YUKSEK_TUTAR_MUHASEBE_ON_INCELEME` bayrağı üretilir | **GEÇTİ:** `toplam_tutar_tl=7400.0`, `k1=E`, `k2=E`, `k4_sonuc='YUKSEK_TUTAR_MUHASEBE_ON_INCELEME'` (`R3`). |
| **T-06** | `İ-08`, `İ-09`, `İ-10` | Uçtan Uca Onay → Muhasebe → Ödeme | Bekleyen talebin yönetici onayı, muhasebe kontrolü ve EFT dekont kaydıyla kapatılması | `MSF-2026-0005`: Burak Kaya (`Onaylandi`) → Zeynep Karaca (`Onaylandi`) → Murat Koç (`Odendi`, `DKT-202612-099`) | `onay_odeme` tablosunda 3 aşamalı denetim izi oluşur; `masraf_talebi.durum='Odendi'` olur | **GEÇTİ:** 3 aşama (`Yonetici_Onayi`, `Muhasebe_Kontrol`, `Odeme`) eklendi; `final_durum='Odendi'`, `dekont_no='DKT-202612-099'`. |
| **T-07** | `İ-01`, `İ-04`, `İ-09` | Negatif Veritabanı Kısıtları & Mükerrer Fiş (5 Alt Test) | (a) Negatif tutar, (b) Dekontsuz ödeme, (c) Mükerrer fiş, (d) Geçersiz rol, (e) Uyumsuz aşama-karar | (a) `tutar=-50`; (b) `Odeme` + `dekont_no=NULL`; (c) `Opet Manisa OSB` + `OPT-2026-4410`; (d) `rol='Admin'`; (e) `Yonetici_Onayi` + `Odendi` | 5 geçersiz işlemin tamamı SQLite `CHECK` veya `UNIQUE` hatasıyla engellenir | **GEÇTİ (5/5 Reddedildi):** `CHECK (tutar > 0)`, `ck_onay_odeme_dekont_zorunlu`, `UNIQUE (satici_adi, belge_no)`, `CHECK (rol IN ...)`, `ck_onay_odeme_asama_karar` hatası alındı. |
| **T-08** | `İ-11`, `İ-12` | Raporlama (`R-01`) ve Bütçe Parametresi Güncelleme | `R-01` raporunun alınması, `SAHA` bütçesinin artırılması ve raporun yeniden doğrulanması | `SAHA` için `UPDATE departman SET aylik_butce = 130000.00` (önceki: `120.000,00 TL`) | `SAHA` kalan bütçesi tam `+10.000,00 TL` artar, kullanım yüzdesi düşer | **GEÇTİ:** Öncesi `kalan=107950.0 (%10,04)` → Sonrası `kalan=117950.0 (%9,27)`; `+10.000,00 TL` artış doğrulandı. |

**Kapsam Özeti:** Akış Çizelgesindeki tüm 4 karar düğümünün hem `Evet` hem `Hayır` dalları (`K1..K4`), Karar Tablosundaki temel kurallar (`R1..R6`), uçtan uca yaşam döngüsü (`Taslak → Yonetici_Onayinda → Muhasebe_Incelemede → Onaylandi → Odendi`) ve 6 farklı veritabanı bütünlük kısıtı (`T-02a` ve `T-07a..e`) canlı SQLite motorunda **%100 başarı (8/8 GEÇTİ)** ile doğrulanmıştır.

---

## 4.3 Uygulamaya Geçiş ve Kullanım

### 4.3.1 Uygulamaya Geçiş Stratejisi (Zorunlu — Şekil 8.2)

Yüregir (2001, Bölüm 8.6.d ve Şekil 8.2), yeni bir bilişim sisteminin işletime alınmasında üç temel geçiş stratejisi tanımlar: *Ani (Doğrudan) Geçiş*, *Aşamalı Geçiş (Bölgesel veya Modüler Pilot Destekli)* ve *Paralel Geçiş*. Ege Lojistik ve Mühendislik A.Ş.'nin 120 çalışanı ve 3 farklı coğrafi lokasyonu (İzmir Merkez, Manisa OSB ve Denizli Operasyon Merkezi) dikkate alındığında, **Ani Geçiş** saha personelinin yoğun dönemdeki masraf ve avans akışında yüksek operasyonel kesinti riski taşıdığından uygun değildir; **Paralel Geçiş** ise halihazırda ayda 42 saat manuel Excel veri girişi yükü altında çalışan 2 kişilik muhasebe ekibinin iş yükünü iki katına çıkararak darboğazı ağırlaştıracaktır. Bu nedenlerle EgeMasraf için **Aşamalı (Pilot Destekli) Geçiş Stratejisi** seçilmiştir: ilk **2 hafta** boyunca en yüksek masraf/avans işlem hacmine sahip **Saha Mühendisliği (`SAHA`)** ile tüm onay-ödeme süreçlerinin merkezi olan **Muhasebe ve Finans (`MUH`)** departmanlarında pilot uygulama yürütülecek; kategori üst limit uyarıları, mükerrer fiş engeli, IBAN/dekont kayıtları ve `R-01` bütçe raporları gerçek işlemlerle doğrulandıktan sonra **3. haftada** kalan 4 departman (`LOJ`, `SATIS`, `BILGI`, `IK`) ve Manisa/Denizli saha ofisleri planlı biçimde sisteme alınarak kâğıt `FR-MUH-04` formu tamamen kullanımdan kaldırılacaktır. Pilot aşamasının erken başarısı, diğer departmanlarda hem teknik riskleri en aza indirecek hem de psikolojik benimsenmeyi hızlandıracaktır (Yüregir, 2001, s. 148).

---

### 4.3.2 Kullanıcı Kılavuzu — Hızlı Başlangıç (Seçmeli — Çizelge 7.4)

Yüregir (2001, Çizelge 7.4) standardı temel alınarak sistemin en sık kullanılan işlevi olan **"Yeni Masraf / Avans Talebi Oluşturma ve Takip Etme"** süreci için özet kullanıcı kılavuzu hazırlanmıştır:

* **1. Sistemin Amacı ve Ön Koşullar:** EgeMasraf, çalışanların masraf ve iş avansı taleplerini dijital olarak iletmesini, belge/limit kurallarının anlık denetlenmesini ve ödemelerin ≤ 3 iş gününde izlenebilir biçimde tamamlanmasını sağlar. Kullanım için kurumsal e-posta (`@egelojistik.com.tr`) ile aktif çalışan kaydı (`aktif_mi = 1`) ve güncel 26 haneli TR IBAN tanımı yeterlidir.
* **2. Adım Adım İşlem Yönergesi (`E-01` → `E-02` → `E-03`):**
  1. **Sisteme Giriş (`E-01`):** Tarayıcıdan EgeMasraf adresine girin, kurumsal e-posta adresinizle oturum açın; sistem sizi rolünüze göre otomatik olarak `E-02 Çalışan Ana Paneli`ne yönlendirir.
  2. **Yeni Talep Başlatma (`E-02` → `E-03`):** Sağ üstteki **`+ Yeni Talep`** düğmesine tıklayın. Talep türünü (`Masraf` veya `Avans`) seçin ve iş amacını açıklayan kısa bir gerekçe (`aciklama`, en az 5 karakter) yazın.
  3. **Çoklu Harcama Kalemi ve Fiş Girişi (`E-03`):** **`+ Kalem Ekle`** düğmesiyle her harcama için kategori (`YAKIT`, `KONAK`, `YEMEK`, `ULASIM`, `SAHA`, `DIGER`), harcama tarihi, satıcı adı ve tutarı girin. Belge zorunlu kategorilerde *"Belge Ekli"* kutusunu işaretleyip fiş/fatura numarasını (`belge_no`) yazın; sistem genel toplamı (`toplam_tutar`) otomatik hesaplar.
  4. **Otomatik Kural Kontrolü (`K1..K4`):** Eksik zorunlu belge veya mükerrer fiş varsa sistem uyarı verir; kalem tutarı kategori üst limitini (`ust_limit`) aşıyorsa açıklama alanına ek gerekçe yazmanız istenir. İsterseniz **`Taslak Kaydet`** ile çalışmanızı daha sonra tamamlamak üzere saklayabilirsiniz.
  5. **Onaya Gönderim:** Bilgiler eksiksiz olduğunda **`Onaya Gönder`** düğmesine basın. Talep durumu otomatik olarak `Yonetici_Onayinda` olur ve departman yöneticinizin `E-04` kuyruğuna düşer (5.000 TL üzeri veya bütçe uyarılı talepler kademeli muhasebe ön inceleme işaretiyle iletilir).
  6. **Durum ve Dekont Takibi (`E-02`):** Ana paneldeki talep tablosundan güncel durumu (`Yonetici_Onayinda` → `Muhasebe_Incelemede` → `Onaylandi` → `Odendi`), yönetici/muhasebe notlarını ve ödeme tamamlandığında banka dekont numarasını (`DKT-...`) anlık takip edebilirsiniz.
* **3. Sık Karşılaşılan Hata Mesajları ve Çözümleri:**
  * *"`Belge zorunlu kategoride fiş ve belge numarası eksiksiz olmalıdır`":* `YAKIT/KONAK/YEMEK/ULASIM/SAHA` kalemlerinde `belge_ekli` işaretlenmeli ve en az 3 karakterlik `belge_no` girilmelidir.
  * *"`Bu satıcı ve belge numarası daha önce sisteme kaydedilmiştir`":* Mükerrer fiş engeli (`uq_masraf_kalemi_mukerrer_belge`) devreye girmiştir; fiş numarasını kontrol edin.
  * *"`Kategori üst limiti aşıldı — ek gerekçe zorunludur`":* İş gereği oluşan aşımda talep açıklamasına kısa gerekçe yazıp onaya gönderin; nihai karar yöneticinizdedir.
* **4. Kullanıcı Yardım Masası:** BT Destek ve Sistem Sorumlusu — Buse Çelik (`destek@egelojistik.com.tr`, Dahili: `1409`, Hafta içi 08:30–17:30); Bütçe ve Ödeme Soruları — Zeynep Karaca (`muhasebe@egelojistik.com.tr`, Dahili: `1204`).

---

### 4.3.3 Değişim Yönetimi ve Kullanıcı Direncine Karşı Önlemler (Seçmeli — Bölüm 8.9–8.10)

Yüregir (2001, Bölüm 8.9–8.10), yeni bir bilişim sistemine geçişte Nadler'in (1980, Şekil 8.3) `Şimdiki Durum → Geçiş Durumu → Arzu Edilen Durum` modelindeki **direnç**, **kontrol** ve **informal güç** sorunlarını vurgular; Özkalp'in (1989) sınıflandırmasına göre kullanıcı direncinin belirsizlik korkusu, alışılmış çalışma düzeninin değişmesi ve denetim artışı algısından kaynaklandığını belirtir. Ege Lojistik ve Mühendislik A.Ş.'de özellikle Manisa ve Denizli saha personelinin kâğıt/WhatsApp alışkanlığından koparken gösterebileceği direnci önlemek için Kotter ve Schlesinger'in (1979; Yüregir, 2001, Çizelge 8.5) başetme yaklaşımlarına dayalı dört somut önlem planlanmıştır (**Tablo 4.12**):

**Tablo 4.12.** Kullanıcı Direncine Karşı Değişim Yönetimi Önlemleri (Çizelge 8.5 Uyumlu)

| Direnç Kaynağı / Risk | Çizelge 8.5 Yaklaşımı | Ege Lojistik İçin Somut Uygulama Önlemi |
|---|---|---|
| Saha çalışanlarının yeni ekranları karmaşık bulması ve hata yapma kaygısı | **Eğitim ve İletişim** | Geçiş öncesinde üst yönetim duyurusu ile sistemin amacının *denetim baskısı değil, geri ödeme süresini 9 günden ≤ 3 güne indirmek* olduğu açıklanır; rollere özel 30 dakikalık uygulamalı eğitim ve tek sayfalık görsel hızlı rehber dağıtılır. |
| Acil saha harcamalarında sistemin katı limitlerle işi kilitleyeceği endişesi (Anket `K06` bulgusu) | **Katılım** | Pilot departmanlardan (`SAHA` ve `MUH`) seçilen 2 *"sistem elçisi"* (ör. Emre Arslan ve Zeynep Karaca) pilot geri bildirimlerine doğrudan dahil edilir; üst limit aşımının reddetme değil *ek gerekçeli uyarı* olarak tasarlandığı çalışanlarla paylaşılır. |
| İlk haftalarda fiş numarası/kategori seçiminde intibak zorluğu | **Kolaylaştırma ve Destek** | Geçişin ilk 30 günü boyunca BT Destek Masası aktif tutulur; Manisa ve Denizli saha ofislerine haftalık 15 dakikalık çevrimiçi soru-cevap oturumları düzenlenir. |
| "Eski kâğıt yöntem daha hızlıydı" algısı ve pasif direnç | **Değişimi Güdüleme (Hızlı Kazanç)** | Pilot 2 haftada EgeMasraf üzerinden girilen taleplerin ödemeleri önceliklendirilerek **2–3 iş gününde** hesaba yatırılır ve dekont numaralarının ekrandan anlık görülmesiyle çalışanlara somut fayda kanıtlanır. |
