CREATE INDEX  IF NOT EXISTS idx_dinleyiciler_ulke
 ON dinleyiciler (ulke);

CREATE INDEX IF NOT EXISTS idx_konuk_ad_soyad
ON konuklar(ad_soyad);

CREATE INDEX  IF NOT EXISTS idx_bolumler_yayin_tarihi
ON bolumler(yayin_tarihi);

CREATE VIEW IF NOT EXISTS vw_sponsor_program AS
SELECT s.marka_adi,
s.butce_tl,
p.baslik, p.kategori
FROM sponsorlar s
JOIN programlar p ON s.program_id = p.program_id;

SELECT * FROM vw_sponsor_program;

CREATE VIEW IF NOT EXISTS vw_program_ozet AS
SELECT p.program_id,
p.baslik,
p.kategori,
COUNT(b.bolum_id) AS bolum_sayisi,
SUM(b.sure_dakika) AS toplam_sure_dakika
FROM programlar p
LEFT JOIN bolumler b ON b.program_id = p.program_id
GROUP BY p.program_id, p.baslik, p.kategori;

SELECT * FROM vw_program_ozet;

