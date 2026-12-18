-- ============================================================================
-- EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi
-- Kurum: Ege Lojistik ve Mühendislik A.Ş.
-- Dosya: veritabani/03-sorgular.sql
-- Amaç : Rapor (R-01, R-02, R-03), Onay Kuyruğu, Performans ve İş Kuralı
--        Denetim Sorguları (6 Adet — JOIN, GROUP BY, HAVING, CASE, julianday)
-- İlgili İhtiyaçlar: İ-04, İ-05, İ-06, İ-07, İ-08, İ-09, İ-10, İ-11
-- ============================================================================

PRAGMA foreign_keys = ON;

-- ============================================================================
-- SORGU 1 (R-01 ANA RAPOR): Departman Bazlı Aylık Bütçe ve Masraf Özet Raporu
-- Kapsam  : JOIN + GROUP BY + Koşullu Toplama + Bütçe Kullanım Oranı (%)
-- Ekran   : E-06 Departman Bütçe ve Masraf Raporu | İhtiyaç: İ-06, İ-11, KBF-03
-- Not     : Gerçekleşen harcama = Yönetici onayından geçmiş talepler
--           ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi').
--           Taslak, Yonetici_Onayinda ve Reddedildi kayıtları bütçeden düşülmez.
-- ============================================================================
SELECT
    d.departman_kodu                                                                AS departman_kodu,
    d.departman_adi                                                                 AS departman_adi,
    d.yonetici_adi                                                                  AS yonetici_adi,
    COUNT(DISTINCT CASE
        WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
        THEN mt.talep_id
    END)                                                                            AS talep_sayisi,
    ROUND(d.aylik_butce, 2)                                                         AS aylik_butce_tl,
    ROUND(COALESCE(SUM(CASE
        WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
        THEN mt.toplam_tutar ELSE 0
    END), 0), 2)                                                                    AS gerceklesen_harcama_tl,
    ROUND(COALESCE(SUM(CASE
        WHEN mt.durum = 'Odendi'
        THEN mt.toplam_tutar ELSE 0
    END), 0), 2)                                                                    AS odenen_tutar_tl,
    ROUND(d.aylik_butce - COALESCE(SUM(CASE
        WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
        THEN mt.toplam_tutar ELSE 0
    END), 0), 2)                                                                    AS kalan_butce_tl,
    ROUND((COALESCE(SUM(CASE
        WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
        THEN mt.toplam_tutar ELSE 0
    END), 0) * 100.0) / d.aylik_butce, 2)                                           AS kullanim_yuzdesi,
    CASE
        WHEN (COALESCE(SUM(CASE
            WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
            THEN mt.toplam_tutar ELSE 0
        END), 0) * 100.0) / d.aylik_butce > 100.0 THEN 'Asim (> %100)'
        WHEN (COALESCE(SUM(CASE
            WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
            THEN mt.toplam_tutar ELSE 0
        END), 0) * 100.0) / d.aylik_butce >= 80.0 THEN 'Uyari (>= %80)'
        ELSE 'Normal'
    END                                                                             AS butce_durumu
FROM departman d
LEFT JOIN calisan c
       ON c.departman_id = d.departman_id
LEFT JOIN masraf_talebi mt
       ON mt.calisan_id = c.calisan_id
      AND mt.talep_tarihi BETWEEN '2026-12-01' AND '2026-12-31'
GROUP BY d.departman_id, d.departman_kodu, d.departman_adi, d.yonetici_adi, d.aylik_butce
ORDER BY kullanim_yuzdesi DESC, d.departman_kodu ASC;

-- ============================================================================
-- SORGU 2: Bekleyen Yönetici ve Muhasebe Onay Kuyruğu
-- Kapsam  : 4 Tablolu JOIN (masraf_talebi, calisan, departman, masraf_kalemi)
-- Ekran   : E-04 Yönetici Onay Kuyruğu & E-05 Muhasebe Kontrol | İhtiyaç: İ-07, İ-08, İ-09
-- ============================================================================
SELECT
    mt.talep_no                                                                     AS talep_no,
    mt.talep_turu                                                                   AS talep_turu,
    mt.talep_tarihi                                                                 AS talep_tarihi,
    c.sicil_no                                                                      AS sicil_no,
    c.ad_soyad                                                                      AS calisan_adi,
    d.departman_kodu                                                                AS departman_kodu,
    d.yonetici_adi                                                                  AS yonetici_adi,
    c.iban                                                                          AS calisan_iban,
    COUNT(mk.kalem_id)                                                              AS kalem_sayisi,
    ROUND(mt.toplam_tutar, 2)                                                       AS toplam_tutar_tl,
    mt.durum                                                                        AS durum,
    CASE
        WHEN mt.toplam_tutar > 5000.0 THEN 'Kademeli Onay (>5.000 TL)'
        ELSE 'Standart Onay'
    END                                                                             AS onay_seviyesi
FROM masraf_talebi mt
INNER JOIN calisan c
        ON c.calisan_id = mt.calisan_id
INNER JOIN departman d
        ON d.departman_id = c.departman_id
INNER JOIN masraf_kalemi mk
        ON mk.talep_id = mt.talep_id
WHERE mt.durum IN ('Yonetici_Onayinda', 'Muhasebe_Incelemede', 'Onaylandi')
GROUP BY
    mt.talep_id, mt.talep_no, mt.talep_turu, mt.talep_tarihi,
    c.sicil_no, c.ad_soyad, d.departman_kodu, d.yonetici_adi,
    c.iban, mt.toplam_tutar, mt.durum
ORDER BY mt.talep_tarihi ASC, mt.talep_id ASC;

-- ============================================================================
-- SORGU 3 (R-02): Kategori Bazlı Harcama Dağılımı ve Üst Limit İhlal Kontrolü
-- Kapsam  : JOIN + GROUP BY + CASE + HAVING
-- Ekran   : E-06 (R-02 Sekmesi) | İhtiyaç: İ-05, İ-11
-- ============================================================================
SELECT
    k.kategori_kodu                                                                 AS kategori_kodu,
    k.kategori_adi                                                                  AS kategori_adi,
    ROUND(k.ust_limit, 2)                                                           AS ust_limit_tl,
    CASE WHEN k.belge_zorunlu = 1 THEN 'Zorunlu' ELSE 'Istege Bagli' END            AS belge_kurali,
    COUNT(mk.kalem_id)                                                              AS kalem_sayisi,
    ROUND(SUM(mk.tutar), 2)                                                         AS toplam_harcama_tl,
    ROUND(AVG(mk.tutar), 2)                                                         AS ort_kalem_tl,
    ROUND(MAX(mk.tutar), 2)                                                         AS maks_kalem_tl,
    SUM(CASE WHEN mk.tutar > k.ust_limit THEN 1 ELSE 0 END)                         AS limit_asan_kalem,
    CASE
        WHEN SUM(CASE WHEN mk.tutar > k.ust_limit THEN 1 ELSE 0 END) > 0
        THEN 'Ust Limit Ihlali Var'
        ELSE 'Limit Dahilinde'
    END                                                                             AS denetim_durumu
FROM masraf_kategorisi k
INNER JOIN masraf_kalemi mk
        ON mk.kategori_id = k.kategori_id
INNER JOIN masraf_talebi mt
        ON mt.talep_id = mk.talep_id
WHERE mt.durum <> 'Taslak'
GROUP BY k.kategori_id, k.kategori_kodu, k.kategori_adi, k.ust_limit, k.belge_zorunlu
HAVING COUNT(mk.kalem_id) > 0
ORDER BY toplam_harcama_tl DESC;

-- ============================================================================
-- SORGU 4 (R-03): Onay ve Ödeme Süreç Denetim Dökümü
-- Kapsam  : 5 Tablolu Çoklu JOIN (onay_odeme, masraf_talebi, 2x calisan, departman)
-- Ekran   : E-06 (R-03 Sekmesi) & E-02 | İhtiyaç: İ-08, İ-09, İ-10
-- ============================================================================
SELECT
    mt.talep_no                                                                     AS talep_no,
    d.departman_kodu                                                                AS departman_kodu,
    sahip.ad_soyad                                                                  AS talep_sahibi,
    ROUND(mt.toplam_tutar, 2)                                                       AS toplam_tutar_tl,
    oo.asama                                                                        AS asama,
    oo.karar                                                                        AS karar,
    yetkili.ad_soyad                                                                AS islem_yapan,
    yetkili.rol                                                                     AS yetkili_rol,
    oo.islem_tarihi                                                                 AS islem_tarihi,
    COALESCE(oo.dekont_no, '-')                                                     AS dekont_no
FROM onay_odeme oo
INNER JOIN masraf_talebi mt
        ON mt.talep_id = oo.talep_id
INNER JOIN calisan sahip
        ON sahip.calisan_id = mt.calisan_id
INNER JOIN departman d
        ON d.departman_id = sahip.departman_id
INNER JOIN calisan yetkili
        ON yetkili.calisan_id = oo.islem_yapan_id
ORDER BY oo.islem_tarihi ASC, oo.islem_id ASC;

-- ============================================================================
-- SORGU 5: Çalışan Bazlı Onaylanma ve Ortalama Ödeme Süresi Analizi (KBF-01)
-- Kapsam  : JOIN + GROUP BY + julianday() Tarih Farkı Hesabı
-- Hedef   : KBF-01 ortalama geri ödeme süresi <= 3 iş günü
-- ============================================================================
SELECT
    c.sicil_no                                                                      AS sicil_no,
    c.ad_soyad                                                                      AS calisan_adi,
    d.departman_kodu                                                                AS departman_kodu,
    COUNT(DISTINCT mt.talep_id)                                                     AS toplam_talep,
    COUNT(DISTINCT CASE WHEN mt.durum = 'Odendi' THEN mt.talep_id END)              AS odenen_talep,
    COUNT(DISTINCT CASE WHEN mt.durum = 'Reddedildi' THEN mt.talep_id END)          AS reddedilen_talep,
    ROUND(COALESCE(SUM(CASE
        WHEN mt.durum = 'Odendi' THEN mt.toplam_tutar ELSE 0
    END), 0), 2)                                                                    AS odenen_toplam_tl,
    ROUND(AVG(CASE
        WHEN oo.asama = 'Odeme' AND oo.karar = 'Odendi'
        THEN julianday(substr(oo.islem_tarihi, 1, 10)) - julianday(mt.talep_tarihi)
    END), 2)                                                                        AS ort_odeme_gunu,
    CASE
        WHEN AVG(CASE
            WHEN oo.asama = 'Odeme' AND oo.karar = 'Odendi'
            THEN julianday(substr(oo.islem_tarihi, 1, 10)) - julianday(mt.talep_tarihi)
        END) IS NULL THEN 'Odeme Bekliyor'
        WHEN AVG(CASE
            WHEN oo.asama = 'Odeme' AND oo.karar = 'Odendi'
            THEN julianday(substr(oo.islem_tarihi, 1, 10)) - julianday(mt.talep_tarihi)
        END) <= 3.0 THEN 'Hedefte (<= 3 gun)'
        ELSE 'Gecikme (> 3 gun)'
    END                                                                             AS kbf01_durum
FROM calisan c
INNER JOIN departman d
        ON d.departman_id = c.departman_id
INNER JOIN masraf_talebi mt
        ON mt.calisan_id = c.calisan_id
LEFT JOIN onay_odeme oo
       ON oo.talep_id = mt.talep_id
      AND oo.asama = 'Odeme'
      AND oo.karar = 'Odendi'
GROUP BY c.calisan_id, c.sicil_no, c.ad_soyad, d.departman_kodu
ORDER BY odenen_toplam_tl DESC, c.sicil_no ASC;

-- ============================================================================
-- SORGU 6: Belge Zorunlu Kategorilerde Eksik Fiş, Mükerrer Belge ve İş Kuralı
--          (K1, K2, K3, K4) Otomatik Denetim Sorgusu
-- Kapsam  : CTE + Çoklu JOIN + GROUP BY + Karar Tablosu (R1..R7) Eşlemesi
-- İhtiyaç : İ-04, İ-05, İ-06, İ-07 (Akış Çizelgesi K1..K4)
-- ============================================================================
WITH dept_harcama AS (
    SELECT
        c.departman_id,
        COALESCE(SUM(CASE
            WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
            THEN mt.toplam_tutar ELSE 0
        END), 0) AS mevcut_harcama
    FROM calisan c
    LEFT JOIN masraf_talebi mt
           ON mt.calisan_id = c.calisan_id
          AND mt.talep_tarihi BETWEEN '2026-12-01' AND '2026-12-31'
    GROUP BY c.departman_id
),
mukerrer_belge AS (
    SELECT satici_adi, belge_no, COUNT(*) AS tekrar_sayisi
    FROM masraf_kalemi
    WHERE belge_no IS NOT NULL
    GROUP BY satici_adi, belge_no
    HAVING COUNT(*) > 1
)
SELECT
    mt.talep_no                                                                     AS talep_no,
    d.departman_kodu                                                                AS departman_kodu,
    mt.durum                                                                        AS durum,
    ROUND(mt.toplam_tutar, 2)                                                       AS toplam_tutar_tl,
    -- K1: Zorunlu belge kontrolü + mükerrer belge kontrolü
    CASE
        WHEN SUM(CASE
            WHEN k.belge_zorunlu = 1 AND (mk.belge_ekli = 0 OR mk.belge_no IS NULL)
            THEN 1 ELSE 0
        END) > 0 THEN 'H (EKSIK_ZORUNLU_BELGE)'
        WHEN COUNT(mb.belge_no) > 0 THEN 'H (MUKERRER_BELGE)'
        ELSE 'E (Tam)'
    END                                                                             AS k1_belge,
    -- K2: Kategori üst limit kontrolü
    CASE
        WHEN SUM(CASE WHEN mk.tutar > k.ust_limit THEN 1 ELSE 0 END) > 0
        THEN 'H (UST_LIMIT_ASIMI)'
        ELSE 'E (Uygun)'
    END                                                                             AS k2_limit,
    -- K3: Departman aylık bütçe kontrolü
    CASE
        WHEN (dh.mevcut_harcama + CASE
            WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
            THEN 0 ELSE mt.toplam_tutar
        END) > d.aylik_butce
        THEN 'H (BUTCE_ASIMI)'
        ELSE 'E (Yeterli)'
    END                                                                             AS k3_butce,
    -- K4: 5.000 TL tutar eşiği kontrolü
    CASE
        WHEN mt.toplam_tutar > 5000.0 THEN 'H (>5.000 TL)'
        ELSE 'E (<=5.000 TL)'
    END                                                                             AS k4_esik,
    -- Karar Tablosu (R1..R7) çıktısı
    CASE
        WHEN SUM(CASE
            WHEN k.belge_zorunlu = 1 AND (mk.belge_ekli = 0 OR mk.belge_no IS NULL)
            THEN 1 ELSE 0
        END) > 0 OR COUNT(mb.belge_no) > 0
            THEN 'R1: Direkt Ret / Eksik Belge (A4)'
        WHEN (dh.mevcut_harcama + CASE
            WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
            THEN 0 ELSE mt.toplam_tutar
        END) > d.aylik_butce AND SUM(CASE WHEN mk.tutar > k.ust_limit THEN 1 ELSE 0 END) > 0
            THEN 'R7: Yonetici + Ek Gerekce + Muhasebe On Inc. (A1+A2+A3)'
        WHEN (dh.mevcut_harcama + CASE
            WHEN mt.durum IN ('Muhasebe_Incelemede', 'Onaylandi', 'Odendi')
            THEN 0 ELSE mt.toplam_tutar
        END) > d.aylik_butce
            THEN 'R6: Yonetici + Muhasebe On Inc. / Butce (A1+A3)'
        WHEN SUM(CASE WHEN mk.tutar > k.ust_limit THEN 1 ELSE 0 END) > 0 AND mt.toplam_tutar > 5000.0
            THEN 'R5: Yonetici + Ek Gerekce + Muhasebe On Inc. (A1+A2+A3)'
        WHEN SUM(CASE WHEN mk.tutar > k.ust_limit THEN 1 ELSE 0 END) > 0
            THEN 'R4: Yonetici + Ek Gerekce Uyarisi (A1+A2)'
        WHEN mt.toplam_tutar > 5000.0
            THEN 'R3: Yonetici + Muhasebe On Inc. >5.000 TL (A1+A3)'
        ELSE 'R2: Standart Yonetici Onayi (A1)'
    END                                                                             AS karar_kurali
FROM masraf_talebi mt
INNER JOIN calisan c
        ON c.calisan_id = mt.calisan_id
INNER JOIN departman d
        ON d.departman_id = c.departman_id
INNER JOIN dept_harcama dh
        ON dh.departman_id = d.departman_id
INNER JOIN masraf_kalemi mk
        ON mk.talep_id = mt.talep_id
INNER JOIN masraf_kategorisi k
        ON k.kategori_id = mk.kategori_id
LEFT JOIN mukerrer_belge mb
       ON mb.satici_adi = mk.satici_adi
      AND mb.belge_no = mk.belge_no
GROUP BY mt.talep_id, mt.talep_no, d.departman_kodu, d.aylik_butce, dh.mevcut_harcama, mt.durum, mt.toplam_tutar
ORDER BY mt.talep_id ASC;
