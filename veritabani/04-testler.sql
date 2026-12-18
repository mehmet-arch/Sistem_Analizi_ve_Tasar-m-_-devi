-- ============================================================================
-- EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi
-- Kurum: Ege Lojistik ve Mühendislik A.Ş.
-- Dosya: veritabani/04-testler.sql
-- Amaç : Test Spesifikasyonu (Çizelge 8.3) — T-01 .. T-08 Canlı Doğrulama Betiği
--        Akış Çizelgesindeki tüm karar dalları (K1..K4), olumlu uçtan uca
--        senaryolar ve olumsuz veritabanı kısıtları (CHECK, UNIQUE, FK) sınanır.
-- Not  : Mutasyon içeren testler izole işlem (BEGIN/ROLLBACK) içinde yürütülür;
--        T-02a ve T-07a..e negatif testleri kasıtlı olarak SQLite kısıt hatası
--        üretmek üzere tasarlanmıştır (sqlite3 -bail OLMADAN çalıştırınız).
-- ============================================================================

PRAGMA foreign_keys = ON;

-- ============================================================================
-- T-01 (İ-02, İ-03, İ-07) — Standart Akış (K1=E, K2=E, K3=E, K4=E -> Kural R2)
-- Girdi   : Emre Arslan (calisan_id=6, SAHA) için YAKIT 1.600 TL (F-901) +
--           YEMEK 800 TL (F-902) = 2.400 TL talep oluşturma ve onaya gönderme.
-- Beklenen: Talep ve 2 kalem oluşur; kural kontrolü 0 uyarı verir; durum
--           'Yonetici_Onayinda' olarak güncellenir.
-- ============================================================================
BEGIN TRANSACTION;

INSERT INTO masraf_talebi (talep_id, calisan_id, talep_no, talep_turu, talep_tarihi, aciklama, toplam_tutar, durum)
VALUES (101, 6, 'MSF-2026-0099', 'Masraf', '2026-12-18', 'T-01 Standart saha kontrol seyahati yakıt ve yemek masrafı', 2400.00, 'Taslak');

INSERT INTO masraf_kalemi (talep_id, kategori_id, harcama_tarihi, satici_adi, belge_no, tutar, belge_ekli, kalem_aciklama) VALUES
(101, 1, '2026-12-18', 'Opet Bornova İstasyonu', 'F-901', 1600.00, 1, 'Saha servis aracı yakıtı'),
(101, 3, '2026-12-18', 'Bornova Lokantası',      'F-902',  800.00, 1, 'Saha ekibi öğle yemeği');

-- K1..K4 kontrolü ve durum güncellemesi
SELECT
    'T-01' AS test_no,
    mt.talep_no,
    COUNT(mk.kalem_id) AS kalem_sayisi,
    ROUND(SUM(mk.tutar), 2) AS kalem_toplam,
    ROUND(mt.toplam_tutar, 2) AS talep_toplam,
    SUM(CASE WHEN k.belge_zorunlu = 1 AND (mk.belge_ekli = 0 OR mk.belge_no IS NULL) THEN 1 ELSE 0 END) AS k1_eksik_belge,
    SUM(CASE WHEN mk.tutar > k.ust_limit THEN 1 ELSE 0 END) AS k2_limit_asimi,
    CASE WHEN (
        (SELECT COALESCE(SUM(t2.toplam_tutar), 0)
         FROM masraf_talebi t2
         INNER JOIN calisan c2 ON c2.calisan_id = t2.calisan_id
         WHERE c2.departman_id = d.departman_id
           AND t2.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')) + mt.toplam_tutar
    ) <= d.aylik_butce THEN 'E' ELSE 'H' END AS k3_butce_yeterli,
    CASE WHEN mt.toplam_tutar <= 5000.0 THEN 'E' ELSE 'H' END AS k4_esik_altinda
FROM masraf_talebi mt
INNER JOIN calisan c ON c.calisan_id = mt.calisan_id
INNER JOIN departman d ON d.departman_id = c.departman_id
INNER JOIN masraf_kalemi mk ON mk.talep_id = mt.talep_id
INNER JOIN masraf_kategorisi k ON k.kategori_id = mk.kategori_id
WHERE mt.talep_id = 101
GROUP BY mt.talep_id;

UPDATE masraf_talebi
   SET durum = 'Yonetici_Onayinda'
 WHERE talep_id = 101;

SELECT 'T-01-SONUC' AS test_no, talep_no, toplam_tutar, durum
FROM masraf_talebi
WHERE talep_id = 101;

ROLLBACK;

-- ============================================================================
-- T-02 (İ-04) — Eksik Zorunlu Belge İadesi (K1=H -> Kural R1 / A4)
-- (a) belge_ekli=1 iken belge_no=NULL ekleme -> SQLite CHECK hatası vermeli!
-- (b) YAKIT (belge_zorunlu=1) kategorisinde belge_ekli=0 ile gönderim kontrolü
--     -> EKSIK_ZORUNLU_BELGE uyarısı üretilir ve talep 'Taslak'ta kalır.
-- ============================================================================

-- T-02a (NEGATİF KISIT TESTİ — Beklenen: CHECK constraint failed: ck_masraf_kalemi_belge_no)
INSERT INTO masraf_kalemi (talep_id, kategori_id, harcama_tarihi, satici_adi, belge_no, tutar, belge_ekli, kalem_aciklama)
VALUES (8, 1, '2026-12-18', 'Shell İzmir', NULL, 950.00, 1, 'T-02a belge_no eksik hatalı giriş');

-- T-02b (İŞ KURALI K1=H TESTİ — Beklenen: EKSIK_ZORUNLU_BELGE, durum = 'Taslak')
BEGIN TRANSACTION;

INSERT INTO masraf_talebi (talep_id, calisan_id, talep_no, talep_turu, talep_tarihi, aciklama, toplam_tutar, durum)
VALUES (102, 6, 'MSF-2026-0100', 'Masraf', '2026-12-18', 'T-02b Fişsiz akaryakıt gönderim denemesi', 1200.00, 'Taslak');

INSERT INTO masraf_kalemi (talep_id, kategori_id, harcama_tarihi, satici_adi, belge_no, tutar, belge_ekli, kalem_aciklama)
VALUES (102, 1, '2026-12-18', 'BP Manisa İstasyonu', NULL, 1200.00, 0, 'Fiş kaybedildi');

SELECT
    'T-02b' AS test_no,
    mt.talep_no,
    k.kategori_kodu,
    k.belge_zorunlu,
    mk.belge_ekli,
    COALESCE(mk.belge_no, 'NULL') AS belge_no,
    CASE
        WHEN k.belge_zorunlu = 1 AND (mk.belge_ekli = 0 OR mk.belge_no IS NULL)
        THEN 'EKSIK_ZORUNLU_BELGE'
        ELSE 'OK'
    END AS k1_sonuc,
    mt.durum AS guncel_durum
FROM masraf_talebi mt
INNER JOIN masraf_kalemi mk ON mk.talep_id = mt.talep_id
INNER JOIN masraf_kategorisi k ON k.kategori_id = mk.kategori_id
WHERE mt.talep_id = 102;

ROLLBACK;

-- ============================================================================
-- T-03 (İ-05) — Kategori Üst Limit Aşımı Kontrolü (K2=H -> Kural R4 / R5)
-- Girdi   : MSF-2026-0004 (YEMEK ust_limit=1.500 TL iken 1.850 TL belgeli kalem)
-- Beklenen: UST_LIMIT_ASIMI bayrağı ve +350,00 TL aşım tutarı raporlanır.
-- ============================================================================
SELECT
    'T-03' AS test_no,
    mt.talep_no,
    k.kategori_kodu,
    ROUND(k.ust_limit, 2) AS ust_limit_tl,
    ROUND(mk.tutar, 2) AS kalem_tutar_tl,
    ROUND(mk.tutar - k.ust_limit, 2) AS asim_tutari_tl,
    CASE WHEN mk.tutar > k.ust_limit THEN 'UST_LIMIT_ASIMI' ELSE 'OK' END AS k2_sonuc,
    'A2: Ek Gerekce / Ust Limit Uyarisi Isaretle' AS beklenen_eylem
FROM masraf_talebi mt
INNER JOIN masraf_kalemi mk ON mk.talep_id = mt.talep_id
INNER JOIN masraf_kategorisi k ON k.kategori_id = mk.kategori_id
WHERE mt.talep_no = 'MSF-2026-0004'
  AND mk.tutar > k.ust_limit;

-- ============================================================================
-- T-04 (İ-06) — Departman Aylık Bütçe Aşımı Kontrolü (K3=H -> Kural R6 / A3)
-- Girdi   : Aylık bütçesi 25.000 TL olan MUH departmanında 28.000 TL talep kontrolü
-- Beklenen: kalan_butce = -3.000,00 TL ve BUTCE_ASIMI / Muhasebe Ön İnceleme uyarısı
-- ============================================================================
BEGIN TRANSACTION;

INSERT INTO masraf_talebi (talep_id, calisan_id, talep_no, talep_turu, talep_tarihi, aciklama, toplam_tutar, durum)
VALUES (104, 4, 'AVN-2026-0104', 'Avans', '2026-12-18', 'T-04 MUH departmanı yıllık bağımsız denetim saha avans testi', 28000.00, 'Taslak');

SELECT
    'T-04' AS test_no,
    d.departman_kodu,
    ROUND(d.aylik_butce, 2) AS aylik_butce_tl,
    ROUND(COALESCE((
        SELECT SUM(t2.toplam_tutar)
        FROM masraf_talebi t2
        INNER JOIN calisan c2 ON c2.calisan_id = t2.calisan_id
        WHERE c2.departman_id = d.departman_id
          AND t2.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
    ), 0), 2) AS mevcut_harcama_tl,
    ROUND(mt.toplam_tutar, 2) AS yeni_talep_tl,
    ROUND(d.aylik_butce - COALESCE((
        SELECT SUM(t2.toplam_tutar)
        FROM masraf_talebi t2
        INNER JOIN calisan c2 ON c2.calisan_id = t2.calisan_id
        WHERE c2.departman_id = d.departman_id
          AND t2.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
    ), 0) - mt.toplam_tutar, 2) AS kalan_butce_tl,
    CASE
        WHEN (COALESCE((
            SELECT SUM(t2.toplam_tutar)
            FROM masraf_talebi t2
            INNER JOIN calisan c2 ON c2.calisan_id = t2.calisan_id
            WHERE c2.departman_id = d.departman_id
              AND t2.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
        ), 0) + mt.toplam_tutar) > d.aylik_butce
        THEN 'BUTCE_ASIMI (Muhasebe On Inceleme - A3)'
        ELSE 'OK'
    END AS k3_sonuc
FROM masraf_talebi mt
INNER JOIN calisan c ON c.calisan_id = mt.calisan_id
INNER JOIN departman d ON d.departman_id = c.departman_id
WHERE mt.talep_id = 104;

ROLLBACK;

-- ============================================================================
-- T-05 (İ-07) — Yüksek Tutar (>5.000 TL) Kademeli Onay (K4=H -> Kural R3 / A3)
-- Girdi   : AVN-2026-0002 (7.400,00 TL, belgeli, kategori limit & bütçe dahilinde)
-- Beklenen: K1=E, K2=E, K3=E, K4=H -> YUKSEK_TUTAR_MUHASEBE_ON_INCELEME
-- ============================================================================
SELECT
    'T-05' AS test_no,
    mt.talep_no,
    ROUND(mt.toplam_tutar, 2) AS toplam_tutar_tl,
    CASE WHEN SUM(CASE WHEN k.belge_zorunlu = 1 AND (mk.belge_ekli = 0 OR mk.belge_no IS NULL) THEN 1 ELSE 0 END) = 0
         THEN 'E' ELSE 'H' END AS k1_belge,
    CASE WHEN SUM(CASE WHEN mk.tutar > k.ust_limit THEN 1 ELSE 0 END) = 0
         THEN 'E' ELSE 'H' END AS k2_limit,
    CASE WHEN mt.toplam_tutar > 5000.0
         THEN 'YUKSEK_TUTAR_MUHASEBE_ON_INCELEME'
         ELSE 'STANDART' END AS k4_sonuc,
    'R3: Yonetici + Muhasebe On Inceleme (A1+A3)' AS karar_kurali
FROM masraf_talebi mt
INNER JOIN masraf_kalemi mk ON mk.talep_id = mt.talep_id
INNER JOIN masraf_kategorisi k ON k.kategori_id = mk.kategori_id
WHERE mt.talep_no = 'AVN-2026-0002'
GROUP BY mt.talep_id;

-- ============================================================================
-- T-06 (İ-08, İ-09, İ-10) — Uçtan Uca Onay -> Muhasebe -> Ödeme ve Dekont Kaydı
-- Girdi   : MSF-2026-0005 (talep_id=5, mevcut durum='Yonetici_Onayinda')
--           1) Burak Kaya (11) Yonetici_Onayi -> Onaylandi
--           2) Zeynep Karaca (4) Muhasebe_Kontrol -> Onaylandi
--           3) Murat Koç (5) Odeme -> Odendi (dekont_no='DKT-202612-099')
-- Beklenen: onay_odeme tablosunda 3 aşamalı denetim izi; durum='Odendi'.
-- ============================================================================
BEGIN TRANSACTION;

INSERT INTO onay_odeme (talep_id, islem_yapan_id, asama, karar, islem_tarihi, aciklama, dekont_no)
VALUES (5, 11, 'Yonetici_Onayi', 'Onaylandi', '2026-12-18 10:00:00', 'T-06 BT müdürü onayı verildi.', NULL);
UPDATE masraf_talebi SET durum = 'Muhasebe_Incelemede' WHERE talep_id = 5;

INSERT INTO onay_odeme (talep_id, islem_yapan_id, asama, karar, islem_tarihi, aciklama, dekont_no)
VALUES (5, 4, 'Muhasebe_Kontrol', 'Onaylandi', '2026-12-18 11:30:00', 'T-06 Belge ve IBAN kontrolü tamamlandı.', NULL);
UPDATE masraf_talebi SET durum = 'Onaylandi' WHERE talep_id = 5;

INSERT INTO onay_odeme (talep_id, islem_yapan_id, asama, karar, islem_tarihi, aciklama, dekont_no)
VALUES (5, 5, 'Odeme', 'Odendi', '2026-12-18 14:15:00', 'T-06 EFT ödemesi gerçekleştirildi.', 'DKT-202612-099');
UPDATE masraf_talebi SET durum = 'Odendi' WHERE talep_id = 5;

SELECT
    'T-06' AS test_no,
    mt.talep_no,
    mt.durum AS final_durum,
    oo.asama,
    oo.karar,
    c.ad_soyad AS islem_yapan,
    COALESCE(oo.dekont_no, '-') AS dekont_no
FROM onay_odeme oo
INNER JOIN masraf_talebi mt ON mt.talep_id = oo.talep_id
INNER JOIN calisan c ON c.calisan_id = oo.islem_yapan_id
WHERE oo.talep_id = 5
ORDER BY oo.islem_id ASC;

ROLLBACK;

-- ============================================================================
-- T-07 (İ-01, İ-04, İ-09) — Negatif Veritabanı Kısıtları ve Mükerrer Fiş Engeli
-- Aşağıdaki 5 geçersiz işlemin TAMAMI SQLite kısıt hatasıyla reddedilmelidir!
-- ============================================================================

-- T-07a: Negatif tutar (tutar = -50.00) -> CHECK constraint failed: tutar > 0
INSERT INTO masraf_kalemi (talep_id, kategori_id, harcama_tarihi, satici_adi, belge_no, tutar, belge_ekli)
VALUES (8, 3, '2026-12-18', 'Test Lokantası', 'TST-NEG-001', -50.00, 1);

-- T-07b: Ödeme aşamasında dekont_no = NULL -> CHECK constraint failed: ck_onay_odeme_dekont_zorunlu
INSERT INTO onay_odeme (talep_id, islem_yapan_id, asama, karar, islem_tarihi, aciklama, dekont_no)
VALUES (3, 5, 'Odeme', 'Odendi', '2026-12-18 15:00:00', 'Dekontsuz ödeme denemesi', NULL);

-- T-07c: Mükerrer fiş (aynı satici_adi + belge_no) -> UNIQUE constraint failed: masraf_kalemi.satici_adi, masraf_kalemi.belge_no
INSERT INTO masraf_kalemi (talep_id, kategori_id, harcama_tarihi, satici_adi, belge_no, tutar, belge_ekli)
VALUES (8, 1, '2026-12-18', 'Opet Manisa OSB İstasyonu', 'OPT-2026-4410', 1500.00, 1);

-- T-07d: Geçersiz kullanıcı rolü (rol = 'Admin') -> CHECK constraint failed: rol IN (...)
INSERT INTO calisan (departman_id, sicil_no, ad_soyad, eposta, rol, unvan, iban, aktif_mi)
VALUES (4, 'EGE-9999', 'Yetkisiz Kullanıcı', 'admin@egelojistik.com.tr', 'Admin', 'Sistem Yöneticisi', 'TR120006200041800006299999', 1);

-- T-07e: Uyumsuz aşama-karar kombinasyonu (Yonetici_Onayi + Odendi) -> CHECK constraint failed: ck_onay_odeme_asama_karar
INSERT INTO onay_odeme (talep_id, islem_yapan_id, asama, karar, islem_tarihi, aciklama, dekont_no)
VALUES (5, 11, 'Yonetici_Onayi', 'Odendi', '2026-12-18 15:10:00', 'Hatalı karar türü denemesi', 'DKT-999');

-- ============================================================================
-- T-08 (İ-11, İ-12) — R-01 Rapor Doğrulama ve Departman Bütçe Güncelleme Testi
-- Girdi   : SAHA departmanı aylik_butce = 120.000 TL -> 130.000 TL güncellemesi
-- Beklenen: Güncelleme sonrası SAHA kalan_butce tam +10.000,00 TL artar
--           (107.950,00 TL -> 117.950,00 TL) ve kullanım oranı %10,04 -> %9,27 düşer.
-- ============================================================================
BEGIN TRANSACTION;

-- Öncesi
SELECT
    'T-08-ONCESI' AS test_asama,
    d.departman_kodu,
    ROUND(d.aylik_butce, 2) AS aylik_butce_tl,
    ROUND(COALESCE(SUM(CASE WHEN mt.durum IN ('Muhasebe_Incelemede','Onaylandi','Odendi') THEN mt.toplam_tutar ELSE 0 END), 0), 2) AS gerceklesen_tl,
    ROUND(d.aylik_butce - COALESCE(SUM(CASE WHEN mt.durum IN ('Muhasebe_Incelemede','Onaylandi','Odendi') THEN mt.toplam_tutar ELSE 0 END), 0), 2) AS kalan_butce_tl,
    ROUND((COALESCE(SUM(CASE WHEN mt.durum IN ('Muhasebe_Incelemede','Onaylandi','Odendi') THEN mt.toplam_tutar ELSE 0 END), 0) * 100.0) / d.aylik_butce, 2) AS kullanim_yuzdesi
FROM departman d
LEFT JOIN calisan c ON c.departman_id = d.departman_id
LEFT JOIN masraf_talebi mt ON mt.calisan_id = c.calisan_id
WHERE d.departman_kodu = 'SAHA'
GROUP BY d.departman_id;

-- Bütçe güncellemesi (İ-12)
UPDATE departman
   SET aylik_butce = 130000.00
 WHERE departman_kodu = 'SAHA';

-- Sonrası
SELECT
    'T-08-SONRASI' AS test_asama,
    d.departman_kodu,
    ROUND(d.aylik_butce, 2) AS aylik_butce_tl,
    ROUND(COALESCE(SUM(CASE WHEN mt.durum IN ('Muhasebe_Incelemede','Onaylandi','Odendi') THEN mt.toplam_tutar ELSE 0 END), 0), 2) AS gerceklesen_tl,
    ROUND(d.aylik_butce - COALESCE(SUM(CASE WHEN mt.durum IN ('Muhasebe_Incelemede','Onaylandi','Odendi') THEN mt.toplam_tutar ELSE 0 END), 0), 2) AS kalan_butce_tl,
    ROUND((COALESCE(SUM(CASE WHEN mt.durum IN ('Muhasebe_Incelemede','Onaylandi','Odendi') THEN mt.toplam_tutar ELSE 0 END), 0) * 100.0) / d.aylik_butce, 2) AS kullanim_yuzdesi
FROM departman d
LEFT JOIN calisan c ON c.departman_id = d.departman_id
LEFT JOIN masraf_talebi mt ON mt.calisan_id = c.calisan_id
WHERE d.departman_kodu = 'SAHA'
GROUP BY d.departman_id;

ROLLBACK;
