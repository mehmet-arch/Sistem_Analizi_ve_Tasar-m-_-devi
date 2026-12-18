-- ============================================================================
-- EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi
-- Kurum: Ege Lojistik ve Mühendislik A.Ş.
-- Dosya: veritabani/01-tablolar.sql
-- Amaç : 3NF Fiziksel SQLite Veritabanı Şeması (6 Tablo, 44 Alan, İndeksler)
-- Kaynak: Oya H. Yüregir, Bilişimde Sistem Analizi ve Tasarımı (Bölüm 6 & 8)
-- İlgili İhtiyaçlar: İ-01 .. İ-12
-- ============================================================================

PRAGMA foreign_keys = ON;

-- Temiz yeniden kurulum için bağımlılık sırasına göre mevcut tabloları kaldır
DROP TABLE IF EXISTS onay_odeme;
DROP TABLE IF EXISTS masraf_kalemi;
DROP TABLE IF EXISTS masraf_talebi;
DROP TABLE IF EXISTS masraf_kategorisi;
DROP TABLE IF EXISTS calisan;
DROP TABLE IF EXISTS departman;

-- ============================================================================
-- 1. DEPARTMAN (5 Alan) — D1 Departmanlar
-- İlgili İhtiyaçlar: İ-06 (Departman aylık bütçe kontrolü), İ-11, İ-12
-- ============================================================================
CREATE TABLE departman (
    departman_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    departman_kodu  TEXT    NOT NULL UNIQUE
                            CHECK (length(departman_kodu) BETWEEN 2 AND 10),
    departman_adi   TEXT    NOT NULL
                            CHECK (length(departman_adi) BETWEEN 2 AND 80),
    aylik_butce     REAL    NOT NULL
                            CHECK (aylik_butce > 0),
    yonetici_adi    TEXT    NOT NULL
                            CHECK (length(yonetici_adi) BETWEEN 3 AND 80)
);

-- ============================================================================
-- 2. CALISAN (9 Alan) — D2 Çalışanlar
-- İlgili İhtiyaçlar: İ-01 (Rol bazlı giriş/yetki), İ-09 (IBAN kontrolü), İ-12
-- ============================================================================
CREATE TABLE calisan (
    calisan_id      INTEGER PRIMARY KEY AUTOINCREMENT,
    departman_id    INTEGER NOT NULL
                            REFERENCES departman(departman_id)
                            ON UPDATE CASCADE
                            ON DELETE RESTRICT,
    sicil_no        TEXT    NOT NULL UNIQUE
                            CHECK (length(sicil_no) BETWEEN 4 AND 20),
    ad_soyad        TEXT    NOT NULL
                            CHECK (length(ad_soyad) BETWEEN 3 AND 80),
    eposta          TEXT    NOT NULL UNIQUE
                            CHECK (eposta LIKE '%@%' AND length(eposta) BETWEEN 6 AND 120),
    rol             TEXT    NOT NULL DEFAULT 'Calisan'
                            CHECK (rol IN ('Calisan', 'Yonetici', 'Muhasebe')),
    unvan           TEXT    NOT NULL
                            CHECK (length(unvan) BETWEEN 2 AND 80),
    iban            TEXT    NOT NULL
                            CHECK (length(iban) = 26 AND iban LIKE 'TR%'),
    aktif_mi        INTEGER NOT NULL DEFAULT 1
                            CHECK (aktif_mi IN (0, 1))
);

-- ============================================================================
-- 3. MASRAF_KATEGORISI (5 Alan) — D3 Masraf Kategorileri
-- İlgili İhtiyaçlar: İ-04 (Belge zorunluluğu), İ-05 (Kategori üst limiti), İ-12
-- ============================================================================
CREATE TABLE masraf_kategorisi (
    kategori_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    kategori_kodu   TEXT    NOT NULL UNIQUE
                            CHECK (length(kategori_kodu) BETWEEN 2 AND 15),
    kategori_adi    TEXT    NOT NULL
                            CHECK (length(kategori_adi) BETWEEN 2 AND 60),
    ust_limit       REAL    NOT NULL
                            CHECK (ust_limit > 0),
    belge_zorunlu   INTEGER NOT NULL DEFAULT 1
                            CHECK (belge_zorunlu IN (0, 1))
);

-- ============================================================================
-- 4. MASRAF_TALEBI (8 Alan) — D4 Masraf Talepleri
-- İlgili İhtiyaçlar: İ-02, İ-03, İ-06, İ-07, İ-08, İ-09, İ-10, İ-11
-- ============================================================================
CREATE TABLE masraf_talebi (
    talep_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    calisan_id      INTEGER NOT NULL
                            REFERENCES calisan(calisan_id)
                            ON UPDATE CASCADE
                            ON DELETE RESTRICT,
    talep_no        TEXT    NOT NULL UNIQUE
                            CHECK (length(talep_no) BETWEEN 6 AND 25),
    talep_turu      TEXT    NOT NULL DEFAULT 'Masraf'
                            CHECK (talep_turu IN ('Masraf', 'Avans')),
    talep_tarihi    DATE    NOT NULL DEFAULT (date('now'))
                            CHECK (length(talep_tarihi) = 10),
    aciklama        TEXT    NOT NULL
                            CHECK (length(aciklama) BETWEEN 5 AND 500),
    toplam_tutar    REAL    NOT NULL DEFAULT 0.0
                            CHECK (toplam_tutar >= 0),
    durum           TEXT    NOT NULL DEFAULT 'Taslak'
                            CHECK (durum IN (
                                'Taslak',
                                'Yonetici_Onayinda',
                                'Muhasebe_Incelemede',
                                'Onaylandi',
                                'Odendi',
                                'Reddedildi'
                            ))
);

-- ============================================================================
-- 5. MASRAF_KALEMI (9 Alan) — D5 Masraf Kalemleri
-- masraf_talebi <-> masraf_kategorisi M:N ilişkisini iki 1:N ilişkiye çözen ara tablo
-- İlgili İhtiyaçlar: İ-03 (Çoklu kalem), İ-04 (Belge ve mükerrer fiş engeli), İ-05
-- ============================================================================
CREATE TABLE masraf_kalemi (
    kalem_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    talep_id        INTEGER NOT NULL
                            REFERENCES masraf_talebi(talep_id)
                            ON UPDATE CASCADE
                            ON DELETE CASCADE,
    kategori_id     INTEGER NOT NULL
                            REFERENCES masraf_kategorisi(kategori_id)
                            ON UPDATE CASCADE
                            ON DELETE RESTRICT,
    harcama_tarihi  DATE    NOT NULL
                            CHECK (length(harcama_tarihi) = 10),
    satici_adi      TEXT    NOT NULL
                            CHECK (length(satici_adi) BETWEEN 2 AND 100),
    belge_no        TEXT    DEFAULT NULL,
    tutar           REAL    NOT NULL
                            CHECK (tutar > 0),
    belge_ekli      INTEGER NOT NULL DEFAULT 0
                            CHECK (belge_ekli IN (0, 1)),
    kalem_aciklama  TEXT    DEFAULT NULL
                            CHECK (kalem_aciklama IS NULL OR length(kalem_aciklama) <= 250),
    -- İş kuralı (İ-04): Fiş eklendi işaretli ise belge_no boş olamaz ve en az 3 karakter olmalıdır
    CONSTRAINT ck_masraf_kalemi_belge_no
        CHECK (belge_ekli = 0 OR (belge_no IS NOT NULL AND length(trim(belge_no)) >= 3))
);

-- ============================================================================
-- 6. ONAY_ODEME (8 Alan) — D6 Onay ve Ödeme Kayıtları
-- İlgili İhtiyaçlar: İ-08 (Yönetici onayı/redi), İ-09 (Muhasebe/Ödeme dekontu), İ-10 (Denetim izi)
-- ============================================================================
CREATE TABLE onay_odeme (
    islem_id        INTEGER  PRIMARY KEY AUTOINCREMENT,
    talep_id        INTEGER  NOT NULL
                             REFERENCES masraf_talebi(talep_id)
                             ON UPDATE CASCADE
                             ON DELETE CASCADE,
    islem_yapan_id  INTEGER  NOT NULL
                             REFERENCES calisan(calisan_id)
                             ON UPDATE CASCADE
                             ON DELETE RESTRICT,
    asama           TEXT     NOT NULL
                             CHECK (asama IN ('Yonetici_Onayi', 'Muhasebe_Kontrol', 'Odeme')),
    karar           TEXT     NOT NULL
                             CHECK (karar IN ('Onaylandi', 'Reddedildi', 'Odendi')),
    islem_tarihi    DATETIME NOT NULL DEFAULT (datetime('now'))
                             CHECK (length(islem_tarihi) = 19),
    aciklama        TEXT     DEFAULT NULL
                             CHECK (aciklama IS NULL OR length(aciklama) <= 400),
    dekont_no       TEXT     DEFAULT NULL,
    -- İş kuralı (İ-08, İ-09): Aşama ile karar türü uyumlu olmalıdır
    CONSTRAINT ck_onay_odeme_asama_karar
        CHECK (
            (asama = 'Odeme' AND karar = 'Odendi')
            OR (asama IN ('Yonetici_Onayi', 'Muhasebe_Kontrol') AND karar IN ('Onaylandi', 'Reddedildi'))
        ),
    -- İş kuralı (İ-09): Ödeme aşamasında banka dekont numarası zorunludur
    CONSTRAINT ck_onay_odeme_dekont_zorunlu
        CHECK (
            (asama = 'Odeme' AND karar = 'Odendi' AND dekont_no IS NOT NULL AND length(trim(dekont_no)) >= 4)
            OR (asama <> 'Odeme')
        )
);

-- ============================================================================
-- İNDEKSLER (Mükerrer Fiş Önleme Kısmi Tekil İndeksi + Performans İndeksleri)
-- ============================================================================

-- İ-04: Aynı satıcı adı ve belge numarasıyla mükerrer fiş girişini veritabanı düzeyinde engeller
CREATE UNIQUE INDEX uq_masraf_kalemi_mukerrer_belge
    ON masraf_kalemi(satici_adi, belge_no)
    WHERE belge_no IS NOT NULL;

-- Yabancı anahtarlar ve sık sorgulanan rapor/kuyruk alanları için performans indeksleri
CREATE INDEX idx_calisan_departman
    ON calisan(departman_id);

CREATE INDEX idx_calisan_rol_aktif
    ON calisan(rol, aktif_mi);

CREATE INDEX idx_masraf_talebi_calisan_durum
    ON masraf_talebi(calisan_id, durum);

CREATE INDEX idx_masraf_talebi_tarih_durum
    ON masraf_talebi(talep_tarihi, durum);

CREATE INDEX idx_masraf_kalemi_talep
    ON masraf_kalemi(talep_id);

CREATE INDEX idx_masraf_kalemi_kategori
    ON masraf_kalemi(kategori_id);

CREATE INDEX idx_onay_odeme_talep_asama
    ON onay_odeme(talep_id, asama);

CREATE INDEX idx_onay_odeme_islem_yapan
    ON onay_odeme(islem_yapan_id);
