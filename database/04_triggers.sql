USE podcast_platformu;

DELIMITER $$
CREATE TRIGGER trg_bolum_sure_kontrol_bi
BEFORE INSERT ON bolumler
FOR EACH ROW
BEGIN
    IF NEW.sure_dakika <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Bolum suresi 0 dakikadan buyuk olmalidir.';
    END IF;
END$$
CREATE TRIGGER trg_dinleme_sure_kontrol_bu
BEFORE UPDATE ON dinleme_istatistikleri
FOR EACH ROW
BEGIN
    DECLARE v_bolum_sure INT;

    SELECT sure_dakika
      INTO v_bolum_sure
      FROM bolumler
     WHERE bolum_id = NEW.bolum_id;

    IF NEW.dinlenen_dakika < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Dinlenen dakika negatif olamaz.';
    END IF;

    IF v_bolum_sure IS NOT NULL AND NEW.dinlenen_dakika > v_bolum_sure THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Dinlenen dakika bolum suresinden fazla olamaz.';
    END IF;
END$$
CREATE TRIGGER trg_dinleme_arsivle_bd
BEFORE DELETE ON dinleme_istatistikleri
FOR EACH ROW
BEGIN
    INSERT INTO dinleme_arsivi (
        eski_istatistik_id,
        bolum_id,
        dinleyici_id,
        dinlenen_dakika,
        tamamlandi_mi
    )
    VALUES (
        OLD.istatistik_id,
        OLD.bolum_id,
        OLD.dinleyici_id,
        OLD.dinlenen_dakika,
        OLD.tamamlandi_mi
    );
END$$
CREATE TRIGGER trg_abonelik_eklendi_ai
AFTER INSERT ON abonelikler
FOR EACH ROW
BEGIN
    UPDATE programlar
       SET abone_sayisi = abone_sayisi + 1
     WHERE program_id = NEW.program_id;
END$$
CREATE TRIGGER trg_abonelik_guncellendi_au
AFTER UPDATE ON abonelikler
FOR EACH ROW
BEGIN
    IF OLD.program_id <> NEW.program_id THEN
        UPDATE programlar
           SET abone_sayisi = GREATEST(abone_sayisi - 1, 0)
         WHERE program_id = OLD.program_id;

        UPDATE programlar
           SET abone_sayisi = abone_sayisi + 1
         WHERE program_id = NEW.program_id;
    END IF;
END$$
CREATE TRIGGER trg_abonelik_silindi_ad
AFTER DELETE ON abonelikler
FOR EACH ROW
BEGIN
    UPDATE programlar
       SET abone_sayisi = GREATEST(abone_sayisi - 1, 0)
     WHERE program_id = OLD.program_id;
END$$

DELIMITER ;