# Podcast ve Yayın Platformu Veritabanı

## 1. Ekip Üyeleri ve Seçilen Senaryo

| Ad Soyad | Öğrenci No |
|---|---|
| Nisa Nur Kavuşan | 20252425229 |
| Efe Deniz Kızılhan | 20252425233 |

**Seçilen senaryo:** Podcast ve Yayın Platformu

## 2. Senaryonun Kısa Tanımı

Bu proje, bir podcast platformunun verilerini yöneten bir MySQL/MariaDB veritabanıdır. Platformda farklı kategorilerde **programlar** ve bu programlara ait **bölümler** yayınlanır. Bölümlere **konuklar** katılır, **dinleyiciler** programlara abone olur ve bölümleri dinler. Programları **sponsorlar** destekler.

Sistem dinleme istatistiklerini tutar, silinen dinleme kayıtlarını arşivler ve abone sayılarını trigger'lar yardımıyla otomatik olarak günceller. Veritabanına Python (Tkinter) ile yazılmış bir masaüstü arayüzünden stored procedure'ler aracılığıyla erişilir.

**Tablolar:** `programlar`, `bolumler`, `konuklar`, `bolum_konuklari`, `dinleyiciler`, `abonelikler`, `sponsorlar`, `dinleme_istatistikleri`, `dinleme_arsivi`

## 3. ER Diyagramı

Diyagram Chen gösterimiyle çizilmiştir: dikdörtgenler varlıkları, elipsler nitelikleri (altı çizili olanlar birincil anahtarı), eşkenar dörtgenler ilişkileri gösterir.

![ER Diyagramı](docs/er-diyagrami.png)

Düzenlenebilir hali: [`docs/er-diyagrami.drawio`](docs/er-diyagrami.drawio)

| İlişki | Varlıklar | Kardinalite | Veritabanındaki karşılığı |
|---|---|---|---|
| YAYINLAR | PROGRAM – BOLUM | 1 : N | `bolumler.program_id` |
| DESTEKLER | SPONSOR – PROGRAM | N : 1 | `sponsorlar.program_id` |
| KATILIR | KONUK – BOLUM | M : N | `bolum_konuklari` tablosu |
| ABONE_OLUR | DINLEYICI – PROGRAM | M : N | `abonelikler` tablosu |
| DINLER | DINLEYICI – BOLUM | M : N | `dinleme_istatistikleri` tablosu |

`dinleme_arsivi` tablosu bilinçli olarak hiçbir tabloya foreign key ile bağlanmamıştır. Arşivlenen kayıtların bölümü veya dinleyicisi sonradan silinse bile arşiv bozulmadan kalır.

## 4. Normalizasyon Açıklaması

Veritabanı **3. Normal Form (3NF)** kurallarına göre tasarlanmıştır.

**1NF:** Her sütun tek ve bölünemez bir değer tutar. Örneğin bir bölümün birden fazla konuğu tek hücrede virgülle yazılmaz, `bolum_konuklari` tablosunda ayrı satırlar olarak tutulur. Her tablonun bir birincil anahtarı vardır.

**2NF:** Bileşik anahtarlı tablolarda anahtar olmayan sütunlar anahtarın tamamına bağlıdır. `bolum_konuklari` tablosunda birincil anahtar `(bolum_id, konuk_id)` ikilisidir. `rol_aciklama` sütunu tek başına bölüme ya da konuğa değil, "o konuğun o bölümdeki rolüne" yani anahtarın tamamına bağlıdır.

**3NF:** Anahtar olmayan sütunlar arasında geçişli bağımlılık yoktur. Örneğin `bolumler` tablosunda program başlığı veya kategorisi tekrar yazılmaz, sadece `program_id` tutulur. Program bilgileri yalnızca `programlar` tablosunda bulunur. Aynı şekilde konuk ve dinleyici bilgileri kendi tablolarında tek bir yerde durur.

**Çoka-çok ilişkiler** ara tablolarla çözülmüştür: `bolum_konuklari`, `abonelikler` ve `dinleme_istatistikleri`.

**Kontrollü bir istisna:** `programlar.abone_sayisi` sütunu, `abonelikler` tablosundan `COUNT` ile hesaplanabilecek türetilmiş bir değerdir. Sık okunan bu bilgiyi her seferinde hesaplamamak için bilinçli olarak tabloda tutulmuş, tutarlılığı abonelik trigger'larıyla sağlanmıştır.

## 5. Stored Procedure Listesi

Dosya: [`database/03_procedures.sql`](database/03_procedures.sql)

| Procedure | Parametreler | Açıklama |
|---|---|---|
| `sp_bolumleri_listele` | – | Tüm bölümleri ait oldukları programın adıyla birlikte listeler. |
| `sp_program_sponsor_listele` | – | Programları sponsorlarıyla listeler; sponsoru olmayan programlar da görünür (LEFT JOIN). |
| `sp_cok_dinlenen_bolumler` | – | En az 2 kez dinlenmiş bölümleri dinlenme sayısı ve toplam dinlenen dakikayla getirir. |
| `sp_uzun_bolumler` | – | Süresi tüm bölümlerin ortalamasından uzun olan bölümleri getirir (alt sorgu). |
| `sp_arsiv_listele` | – | Arşivlenmiş dinleme kayıtlarını en yeniden eskiye listeler. |
| `sp_bolum_ekle` | `p_program_id INT`, `p_bolum_basligi VARCHAR(150)`, `p_sure_dakika INT`, `p_yayin_tarihi DATE` | Belirtilen programa yeni bir bölüm ekler. |
| `sp_bolum_sure_guncelle` | `p_bolum_id INT`, `p_yeni_sure INT` | Bir bölümün süresini günceller. |
| `sp_bolum_sil` | `p_bolum_id INT` | Bir bölümü siler. |
| `sp_abonelik_ekle_guvenli` | `p_dinleyici_id INT`, `p_program_id INT`, `p_tarih DATE` | Aboneliği transaction içinde ekler; hata olursa işlemi geri alır (ROLLBACK). |
| `sp_dinleme_kaydet` | `p_bolum_id INT`, `p_dinleyici_id INT`, `p_dinlenen_dakika INT`, `p_tamamlandi_mi TINYINT(1)` | Yeni bir dinleme istatistiği kaydeder. |

## 6. Trigger Listesi

Dosya: [`database/04_triggers.sql`](database/04_triggers.sql)

| Trigger | Tablo | Çalıştığı olay | Açıklama |
|---|---|---|---|
| `trg_bolum_sure_kontrol_bi` | `bolumler` | BEFORE INSERT | Süresi 0 veya daha küçük olan bölümün eklenmesini engeller. |
| `trg_dinleme_sure_kontrol_bu` | `dinleme_istatistikleri` | BEFORE UPDATE | Dinlenen dakikanın negatif olmasını veya bölüm süresini aşmasını engeller. |
| `trg_dinleme_arsivle_bd` | `dinleme_istatistikleri` | BEFORE DELETE | Silinen dinleme kaydını `dinleme_arsivi` tablosuna kopyalar. |
| `trg_abonelik_eklendi_ai` | `abonelikler` | AFTER INSERT | Yeni abonelikte ilgili programın `abone_sayisi` değerini 1 artırır. |
| `trg_abonelik_guncellendi_au` | `abonelikler` | AFTER UPDATE | Abonelik başka programa taşınırsa eski programın sayısını azaltır, yenisininkini artırır. |
| `trg_abonelik_silindi_ad` | `abonelikler` | AFTER DELETE | Abonelik silinince programın `abone_sayisi` değerini 1 azaltır (0'ın altına düşmez). |

> **Not:** MySQL/MariaDB'de `ON DELETE CASCADE` ile otomatik silinen satırlar trigger çalıştırmaz. Bu yüzden arşiv trigger'ı, dinleme kaydı doğrudan silindiğinde çalışır; bir bölüm silindiğinde CASCADE ile silinen istatistikler arşive düşmez.

## 7. View ve Index Açıklamaları

Dosya: [`database/05_views_indexes.sql`](database/05_views_indexes.sql)

### View'lar

| View | Kullanılan tablolar | Açıklama |
|---|---|---|
| `vw_program_ozet` | `programlar`, `bolumler` | Her programın bölüm sayısını ve toplam süresini gösterir. LEFT JOIN sayesinde hiç bölümü olmayan programlar da listelenir. |
| `vw_sponsor_program` | `sponsorlar`, `programlar` | Her sponsorun markasını, bütçesini ve desteklediği programın adı ile kategorisini gösterir. |

### Index'ler

| Index | Tablo (sütun) | Amaç |
|---|---|---|
| `idx_dinleyiciler_ulke` | `dinleyiciler (ulke)` | Dinleyicileri ülkeye göre filtrelemeyi ve saymayı hızlandırır. |
| `idx_konuk_ad_soyad` | `konuklar (ad_soyad)` | Konukları isimle aramayı hızlandırır. |
| `idx_bolumler_yayin_tarihi` | `bolumler (yayin_tarihi)` | Bölümleri yayın tarihine göre sıralamayı ve filtrelemeyi hızlandırır. |

Birincil anahtar, `UNIQUE` ve foreign key sütunları MySQL tarafından zaten otomatik index'lendiği için bu sütunlara ayrıca index eklenmemiştir.

### Kullanıcılar ve Yetkiler

Dosya: [`database/06_users.sql`](database/06_users.sql)

| Kullanıcı | Yetki | Amaç |
|---|---|---|
| `podcast_user` | `programlar` ve `bolumler` üzerinde SELECT; `dinleme_istatistikleri` üzerinde SELECT ve INSERT | Uygulamanın ihtiyaç duyduğu kadar yetki: listeleme ve dinleme kaydı ekleme. Silme ve güncelleme yapamaz. |
| `rapor_kullanici` | Tüm veritabanında yalnızca SELECT | Raporlama için salt okunur erişim. |

## 8. Kurulum Adımları

### Gereksinimler
- XAMPP (MariaDB) veya MAMP (MySQL)
- Python 3
- `mysql-connector-python` kütüphanesi

### Veritabanının kurulması
1. XAMPP/MAMP'ı açın ve **MySQL**'i başlatın.
2. phpMyAdmin'de **SQL** sekmesini açın ve `database` klasöründeki dosyaları sırayla çalıştırın:

   | Sıra | Dosya | İçerik |
   |---|---|---|
   | 1 | `01_schema.sql` | Veritabanı ve tablolar |
   | 2 | `02_data.sql` | Örnek veriler |
   | 3 | `03_procedures.sql` | Stored procedure'ler |
   | 4 | `04_triggers.sql` | Trigger'lar |
   | 5 | `05_views_indexes.sql` | View'lar ve index'ler |
   | 6 | `06_users.sql` | Kullanıcılar ve GRANT yetkileri |

   **Alternatif:** 1–5. adımların yerine `database/backup.sql` dosyası tek seferde içe aktarılabilir (tablolar, veriler, view, index, procedure ve trigger'ların tamamını içerir). Kullanıcılar yedekte bulunmadığı için ardından `06_users.sql` ayrıca çalıştırılmalıdır.

### Arayüzün çalıştırılması
1. Kütüphaneyi kurun:
   ```
   pip install mysql-connector-python
   ```
2. `app/app.py` dosyasındaki `DB_CONFIG` ayarlarını kendi ortamınıza göre düzenleyin:

   | Ortam | `port` | `password` |
   |---|---|---|
   | MAMP | `8889` | `"root"` |
   | XAMPP | `3306` | `""` (boş) |

3. Uygulamayı başlatın:
   ```
   python app/app.py
   ```

### Yedek alma
Veritabanının tam yedeği aşağıdaki komutla alınmıştır (XAMPP, Windows):
```
C:\xampp\mysql\bin\mysqldump.exe -u root --routines --triggers --databases podcast_platformu --result-file=database\backup.sql
```

## 9. Arayüz Ekran Görüntüleri

**Bölümler**
![Bölümler](docs/ekran-goruntuleri/Bolumler.png)

**Program & Sponsor**
![Program ve Sponsor](docs/ekran-goruntuleri/ProgramveSponsor.png)

**Çok Dinlenenler**
![Çok Dinlenenler](docs/ekran-goruntuleri/CokDinlenenler.png)

**Uzun Bölümler**
![Uzun Bölümler](docs/ekran-goruntuleri/UzunBolumler.png)

**Arşiv**
![Arşiv](docs/ekran-goruntuleri/Arsiv.png)

## 10. Kullanılan Yapay Zeka Araçları

| Araç | Kullanım amacı |
|---|---|
| Claude (Anthropic) | SQL ve Python kodlarındaki hataların ayıklanması, Git/GitHub kullanımı ve bu README'nin hazırlanması konusunda yönlendirme ve açıklama almak için kullanıldı. |
| Gemini (Google) | Python (Tkinter) arayüzünün geliştirilmesinde yardım almak için kullanıldı. |

SQL kodları ekip üyeleri tarafından yazılmıştır. Python arayüzü Gemini desteğiyle geliştirilmiş, ekip tarafından düzenlenip test edilmiştir.
