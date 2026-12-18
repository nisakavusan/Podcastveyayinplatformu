USE podcast_platformu;
DELIMITER //
CREATE PROCEDURE sp_bolumleri_listele()
BEGIN
    SELECT b.bolum_id, p.baslik AS program_adi, b.bolum_basligi, b.sure_dakika, b.yayin_tarihi
    FROM bolumler b
    INNER JOIN programlar p ON b.program_id = p.program_id
    ORDER BY b.bolum_id;
END //
CREATE PROCEDURE sp_program_sponsor_listele()
BEGIN
    SELECT p.program_id, p.baslik AS program_adi, s.marka_adi, s.butce_tl
    FROM programlar p
    LEFT JOIN sponsorlar s ON p.program_id = s.program_id
    ORDER BY p.program_id;
END //
CREATE PROCEDURE sp_cok_dinlenen_bolumler()
BEGIN
    SELECT b.bolum_id, b.bolum_basligi, COUNT(d.istatistik_id) AS dinlenme_sayisi, SUM(d.dinlenen_dakika) AS toplam_dakika
    FROM bolumler b
    INNER JOIN dinleme_istatistikleri d ON b.bolum_id = d.bolum_id
    GROUP BY b.bolum_id, b.bolum_basligi
    HAVING COUNT(d.istatistik_id) >= 2;
END //
CREATE PROCEDURE sp_uzun_bolumler()
BEGIN
    SELECT bolum_id, bolum_basligi, sure_dakika
    FROM bolumler
    WHERE sure_dakika > (SELECT AVG(sure_dakika) FROM bolumler);
END //
CREATE PROCEDURE sp_arsiv_listele()
BEGIN
    SELECT arsiv_id, eski_istatistik_id, bolum_id, dinleyici_id, dinlenen_dakika, arsivlenme_tarihi
    FROM dinleme_arsivi
    ORDER BY arsiv_id DESC;
END //
CREATE PROCEDURE sp_bolum_ekle(
    IN p_program_id INT,
    IN p_bolum_basligi VARCHAR(150),
    IN p_sure_dakika INT,
    IN p_yayin_tarihi DATE
)
BEGIN
    INSERT INTO bolumler (program_id, bolum_basligi, sure_dakika, yayin_tarihi)
    VALUES (p_program_id, p_bolum_basligi, p_sure_dakika, p_yayin_tarihi);
END //

-- 7. Parametreli: Bolum suresini gunceller (UPDATE)
CREATE PROCEDURE sp_bolum_sure_guncelle(
    IN p_bolum_id INT,
    IN p_yeni_sure INT
)
BEGIN
    UPDATE bolumler
    SET sure_dakika = p_yeni_sure
    WHERE bolum_id = p_bolum_id;
END //

CREATE PROCEDURE sp_bolum_sil(
    IN p_bolum_id INT
)
BEGIN
    DELETE FROM bolumler
    WHERE bolum_id = p_bolum_id;
END //
CREATE PROCEDURE sp_abonelik_ekle_guvenli(
    IN p_dinleyici_id INT,
    IN p_program_id INT,
    IN p_tarih DATE
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;
    INSERT INTO abonelikler (dinleyici_id, program_id, baslangic_tarihi)
    VALUES (p_dinleyici_id, p_program_id, p_tarih);
    COMMIT;
END //
CREATE PROCEDURE sp_dinleme_kaydet(
    IN p_bolum_id INT,
    IN p_dinleyici_id INT,
    IN p_dinlenen_dakika INT,
    IN p_tamamlandi_mi TINYINT(1)
)
BEGIN
    INSERT INTO dinleme_istatistikleri (bolum_id, dinleyici_id, dinlenen_dakika, tamamlandi_mi)
    VALUES (p_bolum_id, p_dinleyici_id, p_dinlenen_dakika, p_tamamlandi_mi);
END //

DELIMITER ;