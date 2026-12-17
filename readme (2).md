&lt;div align=&quot;center&quot;&gt;
&lt;img src=&quot;./6_Logo/AutoPulse_DB_Logo.png&quot; alt=&quot;AraçSağlık Logo&quot; width=&quot;260&quot; /&gt;
&lt;h1&gt;AraçSağlık: Filo Araçları İçin Arıza Tahmini ve Bakım Takip Veritabanı&lt;/h1&gt;
&lt;p&gt;
OBD sensör verilerini, bakım geçmişini ve sürücü vardiyalarını tek bir ilişkisel MySQL veritabanında birleştiren 3NF uyumlu filo yönetim ve kestirimci bakım projesi.
&lt;/p&gt;

&lt;p&gt;
&lt;img src=&quot;https://img.shields.io/badge/MySQL-8.4-4479A1?style=flat&amp;logo=mysql&amp;logoColor=white&quot; alt=&quot;MySQL 8.4&quot; /&gt;
&lt;img src=&quot;https://img.shields.io/badge/Workbench-8.0.47%20CE-00758F?style=flat&quot; alt=&quot;MySQL Workbench 8.0.47 CE&quot; /&gt;
&lt;img src=&quot;https://img.shields.io/badge/Normalizasyon-3NF-2ea44f?style=flat&quot; alt=&quot;3NF&quot; /&gt;
&lt;img src=&quot;https://img.shields.io/badge/Karakter%20Seti-utf8mb4__turkish__ci-informational?style=flat&quot; alt=&quot;utf8mb4_turkish_ci&quot; /&gt;
&lt;/p&gt;
&lt;/div&gt;

## Proje Hakkında

**AraçSağlık**, şirketlere ve belediyelere ait otobüs, kargo ve servis filolarında arızaları büyümeden tespit etmek ve periyodik bakımları düzenli takip etmek amacıyla geliştirilmiş bir **MySQL** veritabanı projesidir. Araçlara takılan OBD cihazlarından gelen motor sıcaklığı, yağ basıncı, akü voltajı ve kilometre ölçümleri veritabanında tutulur; eşik değerleri aşan durumlar uyarı kaydına dönüşür ve giderildiğinde ilgili bakım kaydıyla ilişkilendirilir.

* **Üniversite / Program:** T.C. Doğuş Üniversitesi – Meslek Yüksekokulu, Bilgisayar Programcılığı

* **Ders:** Veri Tabanı Yönetim Sistemleri

* **Hazırlayan:** Mehmet Aras Özaltay (`202607012160`)

* **Danışman:** Öğr. Gör. Hasan BALCI

* **Teslim Tarihi:** 20.12.2026

## Çözülen Temel Sorunlar

* **Geç fark edilen arızalar:** Motor sıcaklığının yükselmesi veya yağ basıncının düşmesi gibi kritik sinyaller araç yolda kalmadan izlenir.

* **Dağınık bakım takibi:** Bakım geçmişi, işlem türleri ve maliyetler tek merkezde tutularak periyodu dolan araçlar kolayca belirlenir.

* **Araç–sürücü eşleşmesi:** Çoklu vardiya düzeninde belirli bir tarih ve saatte aracı hangi sürücünün kullandığı izlenebilir.

## Veritabanı Mimarisi

Sistem, **3. Normal Form (3NF)** kurallarına göre ayrıştırılmış **11 tablo** ve **11 yabancı anahtar** ilişkisinden oluşur. Karakter seti Türkçe sıralama ve karakter desteği için `utf8mb4` / `utf8mb4_turkish_ci` olarak tanımlanmıştır.

| Tablo | Açıklama | Örnek Kayıt | 
| ----- | ----- | ----- | 
| `Filo` | Araçların bağlı olduğu firma veya kurumlar | 4 | 
| `AracModeli` | Marka, model, yakıt türü ve periyodik bakım aralığı | 6 | 
| `Arac` | Plaka (`PK`), filo, model, model yılı, güncel km ve durum | 12 | 
| `Surucu` | Sürücü bilgileri ve ehliyet sınıfı | 10 | 
| `Vardiya` | Araç–sürücü `N–M` ilişki (ara) tablosu | 20 | 
| `ObdCihazi` | Araca takılan sensör cihazı (`1–1` ilişki, `plaka UNIQUE`) | 11 | 
| `SensorOlcum` | Motor sıcaklığı, yağ basıncı, akü voltajı ve km ölçümleri | 40 | 
| `Servis` | Bakım ve onarım yapan servis noktaları | 5 | 
| `BakimKaydi` | Yapılan bakım/onarımlar, işlem km ve tutar bilgileri | 15 | 
| `UyariTuru` | Uyarı çeşitleri, eşik açıklamaları ve önem derecesi (1–3) | 6 | 
| `Uyari` | Oluşan uyarılar ve çözülme/bakım bağlantısı | 12 | 

> Elektrikli araçlar (`Renault Master E-Tech`) için `SensorOlcum.yag_basinci` alanı `NULL` bırakılabilir. Ayrıca `JOIN` farklarını net göstermek amacıyla örnek verilerde bilerek eşleşmesiz kayıtlar yer alır (aracı olmayan 1 filo, OBD cihazı takılmamış 1 araç, vardiyası olmayan 1 sürücü, hiç bakım yapmamış 1 servis ve hiç oluşmamış 1 uyarı türü).

### ER Diyagramları

#### Kavramsal ER Diyagramı

&lt;p align=&quot;center&quot;&gt;
&lt;img src=&quot;./2_ER_Diyagramlar%C4%B1/1_Kavramsal_ER_Diyagram%C4%B1.png&quot; alt=&quot;Kavramsal ER Diyagramı&quot; width=&quot;100%&quot; /&gt;
&lt;/p&gt;

#### Mantıksal Model (Tablolar ve Anahtarlar)

&lt;p align=&quot;center&quot;&gt;
&lt;img src=&quot;./2_ER_Diyagramlar%C4%B1/2_Mant%C4%B1ksal_Model_Tablolar.png&quot; alt=&quot;Mantıksal Model Tablolar&quot; width=&quot;100%&quot; /&gt;
&lt;/p&gt;

#### MySQL Workbench EER Diyagramı

&lt;p align=&quot;center&quot;&gt;
&lt;img src=&quot;./2_ER_Diyagramlar%C4%B1/3_Workbench_EER_Diyagram%C4%B1.png&quot; alt=&quot;MySQL Workbench EER Diyagramı&quot; width=&quot;100%&quot; /&gt;
&lt;/p&gt;

## Örnek Rapor Sorgusu

**Sorgu 32 — Bakım Zamanı Gelmiş Araçlar:** Her aracın son periyodik bakım kilometresinden bu yana katettiği mesafeyi modelin bakım periyoduyla karşılaştırır.

```
SELECT a.plaka,
       m.marka,
       m.bakim_periyodu_km,
       a.guncel_km - MAX(b.bakim_km) AS bakimdan_beri_km
FROM Arac a
INNER JOIN AracModeli m ON a.model_id = m.model_id
INNER JOIN BakimKaydi b ON a.plaka = b.plaka
WHERE b.islem_turu = 'Periyodik bakım'
GROUP BY a.plaka, m.marka, m.bakim_periyodu_km, a.guncel_km
HAVING bakimdan_beri_km >= m.bakim_periyodu_km;

```

*Örnek çıktıda `34 ABC 101` (23.500 km), `35 EGE 301` (29.900 km) ve `35 EGE 303` (15.200 km) bakım periyodunu aşmış olarak listelenir.*

> MySQL `FULL OUTER JOIN` söz dizimini doğrudan desteklemediği için **Sorgu 31**'de `LEFT JOIN` ve `RIGHT JOIN` sonuçları `UNION` ile birleştirilmiştir.

## Veri Bütünlüğü ve Testler

`05_Hatalı_Veri_Testleri.sql` dosyası ile veritabanı düzeyindeki kısıtlar doğrulanmıştır. Beş testin tamamı beklenen MySQL hatalarını döndürerek hatalı veri girişini engellemiştir:

| Test | Senaryo | Kısıt | MySQL Sonucu | 
| ----- | ----- | ----- | ----- | 
| T1 | Var olmayan firmaya (`filo_id = 9`) araç ekleme | `FOREIGN KEY` | `Error 1452` (reddedildi) | 
| T2 | Araca negatif kilometre (`-500`) girme | `CHECK` | `Error 3819` (reddedildi) | 
| T3 | Aynı araca ikinci OBD cihazı ekleme | `UNIQUE` (1–1) | `Error 1062` (reddedildi) | 
| T4 | Sürücü adını `NULL` bırakma | `NOT NULL` | `Error 1048` (reddedildi) | 
| T5 | Araçları bulunan firmayı silme | `FOREIGN KEY` | `Error 1451` (silinmedi) | 

## Klasör Yapısı

```
AraçSağlık_VeriTabanı_Projesi/
├── 1_MySQL_Kodları/
│   ├── 01_Veritabanı_ve_Tabloların_Oluşturulması.sql   # DDL: AracSaglikDB ve 11 tablo
│   ├── 02_Örnek_Veriler.sql                            # 141 adet tutarlı örnek kayıt
│   ├── 03_Güncelleme_İşlemleri.sql                     # Sorgu 1–8 (deneme tablosu üzerinde)
│   ├── 04_Sorgular.sql                                 # Sorgu 9–32 (analiz ve rapor sorguları)
│   └── 05_Hatalı_Veri_Testleri.sql                     # T1–T5 bütünlük testleri
├── 2_ER_Diyagramları/
│   ├── 1_Kavramsal_ER_Diyagramı.png
│   ├── 2_Mantıksal_Model_Tablolar.png
│   ├── 3_Workbench_EER_Diyagramı.png
│   └── 4_Workbench_ER_Modeli.mwb
├── 3_Proje_Raporu/
│   ├── AraçSağlık_Proje_Raporu.docx
│   └── AraçSağlık_Proje_Raporu.pdf
├── 4_Sunum/
│   ├── AraçSağlık_Sunum.pptx
│   └── AraçSağlık_Sunum.pdf
├── 5_Ekran_Görüntüleri/
│   ├── 1_Tablolar/                                     # Tablo ve kayıt sayısı çıktıları
│   ├── 2_Sorgular/                                     # Sorgu_01 – Sorgu_32 ekran görüntüleri
│   └── 3_Hatalı_Veri_Testleri/                         # Test_1 – Test_5 hata çıktıları
└── 6_Logo/
    └── AutoPulse_DB_Logo.png

```

## Kurulum ve Çalıştırma

### Gereksinimler

* **MySQL Server 8.4**

* **MySQL Workbench 8.0.47 CE** (veya uyumlu 8.0 CE sürümü)

### Adımlar

1. **MySQL Workbench**'i açın ve yerel sunucunuza (`Local instance`) bağlanın.

2. `File -> Open SQL Script` menüsünden `1_MySQL_Kodları/01_Veritabanı_ve_Tabloların_Oluşturulması.sql` dosyasını açıp çalıştırın (`AracSaglikDB` ve 11 tablo oluşturulur).

3. `1_MySQL_Kodları/02_Örnek_Veriler.sql` dosyasını açıp çalıştırın (en altta 11 tablonun kayıt sayıları listelenir).

4. `1_MySQL_Kodları/03_Güncelleme_İşlemleri.sql` ve `1_MySQL_Kodları/04_Sorgular.sql` dosyalarındaki sorguları tek tek (`Ctrl + Enter`) çalıştırarak sonuçları inceleyin.

5. `1_MySQL_Kodları/05_Hatalı_Veri_Testleri.sql` dosyasındaki komutları tek tek çalıştırıp `FOREIGN KEY`, `CHECK`, `UNIQUE` ve `NOT NULL` kısıtlarının çalıştığını doğrulayın.

6. ER modelini incelemek için `2_ER_Diyagramları/4_Workbench_ER_Modeli.mwb` dosyasını Workbench ile açabilirsiniz.

> `01` ve `03` numaralı betikler `DROP ... IF EXISTS` ile başladığından tekrar çalıştırıldıklarında hata vermez; güncelleme/silme alıştırmaları ana tabloları korumak için geçici `YakitAlimi` / `YakitKaydi` tablosunda yapılır.

## Gelecek Geliştirmeler (V2.0)

* **Yönetim arayüzü:** C# Windows Forms ile masaüstü filo takip paneli

* **Gerçek sensör entegrasyonu:** ELM327 OBD-II okuyucu ile canlı verilerin `SensorOlcum` tablosuna aktarımı

* **Otomatik uyarı mekanizması:** `TRIGGER` kullanarak eşik değer aşımında otomatik `Uyari` kaydı oluşturulması

* **Raporlama ve performans:** Sık kullanılan sorguların `VIEW` ve saklı yordam (`Stored Procedure`) olarak tanımlanması

* **Yetkilendirme ve bulut:** `GRANT` ile rol bazlı kullanıcı yönetimi, bulut barındırma ve kritik uyarılarda bildirim gönderimi