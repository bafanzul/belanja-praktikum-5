# Belanja · Praktikum 5 Navigasi dan Rute

Aplikasi katalog belanja Flutter oleh **bayu Fangki zulkarnaen** (NIM **23520004**). Praktikum ini menerapkan layout daftar dan grid, pengiriman data antarhalaman, animasi Hero, serta routing berbasis URL.

## Enam screenshot hasil praktikum

| 1. ListView dan pengiriman produk | 2. Detail dari ModalRoute |
| --- | --- |
| ![Daftar awal dengan nama dan harga produk](./docs/screenshots/01-listview.png) | ![Detail Garam Laut yang dibuka melalui Navigator](./docs/screenshots/02-detail-named-route.png) |
| Ketuk produk pada daftar untuk mengirim objek `Item` ke rute `/item`. | Halaman detail menampilkan Garam Laut, harga Rp12.000, rating 4,7, dan stok 18. |

| 3. GridView produk | 4. Animasi Hero |
| --- | --- |
| ![Grid katalog dengan foto, harga, stok, rating, dan filter kategori](./docs/screenshots/03-gridview.png) | ![Foto Gula Pasir sedang bergerak dari kartu ke halaman detail](./docs/screenshots/04-hero.png) |
| Katalog menampilkan foto, harga, rating, dan stok di setiap kartu. | Foto Gula Pasir terlihat saat bergerak dari kartu ke halaman detail. |

| 5. Filter dan footer | 6. Akses langsung dengan go_router |
| --- | --- |
| ![Filter Buah aktif dengan nama dan NIM di footer](./docs/screenshots/05-filter-footer.png) | ![Detail Susu Segar yang dibuka langsung dari URL](./docs/screenshots/06-go-router-deep-link.png) |
| Filter Buah aktif. Footer menampilkan nama dan NIM mahasiswa pada layar. | Tautan `/#/detail/susu-segar` membuka detail Susu Segar langsung. |

## Penjelasan enam tugas

### 1. Kirim data melalui Navigator

Pada versi named routes, `MaterialApp` mendaftarkan `/` dan `/item`. Saat produk diketuk, callback dari [main_navigator.dart](lib/main_navigator.dart) menjalankan perintah berikut.

```dart
Navigator.pushNamed(context, '/item', arguments: item);
```

### 2. Baca data melalui ModalRoute

[ItemPage](lib/pages/item_page.dart) membaca objek `Item` yang sama dari pengaturan rute.

```dart
final itemArgs = ModalRoute.of(context)!.settings.arguments as Item;
```

Ketukan pada **Garam Laut** membuka detail produk tersebut dengan harga **Rp12.000**, rating **4,7**, dan **Stok 18**.

### 3. Tampilkan foto, stok, dan rating di GridView

[Model Item](lib/models/item.dart) menyediakan foto, stok, dan rating untuk tiap produk. [HomePage](lib/pages/home_page.dart) memakai `GridView.builder` dengan dua kolom pada layar ponsel biasa dan tiga kolom pada layar lebar. Foto produk dihasilkan untuk proyek ini dan disimpan sebagai aset lokal.

### 4. Animasikan foto dengan Hero

[ProductPhoto](lib/widgets/product_card.dart) membungkus foto dalam `Hero(tag: item.id)`. Kartu dan detail menggunakan ID produk yang sama, sehingga foto bergerak dan membesar ketika halaman detail dibuka.

### 5. Pecah widget dan tambahkan identitas

Komponen [banner](lib/widgets/catalog_banner.dart), [kartu dan foto](lib/widgets/product_card.dart), serta [kerangka dan footer](lib/widgets/catalog_frame.dart) dipakai ulang agar kode halaman tetap ringkas. Pilihan kategori menyaring katalog, dan footer menampilkan **bayu Fangki zulkarnaen** serta **NIM 23520004**. Screenshot kelima menampilkan kategori Buah.

### 6. Migrasikan navigasi ke go_router

[main.dart](lib/main.dart) memasang `GoRouter` pada `MaterialApp.router`. Ketukan pada kartu memanggil `context.push('/detail/${item.id}', extra: item)`, sehingga pengguna bisa kembali ke katalog dengan tombol Kembali. Pada akses langsung, router mencari produk melalui `state.pathParameters['id']`. ID yang tidak tersedia menampilkan pesan dan tombol untuk kembali ke katalog.

Untuk mencoba akses langsung di Chrome, jalankan `flutter run -d chrome --web-port=8080`, lalu buka `http://localhost:8080/#/detail/susu-segar`.

## Menjalankan aplikasi

Gunakan Flutter 3.44 dan Dart 3.12 atau versi kompatibel. Jalankan perintah berikut dari folder proyek.

```sh
flutter pub get
flutter run
```

| Versi | Perintah | Yang dapat dicoba |
| --- | --- | --- |
| Katalog utama | `flutter run` | Grid, filter kategori, Hero, dan navigasi `go_router`. |
| Named routes | `flutter run -t lib/main_navigator.dart` | Katalog grid dengan rute `/` dan `/item` serta pengiriman objek `Item`. |
| ListView awal | `flutter run -t lib/main_list.dart` | Daftar nama dan harga dengan `ListView.builder`. Ketuk produk untuk membuka detail. |

## Verifikasi

```sh
flutter analyze
flutter test
flutter build apk --debug
flutter build web
```

Pengujian widget mencakup argumen named route dan navigasi kembali, filter katalog dan transisi Hero, akses langsung tanpa argumen tambahan, serta pemulihan dari ID produk yang tidak dikenal.

## Referensi

- [Flutter Cookbook · Argumen named route](https://docs.flutter.dev/cookbook/navigation/navigate-with-arguments)
- [Flutter Cookbook · Animasi Hero](https://docs.flutter.dev/cookbook/navigation/hero-animations)
- [Paket go_router](https://pub.dev/packages/go_router)
- [Lisensi font Fraunces](assets/fonts/OFL-Fraunces.txt)
