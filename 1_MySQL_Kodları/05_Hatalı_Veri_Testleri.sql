-- Mehmet Aras Özaltay - 202607012160

USE AracSaglikDB;

-- bunların hepsi bilerek yanlış, hepsinin hata vermesi lazım

-- T1) olmayan bir filoya araç eklemeye çalışma (fk hatası vermeli)
INSERT INTO Arac (plaka, filo_id, model_id, model_yili, guncel_km, durum) VALUES ('34 TST 001', 9, 1, 2024, 1000, 'Aktif');

-- T2) eksi kilometre girme (check hatası vermeli)
INSERT INTO Arac (plaka, filo_id, model_id, model_yili, guncel_km, durum) VALUES ('34 TST 002', 1, 1, 2024, -500, 'Aktif');

-- T3) aynı araca ikinci obd cihazı takma (unique hatası vermeli, 1-1 ilişki)
INSERT INTO ObdCihazi (plaka, seri_no, takilma_tarihi) VALUES ('34 ABC 101', 'OBD-TEST-0001', '2026-12-16');

-- T4) sürücü adını boş bırakma (not null hatası vermeli)
INSERT INTO Surucu (ad, soyad, ehliyet_sinifi) VALUES (NULL, 'Deneme', 'B');

-- T5) araçları olan bir filoyu silmeye çalışma (fk yüzünden silinmemeli)
DELETE FROM Filo WHERE filo_id = 1;
