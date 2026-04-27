# MS SQL Server: Veritabanı Yükseltme ve Sürüm Yönetimi

Bu proje, kurumsal ölçekteki veritabanı altyapılarında kritik öneme sahip olan **yükseltme (upgrade)**, **sürüm takibi** ve **denetim (audit)** süreçlerini uygulamalı bir senaryo üzerinden ele almaktadır. Çalışma kapsamında, endüstri standardı olan **AdventureWorks2019** veritabanı kullanılarak V1.0'dan V2.0'a geçiş süreci ve olası hata senaryolarına karşı geri dönüş (rollback) stratejileri hayata geçirilmiştir.

## 🚀 Projenin Amacı ve Kapsamı

Veritabanları, yaşayan yapılar oldukları için sürekli değişen iş ihtiyaçlarına uyum sağlamak zorundadır. Bu projede, sadece yapısal değişiklik yapmakla kalmayıp, bu değişikliklerin **izlenebilir (traceable)** ve **yinelenebilir (idempotent)** olması hedeflenmiştir.

**Temel Kazanımlar:**
- **DDL Tetikleyicileri (Audit):** Şemada yapılan her değişikliği (CREATE, ALTER, DROP) kimin, ne zaman ve hangi SQL komutuyla yaptığını merkezi bir tabloda kayıt altına alma.
- **Sürüm Yönetimi:** Veritabanının tarihsel gelişimini `DB_VersionHistory` tablosu üzerinden takip etme.
- **Performans Optimizasyonu:** Büyük veri setlerinde sorgu maliyetlerini düşürmek için indeksleme stratejileri geliştirme.
- **Güvenli Geri Dönüş:** Nesne bağımlılıklarını (view -> index -> column) gözeterek hazırlanan hata toleranslı rollback planı.

## 🛠 Kullanılan Araçlar ve Ortam

- **DBMS:** Microsoft SQL Server 16
- **Arayüz:** SQL Server Management Studio (SSMS)
- **Örnek Veri Seti:** AdventureWorks2019
- **Dil:** T-SQL (Transact-SQL)

## 📁 Proje Klasör Yapısı

- `scripts/01_setup/`: Versiyon takip altyapısının kurulması.
- `scripts/02_audit/`: Veritabanı genelinde şema izleme mekanizması (DDL Trigger).
- `scripts/04_upgrade/`: V2.0 yükseltmesi kapsamında yeni tablo, sütun, index ve view eklemeleri.
- `scripts/06_rollback/`: Bağımlılık hiyerarşisine uygun geri dönüş betikleri.

## 🔍 Analitik Bakış ve Uygulama Detayları

Proje uygulanırken, standart bir yükseltme işleminin ötesine geçilerek **operasyonel süreklilik** üzerine odaklanılmıştır. Örneğin; `Sales.CustomerSegment` tablosu eklenirken müşteriler harcama limitlerine göre segmente edilmiş, bu durumun raporlama katmanındaki (`vw_CustomerSalesSummary`) karşılığı ise `CASE` ifadeleri ile dinamik hale getirilmiştir. 

Ayrıca, DDL Tetikleyicisi tasarlanırken `EVENTDATA()` fonksiyonu kullanılarak sadece "ne değiştiği" değil, değişimin "tam SQL metni" saklanmıştır. Bu, özellikle çok geliştiricili ortamlarda "unauthorized" değişikliklerin tespitinde kritik bir güvenlik katmanı sunar.

## 📋 Nasıl Kullanılır?

1. `scripts/01_setup/` klasöründeki betiği çalıştırarak sürüm takip tablosunu oluşturun.
2. `scripts/02_audit/` ile şema izleme tetikleyicisini aktif edin.
3. `scripts/04_upgrade/` betiği ile V2.0 yükseltmesini gerçekleştirin.
4. `scripts/05_verification/` içerisindeki test sorguları ile yükseltmenin başarısını doğrulayın.

---
**Hazırlayan:** Elif Meryem Çekin  
*Bilgisayar Mühendisliği Bölümü Öğrencisi*