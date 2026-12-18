USE podcast_platformu;

INSERT INTO programlar (baslik, kategori, abone_sayisi, aktif_mi) VALUES
('Teknoloji Sohbetleri', 'Teknoloji', 0, 1),
('Sinema Masasi', 'Kultur', 0, 1),
('Bilim Guncel', 'Bilim', 0, 1),
('Girisim Hikayeleri', 'Is Dunyasi', 0, 1),
('Tarih Notlari', 'Tarih', 0, 1),
('Saglikli Yasam', 'Saglik', 0, 1),
('Muzik Odasi', 'Muzik', 0, 1),
('Oyun Dunyasi', 'Oyun', 0, 1),
('Ekonomi Gundemi', 'Ekonomi', 0, 1),
('Kitap Kulubu', 'Edebiyat', 0, 1);

INSERT INTO konuklar (ad_soyad, uzmanlik) VALUES
('Efe Deniz Kizilhan', 'Bilgisayar Muhendisi'),
('Nisa Nur Kavusan', 'Bilgisayar Muhendisi'),
('Dr. Deniz Acar', 'Astrofizikci'),
('Zeynep Arslan', 'Girisimci'),
('Prof. Kerem Yilmaz', 'Yakin Cag Tarihi'),
('Dyt. Ece Aydin', 'Beslenme Uzmani'),
('Burak Sahin', 'Ses Tasarimcisi'),
('Canan Koc', 'Oyun Gelistirici'),
('Emre Ozdemir', 'Ekonomist'),
('Irem Kurt', 'Editor');

INSERT INTO dinleyiciler (kullanici_adi, ulke) VALUES
('ayse_y', 'Turkiye'),
('mert_k', 'Turkiye'),
('deniz_b', 'Almanya'),
('zeynep_t', 'Turkiye'),
('kagan_a', 'Hollanda'),
('selin_m', 'Turkiye'),
('burak_d', 'Ingiltere'),
('ece_s', 'Turkiye'),
('emre_c', 'Kanada'),
('irem_n', 'Turkiye');

INSERT INTO sponsorlar (marka_adi, program_id, butce_tl) VALUES
('SesMarka', 1, 15000.00),
('KahveMolasi', 2, 8000.00),
('KodAkademi', 1, 20000.00),
('KitapciDostu', 10, 6000.00),
('FitKutu', 6, 9500.00),
('BulutDepo', 4, 18000.00),
('ZamanSaat', 5, 7000.00),
('KulaklikPro', 7, 12000.00),
('OyunKutusu', 8, 11000.00),
('FinansRehber', 9, 14000.00);

INSERT INTO bolumler (program_id, bolum_basligi, sure_dakika, yayin_tarihi) VALUES
(1, 'Yapay Zeka Temelleri', 45, '2026-10-01'),
(1, 'Veri Tabani Tasarimi', 50, '2026-10-08'),
(2, 'Yeni Dalga Sinema', 40, '2026-10-03'),
(3, 'Kara Delikler', 55, '2026-10-05'),
(4, 'Ilk Yatirim Turu', 38, '2026-10-07'),
(5, 'Anadolu Uygarliklari', 60, '2026-10-09'),
(6, 'Uyku ve Odaklanma', 35, '2026-10-11'),
(7, 'Film Muzikleri', 42, '2026-10-13'),
(8, 'Bagimsiz Oyunlar', 48, '2026-10-15'),
(10, 'Klasik Romanlar', 44, '2026-10-17');

INSERT INTO bolum_konuklari (bolum_id, konuk_id, rol_aciklama) VALUES
(1, 1, 'Ana Konuk'),
(2, 1, 'Teknik Konuk'),
(3, 2, 'Ana Konuk'),
(4, 3, 'Uzman Konuk'),
(5, 4, 'Ana Konuk'),
(6, 5, 'Danisman'),
(7, 6, 'Uzman Konuk'),
(8, 7, 'Ana Konuk'),
(9, 8, 'Ana Konuk'),
(10, 10, 'Editor Konuk');

INSERT INTO abonelikler (dinleyici_id, program_id, baslangic_tarihi) VALUES
(1, 1, '2026-10-01'),
(2, 1, '2026-10-02'),
(3, 1, '2026-10-03'),
(4, 2, '2026-10-04'),
(5, 3, '2026-10-05'),
(6, 4, '2026-10-06'),
(7, 5, '2026-10-07'),
(8, 6, '2026-10-08'),
(9, 8, '2026-10-09'),
(10, 10, '2026-10-10');

INSERT INTO dinleme_istatistikleri (bolum_id, dinleyici_id, dinlenen_dakika, tamamlandi_mi) VALUES
(1, 1, 45, 1),
(1, 2, 45, 1),
(1, 3, 30, 0),
(2, 1, 50, 1),
(2, 2, 25, 0),
(3, 4, 40, 1),
(4, 5, 55, 1),
(5, 6, 38, 1),
(6, 7, 40, 0),
(7, 8, 35, 1);