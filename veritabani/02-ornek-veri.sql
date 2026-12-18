-- ============================================================================
-- EgeMasraf — Kurumsal Masraf, Harcama ve Avans Onay Sistemi
-- Kurum: Ege Lojistik ve Mühendislik A.Ş.
-- Dosya: veritabani/02-ornek-veri.sql
-- Amaç : Gerçekçi Türkçe örnek veriler (Her tabloda en az 6 kayıt)
--        Tüm 6 talep durumu (Taslak, Yonetici_Onayinda, Muhasebe_Incelemede,
--        Onaylandi, Odendi, Reddedildi) ve her iki talep türü (Masraf, Avans)
--        temsil edilmektedir.
-- ============================================================================

PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

-- ============================================================================
-- 1. DEPARTMAN (6 Kayıt — Toplam Aylık Bütçe: 420.000,00 TL)
-- ============================================================================
INSERT INTO departman (departman_id, departman_kodu, departman_adi, aylik_butce, yonetici_adi) VALUES
(1, 'SAHA',  'Saha Mühendisliği',                120000.00, 'Kerem Aydın'),
(2, 'LOJ',   'Lojistik Operasyonları',           110000.00, 'Hakan Demirtaş'),
(3, 'SATIS', 'Satış ve İş Geliştirme',            85000.00, 'Selin Yılmaz'),
(4, 'BILGI', 'Bilgi Teknolojileri',               45000.00, 'Burak Kaya'),
(5, 'IK',    'İnsan Kaynakları ve İdari İşler',   35000.00, 'Deniz Şahin'),
(6, 'MUH',   'Muhasebe ve Finans',                25000.00, 'Zeynep Karaca');

-- ============================================================================
-- 2. CALISAN (12 Kayıt — ID 1..10 Simüle Anket K01..K10, ID 11..12 BILGI/IK Yöneticileri)
-- ============================================================================
INSERT INTO calisan (calisan_id, departman_id, sicil_no, ad_soyad, eposta, rol, unvan, iban, aktif_mi) VALUES
(1,  1, 'EGE-1001', 'Kerem Aydın',     'kerem.aydin@egelojistik.com.tr',    'Yonetici', 'Saha Mühendisliği Müdürü',              'TR120006200041800006291001', 1),
(2,  2, 'EGE-1002', 'Hakan Demirtaş',  'hakan.demirtas@egelojistik.com.tr', 'Yonetici', 'Lojistik Operasyonları Müdürü',         'TR120006200041800006291002', 1),
(3,  3, 'EGE-1003', 'Selin Yılmaz',    'selin.yilmaz@egelojistik.com.tr',   'Yonetici', 'Satış ve İş Geliştirme Müdürü',         'TR120006200041800006291003', 1),
(4,  6, 'EGE-1004', 'Zeynep Karaca',   'zeynep.karaca@egelojistik.com.tr',  'Muhasebe', 'Muhasebe ve Finans Kıdemli Uzmanı',     'TR120006200041800006291004', 1),
(5,  6, 'EGE-1005', 'Murat Koç',       'murat.koc@egelojistik.com.tr',      'Muhasebe', 'Muhasebe Uzmanı',                       'TR120006200041800006291005', 1),
(6,  1, 'EGE-1006', 'Emre Arslan',     'emre.arslan@egelojistik.com.tr',    'Calisan',  'Saha Mühendisi',                        'TR120006200041800006291006', 1),
(7,  2, 'EGE-1007', 'Merve Özkan',     'merve.ozkan@egelojistik.com.tr',    'Calisan',  'Lojistik Uzmanı',                       'TR120006200041800006291007', 1),
(8,  3, 'EGE-1008', 'Caner Kılıç',     'caner.kilic@egelojistik.com.tr',    'Calisan',  'Satış Temsilcisi',                      'TR120006200041800006291008', 1),
(9,  4, 'EGE-1009', 'Buse Çelik',      'buse.celik@egelojistik.com.tr',     'Calisan',  'Yazılım Destek Uzmanı',                 'TR120006200041800006291009', 1),
(10, 5, 'EGE-1010', 'Elif Aksoy',      'elif.aksoy@egelojistik.com.tr',     'Calisan',  'İnsan Kaynakları Uzmanı',               'TR120006200041800006291010', 1),
(11, 4, 'EGE-1011', 'Burak Kaya',      'burak.kaya@egelojistik.com.tr',     'Yonetici', 'Bilgi Teknolojileri Müdürü',            'TR120006200041800006291011', 1),
(12, 5, 'EGE-1012', 'Deniz Şahin',     'deniz.sahin@egelojistik.com.tr',    'Yonetici', 'İnsan Kaynakları ve İdari İşler Müdürü','TR120006200041800006291012', 1);

-- ============================================================================
-- 3. MASRAF_KATEGORISI (6 Kayıt)
-- ============================================================================
INSERT INTO masraf_kategorisi (kategori_id, kategori_kodu, kategori_adi, ust_limit, belge_zorunlu) VALUES
(1, 'YAKIT',  'Akaryakıt ve Araç Gideri',          4000.00, 1),
(2, 'KONAK',  'Otel ve Konaklama',                 6000.00, 1),
(3, 'YEMEK',  'Yemek ve İaşe',                     1500.00, 1),
(4, 'ULASIM', 'Şehir İçi / Şehirler Arası Ulaşım', 3500.00, 1),
(5, 'SAHA',   'Saha Sarf ve Teknik Malzeme',       5000.00, 1),
(6, 'DIGER',  'Küçük İdari ve Harcırah Gideri',     750.00, 0);

-- ============================================================================
-- 4. MASRAF_TALEBI (11 Kayıt — 8 Çekirdek + 3 Dönem Bütçe Senaryosu)
--    IK departmanı %82,00 bütçe doluluğuyla R-01 "Uyarı (>= %80)" eşiğindedir.
--    MUH departmanı 0,00 TL gerçekleşen harcamasıyla T-04 (-3.000 TL) testine hazırdır.
-- ============================================================================
INSERT INTO masraf_talebi (talep_id, calisan_id, talep_no, talep_turu, talep_tarihi, aciklama, toplam_tutar, durum) VALUES
(1,  6,  'MSF-2026-0001', 'Masraf', '2026-12-02', 'Manisa OSB bakım projesi saha ulaşım akaryakıt ve ekip öğle yemeği harcamaları',                  4650.00, 'Odendi'),
(2,  6,  'AVN-2026-0002', 'Avans',  '2026-12-05', 'Denizli saha tesis kurulumu 3 günlük konaklama ve teknik sarf malzemesi iş avansı (>5.000 TL)',    7400.00, 'Odendi'),
(3,  7,  'MSF-2026-0003', 'Masraf', '2026-12-08', 'İzmir-Manisa lojistik sevkiyat aracı akaryakıt ve otoyol geçiş giderleri',                         3200.00, 'Onaylandi'),
(4,  8,  'MSF-2026-0004', 'Masraf', '2026-12-10', 'Denizli kurumsal müşteri ziyareti konaklama ve 4 kişilik yemek (Ek gerekçe: müşteri ağırlama)',    6350.00, 'Muhasebe_Incelemede'),
(5,  9,  'MSF-2026-0005', 'Masraf', '2026-12-12', 'Manisa saha ofisi ağ cihazı kurulumu ulaşım ve küçük sarf giderleri',                              2150.00, 'Yonetici_Onayinda'),
(6,  10, 'AVN-2026-0006', 'Avans',  '2026-12-14', 'Yıl sonu motivasyon etkinliği ön yemek organizasyon avans talebi',                                 2800.00, 'Reddedildi'),
(7,  7,  'MSF-2026-0007', 'Masraf', '2026-12-15', 'Kemalpaşa depo transfer operasyonu akaryakıt ve palet/ambalaj sarf malzemesi',                     4900.00, 'Odendi'),
(8,  8,  'MSF-2026-0008', 'Masraf', '2026-12-17', 'Ankara ihale ön görüşmesi uçak bileti taslak harcama kaydı',                                       1450.00, 'Taslak'),
(9,  10, 'AVN-2026-0009', 'Avans',  '2026-12-03', 'Yıl sonu zorunlu İSG ve yeni çalışan oryantasyon eğitim kampı konaklama ve transfer avansı',      14900.00, 'Odendi'),
(10, 10, 'MSF-2026-0010', 'Masraf', '2026-12-11', 'Manisa ve Denizli saha ofisleri İSG ekipmanı, ilk yardım sarf ve saha denetim giderleri',         13800.00, 'Onaylandi'),
(11, 9,  'MSF-2026-0011', 'Masraf', '2026-12-04', 'Denizli operasyon merkezi sunucu kabini teknik donanım sarfı ve şehirler arası ulaşım gideri',     8400.00, 'Odendi');

-- ============================================================================
-- 5. MASRAF_KALEMI (23 Kayıt — Her talebin toplam_tutar değeriyle kuruşu kuruşuna eşit)
-- ============================================================================
INSERT INTO masraf_kalemi (kalem_id, talep_id, kategori_id, harcama_tarihi, satici_adi, belge_no, tutar, belge_ekli, kalem_aciklama) VALUES
-- Talep 1: MSF-2026-0001 (4.650,00 TL)
(1,  1, 1, '2026-12-01', 'Opet Manisa OSB İstasyonu',           'OPT-2026-4410', 3450.00, 1, 'Saha servis aracı motorin dolumu'),
(2,  1, 3, '2026-12-02', 'Manisa Sanayi Lokantası',             'MSL-2026-1182', 1200.00, 1, '3 kişilik saha ekibi öğle yemeği'),
-- Talep 2: AVN-2026-0002 (7.400,00 TL)
(3,  2, 2, '2026-12-05', 'Denizli Pamukkale İş Oteli',          'DPO-2026-7721', 4200.00, 1, '3 gece saha mühendisi otel ön rezervasyonu'),
(4,  2, 5, '2026-12-05', 'Ege Endüstriyel Hırdavat A.Ş.',       'EEH-2026-3094', 3200.00, 1, 'Montaj bağlantı elemanları ve ölçüm sarfı'),
-- Talep 3: MSF-2026-0003 (3.200,00 TL)
(5,  3, 1, '2026-12-07', 'Shell Bornova Otoban',                'SHL-2026-5508', 2300.00, 1, 'Sevkiyat aracı yakıt ikmali'),
(6,  3, 4, '2026-12-08', 'HGS Otoyol Geçiş Hizmetleri',         'HGS-2026-8831',  900.00, 1, 'İzmir-Manisa-Denizli otoyol geçiş fişi'),
-- Talep 4: MSF-2026-0004 (6.350,00 TL — YEMEK 1.850 > 1.500 üst limit aşımı!)
(7,  4, 2, '2026-12-09', 'İzmir Kordon Business Hotel',         'IKB-2026-6620', 4500.00, 1, '2 gece iş geliştirme konaklama faturası'),
(8,  4, 3, '2026-12-10', 'Kordon Deniz Restoran',               'KDR-2026-2915', 1850.00, 1, '4 kişilik müşteri toplantı yemeği (üst limit aşım gerekçeli)'),
-- Talep 5: MSF-2026-0005 (2.150,00 TL — DIGER belge_zorunlu=0)
(9,  5, 4, '2026-12-11', 'TCDD İzmir-Manisa Kurumsal',          'TCD-2026-4120', 1650.00, 1, 'Gidiş-dönüş kurumsal ulaşım ve transfer'),
(10, 5, 6, '2026-12-12', 'Bornova Kırtasiye ve Büro',           NULL,             500.00, 0, 'Etiket, kablo bağı ve küçük idari sarf (belge isteğe bağlı)'),
-- Talep 6: AVN-2026-0006 (2.800,00 TL — Reddedildi)
(11, 6, 3, '2026-12-14', 'Ege Catering Organizasyon',           'ECO-2026-9012', 2800.00, 1, 'Etkinlik ön ikram teklif bedeli (limit aşımı nedeniyle reddedildi)'),
-- Talep 7: MSF-2026-0007 (4.900,00 TL)
(12, 7, 1, '2026-12-14', 'Petrol Ofisi Kemalpaşa',              'POF-2026-7319', 2900.00, 1, 'Dağıtım kamyoneti motorin faturası'),
(13, 7, 5, '2026-12-15', 'İzmir Ambalaj ve Palet Ltd.',         'IAP-2026-6104', 2000.00, 1, 'Streç film, şerit ve sevkiyat sarfı'),
-- Talep 8: MSF-2026-0008 (1.450,00 TL — Taslak)
(14, 8, 4, '2026-12-16', 'THY İzmir-Ankara İç Hatlar',          'THY-2026-5042', 1450.00, 1, 'İhale toplantısı ekonomi sınıfı uçuş bileti'),
-- Talep 9: AVN-2026-0009 (14.900,00 TL — IK)
(15, 9, 2, '2026-12-03', 'Çeşme Kurumsal Eğitim Oteli',         'CKE-2026-1001', 5900.00, 1, 'İSG eğitim kampı 1. grup konaklama faturası'),
(16, 9, 2, '2026-12-03', 'Çeşme Kurumsal Eğitim Oteli',         'CKE-2026-1002', 5600.00, 1, 'İSG eğitim kampı 2. grup konaklama faturası'),
(17, 9, 4, '2026-12-03', 'Ege Turizm Personel Servis A.Ş.',     'ETP-2026-2205', 3400.00, 1, 'İzmir-Çeşme eğitim grubu midibüs transferi'),
-- Talep 10: MSF-2026-0010 (13.800,00 TL — IK)
(18, 10, 5, '2026-12-10', 'İzmir İSG Ekipman ve Güvenlik A.Ş.', 'ISG-2026-3310', 4900.00, 1, 'Manisa saha ofisi baret, yelek ve ilk yardım seti'),
(19, 10, 5, '2026-12-10', 'Manisa İş Güvenliği Levha Ltd.',     'MIG-2026-4418', 4600.00, 1, 'Denizli saha ofisi ikaz levhaları ve KKD sarfı'),
(20, 10, 4, '2026-12-11', 'Ege Kurumsal Transfer Hizmetleri',   'EKT-2026-5521', 2900.00, 1, 'İzmir-Manisa-Denizli İSG denetim araç kiralama'),
(21, 10, 3, '2026-12-11', 'Bornova Kurumsal Yemek Hizmetleri',  'BKY-2026-6632', 1400.00, 1, 'Denetim ekibi saha öğle yemeği faturası'),
-- Talep 11: MSF-2026-0011 (8.400,00 TL — BILGI)
(22, 11, 5, '2026-12-03', 'İzmir Ağ ve Sunucu Donanım Ltd.',    'IAS-2026-7741', 4900.00, 1, 'Denizli saha ofisi patch panel, SFP modül ve kablo sarfı'),
(23, 11, 4, '2026-12-04', 'Pamukkale Kurumsal Ulaşım A.Ş.',     'PKU-2026-8852', 3500.00, 1, 'BT kurulum ekibi İzmir-Denizli ulaşım ve lojistik');

-- ============================================================================
-- 6. ONAY_ODEME (21 Kayıt — Yönetici Onayı, Muhasebe Kontrolü ve Ödeme Dekontları)
-- ============================================================================
INSERT INTO onay_odeme (islem_id, talep_id, islem_yapan_id, asama, karar, islem_tarihi, aciklama, dekont_no) VALUES
-- Talep 1 (MSF-2026-0001): Yönetici -> Muhasebe -> Ödeme (2 gün ödeme süresi)
(1,  1, 1,  'Yonetici_Onayi',   'Onaylandi',  '2026-12-02 15:20:00', 'Manisa OSB bakım programı kapsamındadır, uygundur.',          NULL),
(2,  1, 4,  'Muhasebe_Kontrol', 'Onaylandi',  '2026-12-03 10:15:00', 'Fatura ve fiş numaraları doğrulandı, IBAN güncel.',           NULL),
(3,  1, 5,  'Odeme',            'Odendi',     '2026-12-04 14:30:00', 'Emre Arslan hesabına EFT ile ödendi.',                        'DKT-202612-001'),
-- Talep 2 (AVN-2026-0002): Yönetici -> Muhasebe -> Ödeme (2 gün ödeme süresi)
(4,  2, 1,  'Yonetici_Onayi',   'Onaylandi',  '2026-12-05 16:45:00', '5.000 TL üzeri saha kurulum avansı onaylandı.',               NULL),
(5,  2, 4,  'Muhasebe_Kontrol', 'Onaylandi',  '2026-12-06 11:00:00', 'Kademeli ön inceleme tamamlandı, bütçe yeterli.',             NULL),
(6,  2, 5,  'Odeme',            'Odendi',     '2026-12-07 09:40:00', 'Saha avansı EFT ile aktarıldı.',                              'DKT-202612-002'),
-- Talep 3 (MSF-2026-0003): Yönetici -> Muhasebe (Ödeme bekliyor -> Onaylandi)
(7,  3, 2,  'Yonetici_Onayi',   'Onaylandi',  '2026-12-08 17:10:00', 'Sevkiyat yakıt ve HGS giderleri uygundur.',                   NULL),
(8,  3, 4,  'Muhasebe_Kontrol', 'Onaylandi',  '2026-12-09 13:25:00', 'Belgeler tam, haftalık ödeme listesine alındı.',              NULL),
-- Talep 4 (MSF-2026-0004): Yönetici Onayı (Üst limit aşımı gerekçesiyle Muhasebe_Incelemede)
(9,  4, 3,  'Yonetici_Onayi',   'Onaylandi',  '2026-12-10 18:00:00', 'Yemek üst limit aşımı müşteri ağırlama gerekçesiyle onaylı.', NULL),
-- Talep 6 (AVN-2026-0006): Yönetici Reddi
(10, 6, 12, 'Yonetici_Onayi',   'Reddedildi', '2026-12-14 16:15:00', 'Yemek kategorisi 1.500 TL üst limitini aştığı ve onaylı bütçe kalemi olmadığı için reddedildi.', NULL),
-- Talep 7 (MSF-2026-0007): Yönetici -> Muhasebe -> Ödeme (2 gün ödeme süresi)
(11, 7, 2,  'Yonetici_Onayi',   'Onaylandi',  '2026-12-15 14:30:00', 'Kemalpaşa depo transfer gideri onaylandı.',                   NULL),
(12, 7, 4,  'Muhasebe_Kontrol', 'Onaylandi',  '2026-12-16 10:45:00', 'Belgeler eksiksiz ve mükerrer kayıt bulunmadı.',              NULL),
(13, 7, 5,  'Odeme',            'Odendi',     '2026-12-17 11:20:00', 'Merve Özkan hesabına EFT gerçekleştirildi.',                  'DKT-202612-003'),
-- Talep 9 (AVN-2026-0009): Yönetici -> Muhasebe -> Ödeme (2 gün ödeme süresi)
(14, 9, 12, 'Yonetici_Onayi',   'Onaylandi',  '2026-12-03 16:00:00', 'Yıllık İSG eğitim kampı bütçe kaleminden onaylandı.',         NULL),
(15, 9, 4,  'Muhasebe_Kontrol', 'Onaylandi',  '2026-12-04 11:30:00', '5.000 TL üzeri eğitim avansı kademeli incelemeden geçti.',    NULL),
(16, 9, 5,  'Odeme',            'Odendi',     '2026-12-05 15:10:00', 'Elif Aksoy eğitim avansı EFT tamamlandı.',                    'DKT-202612-004'),
-- Talep 10 (MSF-2026-0010): Yönetici -> Muhasebe (Onaylandi — İK %82 bütçe uyarısı!)
(17, 10, 12,'Yonetici_Onayi',   'Onaylandi',  '2026-12-11 17:30:00', 'Saha ofisleri zorunlu İSG donanımı için onaylandı.',          NULL),
(18, 10, 4, 'Muhasebe_Kontrol', 'Onaylandi',  '2026-12-12 14:00:00', 'Belgeler doğrulandı; İK bütçe doluluğu %82 eşiğinde not edildi.', NULL),
-- Talep 11 (MSF-2026-0011): Yönetici -> Muhasebe -> Ödeme (3 gün ödeme süresi)
(19, 11, 11,'Yonetici_Onayi',   'Onaylandi',  '2026-12-04 15:40:00', 'Denizli saha ağı kurulumu için onaylandı.',                   NULL),
(20, 11, 4, 'Muhasebe_Kontrol', 'Onaylandi',  '2026-12-05 10:50:00', 'Kademeli kontrol tamamlandı, faturalar geçerli.',             NULL),
(21, 11, 5, 'Odeme',            'Odendi',     '2026-12-07 13:15:00', 'Buse Çelik hesabına EFT yapıldı.',                            'DKT-202612-005');

COMMIT;
