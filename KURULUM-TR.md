# Kendikitabınıyaz: eşitleme ve uzun kitap güncellemesi

Bu paket site dosyalarını ve Firestore kurallarını içerir. Site Cloudflare'da çalışmaya devam eder; Firebase burada Google girişi ve kitap taslaklarını güvenli biçimde saklamak için kullanılır.

## GitHub ve Cloudflare dosyaları

ZIP'i aç. Dosyaları mevcut `Kendikitabiniyaz` projenin içine aynı klasör yapısıyla kopyala ve sorarsa üzerine yaz:

- `public/index.html` → projenin `public` klasörüne
- `worker.js` → projenin ana klasörüne
- `wrangler.jsonc` → projenin ana klasörüne

Sonra bu üç dosyayı GitHub'a gönder. Cloudflare'daki GitHub bağlantısı açıksa dağıtım otomatik başlar. Bu paket Firebase Hosting'i yayımlamaz ve onu kullanman gerekmez.

## Firestore kurallarını bir kez yayımla

1. Firebase Console'da `kendikitabiniyaz-d2264` projesini aç.
2. **Firestore Database → Rules** sayfasına gir.
3. Bu paketteki `firestore.rules` dosyasının tamamını kurallar alanına kopyala ve **Publish / Yayınla** düğmesine bas.

Bu adım olmadan taslak eşitleme güvenlik nedeniyle çalışmaz. Kurallar her yazarın taslaklarını yalnızca kendi Google hesabına ait Firebase UID'sine kapatır.

## Telefonda ve bilgisayarda eşitleme

1. Yeni dosyalar dağıtıldıktan ve Firestore kuralları yayımlandıktan sonra, taslaklarının bulunduğu bilgisayarda siteyi açıp Google hesabınla giriş yap.
2. “Taslakların bu Google hesabıyla eşitlendi.” mesajını bekle. Bu, bilgisayardaki taslakların Firebase'e kaydedildiğini gösterir.
3. Telefonda aynı siteyi aç, aynı Google hesabıyla giriş yap ve **Kitaplığım** sayfasını yenile.

İlk eşitleme için bilgisayardaki kitaplık boş kalmamalı; önce taslaklarını bulundukları cihazda açıp giriş yap. Anonim oturumla oluşturulmuş taslaklar başka bir Google hesabına kendiliğinden taşınmaz.

## Uzun kitaplar

Kitap metni artık tek Firestore belgesine sıkıştırılmıyor: kitap bilgileri ve bölümleri ayrı kaydediliyor. Bu, tek belge boyutu yüzünden yayımlanamama sorununu giderir. İçerik denetimi yine en fazla 1,4 milyon karakter ve 200 bölüm kabul eder; günlük tahmini AI sınırı dolduğunda denetim sonraki yenilenmeye kadar durabilir.

Eski yayımlanmış kitaplar eski biçimde okunmaya devam eder.
