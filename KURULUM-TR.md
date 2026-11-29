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

Yayımlama öncesi içerik denetimi Cloudflare Worker üzerinden çalışır. Site Firebase Hosting'de açık kalabilir; bu Worker yalnızca içerik denetimi ve yazar token/seviye işlemlerini yürütür. `wrangler.jsonc` dosyası `kendikitabiniyaz.com/api/*` isteklerini Worker'a yönlendirecek şekilde ayarlanmıştır.

Yapay zekâ API sunucusunu yayımlamak için `YAPAY-ZEKA-BAGLANTISINI-YAYINLA.bat` dosyasına çift tıklayın. Önce Node.js kurulu olmalı. Açılan tarayıcıda Cloudflare hesabına giriş yapıp izin verin. Bu işlem ana sayfanın Firebase Hosting'deki dosyalarını değiştirmez; yalnızca Cloudflare API sunucusunu yayımlar ve `/api/*` yollarına bağlar. Özel alan adının Cloudflare DNS'inde etkin olması ve ilgili DNS kaydının proxy üzerinden (turuncu bulut) geçmesi gerekir; proxy durumu doğru değilse, DNS ayarlarını değiştirmeden önce hata mesajını kontrol edin.

İçerik denetimi istekleri Cloudflare üzerinden işlenir ve Cloudflare kullanımı ücret çıkarabilir. Güncel limit ve ücretleri Cloudflare hesabında kontrol edin.

Worker'da ayrıca içerik denetimi için günlük 8.500 tahmini neuron sınırı vardır. İçerik denetiminin her 9.000 karakterlik parçası 25 tahmini birim kullanır. Bu, Cloudflare'ın gerçek tüketimini birebir ölçmez; bu Worker'ın isteklerini sınırlayan emniyet paylı bir tahmindir. Sayaç UTC 00.00'da (Türkiye saatiyle 03.00) sıfırlanır. Cloudflare gerçek ücretsiz kotayı daha önce doldurursa Worker o günün kalanında AI isteklerini durdurur.


## Token sistemi

Her kullanıcıya Türkiye saatiyle her gün 00.00'da 100 token verilir. Kalan token menüde görünür. Yazarın kitap ve şiirlerindeki her 5.000 kelimede seviyesi bir artar; ulaşılan her yeni seviye için bir kez 10 bonus token verilir. Bonuslar günlük sıfırlamada silinmez. Bakiye Cloudflare tarafında kullanıcı hesabına göre tutulur; bu sayaç sunucuya taşınmadan yalnızca HTML sayfası token kontrolü yapamaz.

Token ödülleri için yazarın Google veya e-posta/parola hesabıyla giriş yapması gerekir; anonim oturum token kazanmaz. Öne çıkan kitap sıralaması görüntülenme sayısına ek olarak yazar seviyesinden de puan alır; daha yüksek seviyeli yazarların görünme olasılığı yükselir.


## Yayın öncesi otomatik içerik kontrolü

Herkese açık kitap ve şiirler yayımlanmadan önce Cloudflare Worker içindeki Workers AI ile ön denetimden geçer. Kesin politika riski görülen içerik yayımlanmaz; otomatik denetim yanıt vermezse de yayımlama kapalı kalır. Bu resmî bir Google denetim aracı değildir ve Google incelemesini veya site sahibinin içerikleri takip etme yükümlülüğünü ortadan kaldırmaz. Worker dağıtılıp siteye bağlanmadan bu kontrol çalışmaz.


## İletişim mesajları ve içerik bildirimleri

Ana sayfanın altındaki Hakkında ve İletişim bağlantıları açıklama ve iletişim formunu açar. Herkese açık kitap/şiir sayfalarında Bildir düğmesi bulunur. Formlar kişisel iletişim mesajı veya içerik bildirimi olarak Firestore'daki siteInbox koleksiyonuna özel şekilde kaydedilir; web ziyaretçileri bunları okuyamaz. Site yöneticisi gelen kutusunu Firebase Console > Firestore Database > Data bölümünden inceleyebilir. Bu koleksiyon kurallarının çalışması için güncel firestore.rules dosyasını Firebase'e yüklemek gerekir.
