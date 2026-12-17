-- Mehmet Aras Özaltay - 202607012160

SET NAMES utf8mb4;

-- tekrar çalıştırınca hata vermesin diye önce siliyorum
DROP DATABASE IF EXISTS AracSaglikDB;

-- türkçe karakterler düzgün çıksın diye turkish_ci
CREATE DATABASE AracSaglikDB
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_turkish_ci;

USE AracSaglikDB;

-- araçların bağlı olduğu firmalar
CREATE TABLE Filo (
    filo_id     INT AUTO_INCREMENT PRIMARY KEY,
    firma_adi   VARCHAR(100) NOT NULL UNIQUE,
    sehir       VARCHAR(50)  NOT NULL,
    telefon     CHAR(11)
);

-- marka ve bakım periyodu modele bağlı, araca değil. o yüzden ayrı tablo (3NF)
CREATE TABLE AracModeli (
    model_id           INT AUTO_INCREMENT PRIMARY KEY,
    marka              VARCHAR(30) NOT NULL,
    model_adi          VARCHAR(50) NOT NULL,
    yakit_turu         VARCHAR(15) NOT NULL,
    bakim_periyodu_km  INT NOT NULL CHECK (bakim_periyodu_km > 0)
);

CREATE TABLE Arac (
    plaka        VARCHAR(12) PRIMARY KEY,
    filo_id      INT NOT NULL,
    model_id     INT NOT NULL,
    model_yili   SMALLINT NOT NULL,
    guncel_km    INT NOT NULL DEFAULT 0 CHECK (guncel_km >= 0),
    durum        VARCHAR(20) NOT NULL DEFAULT 'Aktif',  -- Aktif / Serviste / Pasif
    FOREIGN KEY (filo_id)  REFERENCES Filo(filo_id),
    FOREIGN KEY (model_id) REFERENCES AracModeli(model_id)
);

CREATE TABLE Surucu (
    surucu_id       INT AUTO_INCREMENT PRIMARY KEY,
    ad              VARCHAR(50) NOT NULL,
    soyad           VARCHAR(50) NOT NULL,
    telefon         CHAR(11) UNIQUE,
    ehliyet_sinifi  VARCHAR(3) NOT NULL,
    dogum_tarihi    DATE
);

-- araç ile sürücü arasında n-m ilişki, ara tablo
CREATE TABLE Vardiya (
    vardiya_id  INT AUTO_INCREMENT PRIMARY KEY,
    plaka       VARCHAR(12) NOT NULL,
    surucu_id   INT NOT NULL,
    baslangic   DATETIME NOT NULL,
    bitis       DATETIME NOT NULL,
    FOREIGN KEY (plaka)     REFERENCES Arac(plaka),
    FOREIGN KEY (surucu_id) REFERENCES Surucu(surucu_id),
    CHECK (bitis > baslangic)
);

-- her araçta tek cihaz olsun diye plaka unique (1-1)
CREATE TABLE ObdCihazi (
    cihaz_id        INT AUTO_INCREMENT PRIMARY KEY,
    plaka           VARCHAR(12) NOT NULL UNIQUE,
    seri_no         VARCHAR(20) NOT NULL UNIQUE,
    takilma_tarihi  DATE NOT NULL,
    FOREIGN KEY (plaka) REFERENCES Arac(plaka)
);

-- elektrikli araçta yağ yok, yag_basinci boş kalabiliyor
CREATE TABLE SensorOlcum (
    olcum_id        INT AUTO_INCREMENT PRIMARY KEY,
    cihaz_id        INT NOT NULL,
    olcum_zamani    DATETIME NOT NULL,
    motor_sicaklik  DECIMAL(5,1) NOT NULL,   -- °C
    yag_basinci     DECIMAL(4,1),            -- bar
    aku_voltaj      DECIMAL(4,2) NOT NULL,   -- Volt
    km              INT NOT NULL CHECK (km >= 0),
    FOREIGN KEY (cihaz_id) REFERENCES ObdCihazi(cihaz_id)
);

CREATE TABLE Servis (
    servis_id   INT AUTO_INCREMENT PRIMARY KEY,
    servis_adi  VARCHAR(100) NOT NULL UNIQUE,
    sehir       VARCHAR(50)  NOT NULL,
    telefon     CHAR(11)
);

CREATE TABLE BakimKaydi (
    bakim_id      INT AUTO_INCREMENT PRIMARY KEY,
    plaka         VARCHAR(12) NOT NULL,
    servis_id     INT NOT NULL,
    bakim_tarihi  DATE NOT NULL,
    islem_turu    VARCHAR(50) NOT NULL,
    bakim_km      INT NOT NULL CHECK (bakim_km >= 0),
    tutar         DECIMAL(10,2) NOT NULL CHECK (tutar >= 0),
    FOREIGN KEY (plaka)     REFERENCES Arac(plaka),
    FOREIGN KEY (servis_id) REFERENCES Servis(servis_id)
);

CREATE TABLE UyariTuru (
    tur_id         INT AUTO_INCREMENT PRIMARY KEY,
    tur_adi        VARCHAR(50)  NOT NULL UNIQUE,
    esik_aciklama  VARCHAR(100) NOT NULL,
    onem_derecesi  TINYINT NOT NULL CHECK (onem_derecesi BETWEEN 1 AND 3)  -- 3 en kritik
);

-- bakim_id boşsa uyarı daha çözülmemiş
CREATE TABLE Uyari (
    uyari_id       INT AUTO_INCREMENT PRIMARY KEY,
    plaka          VARCHAR(12) NOT NULL,
    tur_id         INT NOT NULL,
    olusma_zamani  DATETIME NOT NULL,
    cozuldu_mu     BOOL NOT NULL DEFAULT 0,
    bakim_id       INT NULL,
    FOREIGN KEY (plaka)    REFERENCES Arac(plaka),
    FOREIGN KEY (tur_id)   REFERENCES UyariTuru(tur_id),
    FOREIGN KEY (bakim_id) REFERENCES BakimKaydi(bakim_id)
);

-- 11 tablo oluştu mu kontrol
SHOW TABLES;
