CREATE USER IF NOT EXISTS 'podcast_user'@'localhost' IDENTIFIED BY 'user123';
GRANT SELECT ON podcast_platformu.programlar TO 'podcast_user'@'localhost';
GRANT SELECT ON podcast_platformu.bolumler TO 'podcast_user'@'localhost';
GRANT SELECT, INSERT ON podcast_platformu.dinleme_istatistikleri TO 'podcast_user'@'localhost';

CREATE USER IF NOT EXISTS 'rapor_kullanici'@'localhost' IDENTIFIED BY 'rapor123';
GRANT SELECT ON podcast_platformu.* TO 'rapor_kullanici'@'localhost';

SHOW GRANTS FOR 'podcast_user'@'localhost';
SHOW GRANTS FOR 'rapor_kullanici'@'localhost';