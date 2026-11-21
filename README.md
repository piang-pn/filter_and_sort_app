# Filter & Sort App (ThriftMate)

Tugas Flutter: fitur **Search, Filter & Sort** untuk katalog produk thrift,
dilengkapi halaman Checkout dan Profile.

## Fitur

- Pencarian multi-kata (semua kata harus cocok di judul, brand, atau tag).
- Filter brand (multi-select), ukuran, kondisi, dan rentang harga.
- Sorting: terbaru, harga terendah, harga tertinggi, terpopuler.
- Ringkasan chip filter aktif yang bisa dihapus satu per satu.
- Halaman Checkout dengan pilihan kurir, metode pembayaran, dan total otomatis.
- Halaman Profile dengan statistik, wallet, dan menu.
- Layout responsive/adaptive: grid produk 2–5 kolom mengikuti lebar layar,
  konten dibatasi dan ditengahkan di tablet/desktop, dan tetap aman di layar
  sempit maupun landscape.

## Struktur

```
lib/
  main.dart                  # Entry point
  models/product.dart        # Model produk (immutable)
  data/dummy_products.dart   # 24 produk contoh
  data/product_filter.dart   # Logika filter & sort murni (bisa di-unit-test)
  data/currency.dart         # Format Rupiah
  ui/responsive.dart         # Breakpoint, ContentFrame, kolom grid adaptif
  pages/
    search_listing.dart      # Grid hasil + chip filter aktif + bottom nav
    filter_sort.dart         # FilterSelection + layar Filter & Sort
    checkout.dart            # Layar Checkout
    profile.dart             # Layar Profile
test/
  product_filter_test.dart   # Unit test logika filter/sort
  filter_sort_test.dart      # Widget test layar filter
  widget_test.dart           # Smoke test aplikasi
  checkout_test.dart         # Widget test checkout
  profile_test.dart          # Widget test profile
  responsive_test.dart       # Widget test responsive/adaptive
```

## Menjalankan

```bash
flutter pub get
flutter run
```

## Verifikasi

```bash
flutter analyze
flutter test
```
