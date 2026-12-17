-- Mehmet Aras Özaltay - 202607012160

USE AracSaglikDB;

-- dosyayı tekrar çalıştırırsam deneme tablosu kalmasın
DROP TABLE IF EXISTS YakitKaydi;
DROP TABLE IF EXISTS YakitAlimi;

-- 1) yakıt alımları için deneme tablosu (pk + fk)
CREATE TABLE YakitAlimi (
    alim_id INT AUTO_INCREMENT PRIMARY KEY,
    plaka VARCHAR(12) NOT NULL,
    alim_tarihi DATE NOT NULL,
    litre DECIMAL(6,2) NOT NULL,
    tutar DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (plaka) REFERENCES Arac(plaka)
);

-- 2) üç tane yakıt alımı ekledim
INSERT INTO YakitAlimi (alim_id, plaka, alim_tarihi, litre, tutar) VALUES
(1, '34 ABC 101', '2026-12-14', 180.00, 8100.00),
(2, '34 KRG 201', '2026-12-14', 60.00, 2700.00),
(3, '35 EGE 302', '2026-12-15', 150.00, 6750.00);

-- 3) 1 numaralı kayıtta litre yanlış girilmişti
UPDATE YakitAlimi SET litre = 175.00 WHERE alim_id = 1;

-- 4) 2 numaralı kayıt iki kere girilmiş, siliyorum
DELETE FROM YakitAlimi WHERE alim_id = 2;

-- 5) istasyon adı için sütun ekleme
ALTER TABLE YakitAlimi ADD istasyon_adi VARCHAR(50);

-- 6) sonra gerek kalmadı, sütunu sildim
ALTER TABLE YakitAlimi DROP COLUMN istasyon_adi;

-- 7) tablonun adını değiştirme
RENAME TABLE YakitAlimi TO YakitKaydi;

-- 8) deneme tablosunu tamamen silme
DROP TABLE YakitKaydi;
