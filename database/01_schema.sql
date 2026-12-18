CREATE DATABASE IF NOT EXISTS podcast_platformu;
USE podcast_platformu;
CREATE TABLE programlar (
    program_id INT AUTO_INCREMENT PRIMARY KEY,
    baslik VARCHAR(120) NOT NULL UNIQUE,
    kategori VARCHAR(60) NOT NULL DEFAULT 'Genel',
    abone_sayisi INT NOT NULL DEFAULT 0,
    aktif_mi TINYINT(1) NOT NULL DEFAULT 1
);
CREATE TABLE bolumler (
    bolum_id INT AUTO_INCREMENT PRIMARY KEY,
    program_id INT NOT NULL,
    bolum_basligi VARCHAR(150) NOT NULL,
    sure_dakika INT NOT NULL,
    yayin_tarihi DATE NOT NULL,
    CONSTRAINT fk_bolum_program
        FOREIGN KEY (program_id) REFERENCES programlar(program_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
CREATE TABLE konuklar (
    konuk_id INT AUTO_INCREMENT PRIMARY KEY,
    ad_soyad VARCHAR(100) NOT NULL,
    uzmanlik VARCHAR(100) NOT NULL DEFAULT 'Konuk'
);
CREATE TABLE bolum_konuklari (
    bolum_id INT NOT NULL,
    konuk_id INT NOT NULL,
    rol_aciklama VARCHAR(100) NOT NULL DEFAULT 'Sohbet Konugu',
    PRIMARY KEY (bolum_id, konuk_id),
    CONSTRAINT fk_bk_bolum
        FOREIGN KEY (bolum_id) REFERENCES bolumler(bolum_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_bk_konuk
        FOREIGN KEY (konuk_id) REFERENCES konuklar(konuk_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
CREATE TABLE dinleyiciler (
    dinleyici_id INT AUTO_INCREMENT PRIMARY KEY,
    kullanici_adi VARCHAR(60) NOT NULL UNIQUE,
    ulke VARCHAR(60) NOT NULL DEFAULT 'Turkiye'
);
CREATE TABLE abonelikler (
    abonelik_id INT AUTO_INCREMENT PRIMARY KEY,
    dinleyici_id INT NOT NULL,
    program_id INT NOT NULL,
    baslangic_tarihi DATE NOT NULL,
    UNIQUE (dinleyici_id, program_id),
    CONSTRAINT fk_abone_dinleyici
        FOREIGN KEY (dinleyici_id) REFERENCES dinleyiciler(dinleyici_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_abone_program
        FOREIGN KEY (program_id) REFERENCES programlar(program_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
CREATE TABLE sponsorlar (
    sponsor_id INT AUTO_INCREMENT PRIMARY KEY,
    marka_adi VARCHAR(100) NOT NULL UNIQUE,
    program_id INT NULL,
    butce_tl DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_sponsor_program
        FOREIGN KEY (program_id) REFERENCES programlar(program_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);
CREATE TABLE dinleme_istatistikleri (
    istatistik_id INT AUTO_INCREMENT PRIMARY KEY,
    bolum_id INT NOT NULL,
    dinleyici_id INT NOT NULL,
    dinlenen_dakika INT NOT NULL DEFAULT 0,
    tamamlandi_mi TINYINT(1) NOT NULL DEFAULT 0,
    CONSTRAINT fk_ist_bolum
        FOREIGN KEY (bolum_id) REFERENCES bolumler(bolum_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_ist_dinleyici
        FOREIGN KEY (dinleyici_id) REFERENCES dinleyiciler(dinleyici_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
CREATE TABLE dinleme_arsivi (
    arsiv_id INT AUTO_INCREMENT PRIMARY KEY,
    eski_istatistik_id INT NOT NULL,
    bolum_id INT NOT NULL,
    dinleyici_id INT NOT NULL,
    dinlenen_dakika INT NOT NULL,
    tamamlandi_mi TINYINT(1) NOT NULL,
    arsivlenme_tarihi DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);