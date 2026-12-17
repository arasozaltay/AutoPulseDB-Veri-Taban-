-- Mehmet Aras Özaltay - 202607012160

USE AracSaglikDB;

-- 9) bütün araçlar
SELECT * FROM Arac;

-- 10) sürücüler yaşa göre, en yaşlı en üstte
SELECT ad, soyad, dogum_tarihi FROM Surucu ORDER BY dogum_tarihi ASC;

-- 11) kargo firmasının (2) aktif araçları
SELECT plaka, model_yili, durum FROM Arac WHERE filo_id = 2 AND durum = 'Aktif';

-- 12) motoru 105 dereceyi geçen ya da yağ basıncı 1.5'in altına düşen ölçümler
SELECT * FROM SensorOlcum WHERE motor_sicaklik > 105 OR yag_basinci < 1.5;

-- 13) otobüs firması dışındaki araçlar, km'si yüksek olan üstte
SELECT plaka, filo_id, guncel_km FROM Arac WHERE filo_id != 1 ORDER BY guncel_km DESC;

-- 14) bakımlara toplam ve ortalama ne kadar ödenmiş
SELECT SUM(tutar) AS toplam_tutar, AVG(tutar) AS ortalama_tutar FROM BakimKaydi;

-- 15) en düşük ve en yüksek akü voltajı
SELECT MIN(aku_voltaj) AS en_dusuk, MAX(aku_voltaj) AS en_yuksek FROM SensorOlcum;

-- 16) hangi firmada kaç araç var
SELECT filo_id, COUNT(*) AS arac_sayisi FROM Arac GROUP BY filo_id;

-- 17) bakıma 20.000 tl'den fazla para giden araçlar
SELECT plaka, SUM(tutar) AS toplam_masraf FROM BakimKaydi
GROUP BY plaka HAVING SUM(tutar) > 20000;

-- 18) çözülmemiş uyarısı 2 ve üstü olan araç (where + group by + having)
SELECT plaka, COUNT(*) AS acik_uyari FROM Uyari WHERE cozuldu_mu = 0
GROUP BY plaka HAVING COUNT(*) >= 2;

-- 19) bakım tutarlarına %20 kdv eklenmiş hali
SELECT plaka, islem_turu, tutar, tutar * 1.20 AS kdv_dahil FROM BakimKaydi;

-- 20) yağ basıncı 1.0 ile 1.5 arasında olan riskli ölçümler
SELECT * FROM SensorOlcum WHERE yag_basinci BETWEEN 1.0 AND 1.5;

-- 21) ehliyeti B veya C olan sürücüler
SELECT ad, soyad, ehliyet_sinifi FROM Surucu WHERE ehliyet_sinifi IN ('B', 'C');

-- 22) en pahalı 3 bakım
SELECT plaka, islem_turu, tutar FROM BakimKaydi ORDER BY tutar DESC LIMIT 3;

-- 23) yapılan işlem türleri (tekrarsız)
SELECT DISTINCT islem_turu FROM BakimKaydi;

-- 24) adı "Servis" ile biten servisler
SELECT servis_adi, sehir FROM Servis WHERE servis_adi LIKE '%Servis';

-- 25) içinde "değişimi" geçen bakımlar
SELECT plaka, islem_turu, bakim_tarihi FROM BakimKaydi WHERE islem_turu LIKE '%değişimi%';

-- 26) adının ikinci harfi e olan sürücüler
SELECT ad, soyad FROM Surucu WHERE ad LIKE '_e%';

-- 27) adında lojistik geçmeyen firmalar
SELECT firma_adi, sehir FROM Filo WHERE firma_adi NOT LIKE '%Lojistik%';

-- 28) istanbul plakalı araçlar ve firmaları (inner join)
SELECT Arac.plaka, Arac.durum, Filo.firma_adi FROM Arac
INNER JOIN Filo ON Arac.filo_id = Filo.filo_id
WHERE Arac.plaka LIKE '34%';

-- 29) bütün araçlar ve obd cihazları, cihazı olmayan da gelsin (left join)
SELECT Arac.plaka, ObdCihazi.seri_no, ObdCihazi.takilma_tarihi FROM Arac
LEFT JOIN ObdCihazi ON Arac.plaka = ObdCihazi.plaka;

-- 30) bütün uyarı türleri, hiç oluşmayan tür de gelsin (right join)
SELECT UyariTuru.tur_adi, Uyari.uyari_id, Uyari.plaka FROM Uyari
RIGHT JOIN UyariTuru ON Uyari.tur_id = UyariTuru.tur_id;

-- 31) uyarılar ve bakımlar hepsi birden (full outer join)
-- mysql'de full outer join yok, left ve right join'i union ile birleştirdim
SELECT Uyari.uyari_id, Uyari.plaka, BakimKaydi.bakim_id, BakimKaydi.islem_turu FROM Uyari
LEFT JOIN BakimKaydi ON Uyari.bakim_id = BakimKaydi.bakim_id
UNION
SELECT Uyari.uyari_id, Uyari.plaka, BakimKaydi.bakim_id, BakimKaydi.islem_turu FROM Uyari
RIGHT JOIN BakimKaydi ON Uyari.bakim_id = BakimKaydi.bakim_id;

-- 32) bakım zamanı gelmiş araçlar: son periyodik bakımdan beri gidilen km, modelin periyodunu geçmiş mi
SELECT a.plaka, m.marka, m.bakim_periyodu_km, a.guncel_km - MAX(b.bakim_km) AS bakimdan_beri_km
FROM Arac a
INNER JOIN AracModeli m ON a.model_id = m.model_id
INNER JOIN BakimKaydi b ON a.plaka = b.plaka
WHERE b.islem_turu = 'Periyodik bakım'
GROUP BY a.plaka, m.marka, m.bakim_periyodu_km, a.guncel_km
HAVING bakimdan_beri_km >= m.bakim_periyodu_km;
