# Kendikitabınıyaz — Hosting hazırlığı

Bu adım siteyi **yayımlamaz**. Sadece Firebase aracını kurar, Firebase hesabına giriş yaptırır ve Hosting klasörünü hazırlar.

## Hosting’i hazırlama

1. Bilgisayarda Node.js kurulu olmalı.
2. Paketi açıp `Kendikitabiniyaz-app` klasörüne gir.
3. `FIREBASE-HOSTING-HAZIRLA.bat` dosyasına çift tıkla.
4. Tarayıcıda Firebase hesabına giriş yap. Kurulum sorularında mevcut `kendikitabiniyaz-d2264` projesini kullan, site klasörü olarak `public` seç ve mevcut `public/index.html` dosyasını değiştirme. GitHub ile otomatik yayımlama sorulursa hayır de.

Bu adım yalnızca Hosting ayarlarını hazırlar. Google, E-posta/Parola ve Anonim giriş yöntemlerini Firebase Console > Authentication > Giriş yöntemleri bölümünden ayrı ayrı açabilirsin. Bu dosya siteyi yayımlamaz.

## Ücret bilgisi

Firebase Hosting’in Spark planında ücretsiz kotası vardır: 10 GB depolama ve ayda 10 GB veri aktarımı. Kota aşılırsa ücretsiz planda yayına alma işlemleri veya site erişimi sınırlanabilir. [Firebase Hosting kullanım sınırları](https://firebase.google.com/docs/hosting/usage-quotas-pricing)

## Yapay zekâ

Yapay zekâ için Cloudflare Workers AI kullanımı pakette hazırlanmıştır; Firebase Hosting kurulumu tek başına yapay zekâ bağlantısını yayımlamaz. Siteyi yayımlamadan önce yapay zekâ adresini Firebase Hosting’e bağlama adımını da tamamlamak gerekir. Ücretsiz Cloudflare AI kotası günlük sınırla çalışır.


## Token sistemi

Her kullanıcıya Türkiye saatiyle her gün 00.00'da 100 token verilir. Kitap planı oluşturma ve yapay zekâyla her bölüm yazma 30 token harcar. Her kapak üretimi ayrıca 50 token harcar. Kalan token menüde görünür. Yazma isteği başarısız olursa token geri eklenir. Bakiye Cloudflare tarafında kullanıcı hesabına göre tutulur; bu sayaç sunucuya taşınmadan yalnızca HTML sayfası token kontrolü yapamaz.

Yapay zekâ araçları ve token ödülleri için yazarın Google veya e-posta/parola hesabıyla giriş yapması gerekir; anonim oturum token kazanmaz. Yazarın kitap ve şiirlerindeki her 5.000 kelimede seviyesi bir artar; ulaşılan her yeni seviye için bir kez 10 bonus token verilir. Bonuslar günlük sıfırlamada silinmez. Öne çıkan kitap sıralaması görüntülenme sayısına ek olarak yazar seviyesinden de puan alır; daha yüksek seviyeli yazarların görünme olasılığı yükselir.


## Yayın öncesi otomatik içerik kontrolü

Herkese açık kitap ve şiirler yayımlanmadan önce Cloudflare Worker içindeki Workers AI ile ön denetimden geçer. Kesin politika riski görülen içerik yayımlanmaz; otomatik denetim yanıt vermezse de yayımlama kapalı kalır. Bu resmî bir Google denetim aracı değildir ve Google incelemesini veya site sahibinin içerikleri takip etme yükümlülüğünü ortadan kaldırmaz. Worker dağıtılıp siteye bağlanmadan bu kontrol çalışmaz.


## İletişim mesajları ve içerik bildirimleri

Ana sayfanın altındaki Hakkında ve İletişim bağlantıları açıklama ve iletişim formunu açar. Herkese açık kitap/şiir sayfalarında Bildir düğmesi bulunur. Formlar kişisel iletişim mesajı veya içerik bildirimi olarak Firestore'daki siteInbox koleksiyonuna özel şekilde kaydedilir; web ziyaretçileri bunları okuyamaz. Site yöneticisi gelen kutusunu Firebase Console > Firestore Database > Data bölümünden inceleyebilir. Bu koleksiyon kurallarının çalışması için güncel firestore.rules dosyasını Firebase'e yüklemek gerekir.
