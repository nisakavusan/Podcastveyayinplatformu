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
CREATE TRIGGER trg_bolum_eklendi_ai
AFTER INSERT ON bolumler
FOR EACH ROW
BEGIN
    INSERT INTO islem_loglari (tablo_adi, islem_turu, kayit_id, aciklama)
    VALUES ('bolumler', 'INSERT', NEW.bolum_id, CONCAT('Yeni bolum eklendi: ', NEW.bolum_basligi));
END$$
CREATE TRIGGER trg_bolum_sure_guncelle_bu
BEFORE UPDATE ON bolumler
FOR EACH ROW
BEGIN
    IF NEW.sure_dakika <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Yeni bolum suresi 0 dakikadan buyuk olmalidir.';
    END IF;
END$$
CREATE TRIGGER trg_bolum_sure_degisti_au
AFTER UPDATE ON bolumler
FOR EACH ROW
BEGIN
    IF OLD.sure_dakika <> NEW.sure_dakika THEN
        INSERT INTO islem_loglari (tablo_adi, islem_turu, kayit_id, aciklama)
        VALUES (
            'bolumler',
            'UPDATE',
            NEW.bolum_id,
            CONCAT('Sure degisti: ', OLD.sure_dakika, ' -> ', NEW.sure_dakika, ' dk')
        );
    END IF;
END$$
CREATE TRIGGER trg_bolum_silinmeden_arsivle_bd
BEFORE DELETE ON bolumler
FOR EACH ROW
BEGIN
    INSERT INTO bolum_arsiv (bolum_id, program_id, bolum_basligi, sure_dakika, yayin_tarihi)
    VALUES (OLD.bolum_id, OLD.program_id, OLD.bolum_basligi, OLD.sure_dakika, OLD.yayin_tarihi);
END$$

-- 6) AFTER DELETE: Bölüm silindikten sonra log tablosuna kayıt düşer
CREATE TRIGGER trg_bolum_silindi_ad
AFTER DELETE ON bolumler
FOR EACH ROW
BEGIN
    INSERT INTO islem_loglari (tablo_adi, islem_turu, kayit_id, aciklama)
    VALUES ('bolumler', 'DELETE', OLD.bolum_id, CONCAT('Bolum silindi: ', OLD.bolum_basligi));
END$$

DELIMITER ;