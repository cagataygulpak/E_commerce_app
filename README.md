# 🛍️ Flutter E-Ticaret Uygulaması (E-Commerce App)

<p align="center">
  <img src="screenshots/home_page.png" width="250" />
  <img src="screenshots/home_page_dark_theme.png" width="250" />
  <img src="screenshots/product_detail_page.png" width="250" />
</p>
<p align="center">
  <img src="screenshots/cart_page.png" width="250" />
  <img src="screenshots/cart_page_successful.png" width="250" />
  <img src="screenshots/cart_page_empty.png" width="250" />
</p>

## 📱 Proje Hakkında ve Özellikler
Bu proje, kullanıcıların ürünleri inceleyip sepetlerine ekleyebildiği, DummyJSON API kullanılarak geliştirilmiş modern bir e-ticaret mobil uygulamasıdır. Kullanıcı deneyimini ön planda tutan başlıca özellikler şunlardır:

* **Kapsamlı Ürün Kataloğu:** API üzerinden çekilen ürünlerin resim, fiyat, puan ve stok bilgileriyle birlikte listelenmesi.
* **Akıllı Arama ve Filtreleme:** Ürünler içinde anlık arama yapabilme ve yatay menüden kategoriye göre filtreleme seçenekleri.
* **Detaylı Ürün İnceleme:** Seçilen ürünün tüm görselleri arasında kaydırma (slider) yapabilme ve marka, stok durumu, açıklama gibi detaylarını okuyabilme.
* **Dinç Sepet (Cart) Yönetimi:** Ürünleri sepete ekleme, sepet içindeki ürün adetlerini artırıp azaltma veya tamamen çıkarma.
* **Sipariş Simülasyonu:** Sepetteki ürünlerin toplam tutarını dinamik olarak hesaplama ve "Checkout" işlemi ile şık bir sipariş onay (başarı) ekranı sunma.

## ⚙️ Teknik Altyapı
Spagetti koddan kaçınılarak "Clean Code" (Temiz Kod) prensiplerine sadık kalınmış ve uygulama arayüzü yönetilebilir modüler parçalara (widget'lara) bölünmüştür. 
* Dışarıdan ağır durum yönetimi paketleri kullanmak yerine, Flutter'ın yerleşik **`ValueNotifier`** yapısı ile global ve anlık güncellenen bir sepet sistemi inşa edilmiştir.
* Binlerce veride bile belleği yormayan **sayfalama (pagination)** altyapısı kurulmuştur.
* Arama çubuğunda gereksiz API isteklerini önleyen **akıllı bekleme (debounce)** mantığı kullanılmıştır.

## 🛠 Kullanılan Sürümler
* **Flutter:** 3.41.4
* **Dart:** 3.11.1

## 🚀 Çalıştırma Adımları

Projeyi kendi ortamınızda çalıştırmak ve kodları incelemek için aşağıdaki adımları terminalinizde sırasıyla uygulayabilirsiniz:

```bash
# 1. Projeyi bilgisayarınıza klonlayın
git clone [https://github.com/KULLANICI_ADIN/REPO_ADIN.git](https://github.com/KULLANICI_ADIN/REPO_ADIN.git)

# 2. Proje klasörünün içine girin
cd REPO_ADIN

# 3. Gerekli bağımlılıkları (paketleri) yükleyin
flutter pub get

# 4. Uygulamayı başlatın (Bir emülatör veya fiziksel cihaz bağlı olmalıdır)
flutter run