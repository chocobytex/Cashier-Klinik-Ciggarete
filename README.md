# Cashier Klinik Ciggarate

Aplikasi Kasir (POS) berbasis Flutter untuk **Klinik Ciggarete**.

## Prasyarat
- **Flutter SDK** (channel `stable`) — cek dengan `flutter doctor`
- **Android SDK + Emulator** (via Android Studio atau Android command-line tools)
- **JDK 17 atau JDK 21** (otomatis terbawa jika install Android Studio)
  - Jika install JDK manual (mis. Temurin / OpenJDK di luar Android Studio), jalankan **sekali saja** di laptop masing-masing:
    ```bash
    flutter config --jdk-dir="<path-ke-folder-jdk-21>"
    ```
- **VS Code** dengan extension **Dart** & **Flutter** (otomatis direkomendasikan dari `.vscode/extensions.json`)

## Cara Langsung Debug di VS Code
1. Ambil update terbaru dan install package:
   ```bash
   git pull
   flutter pub get
   ```
2. Nyalakan / pilih emulator atau perangkat Android di **pojok kanan bawah** VS Code (atau `Ctrl+Shift+P` → `Flutter: Select Device`).
3. Buka panel **Run and Debug**, pilih **`Cashier-Klinik-Ciggarete (Debug)`**, lalu tekan **F5**.

## Alternatif via Terminal
- Jalankan di emulator/device:
  ```bash
  flutter run
  ```
- Jalankan test:
  ```bash
  flutter test
  ```
- Build APK release:
  ```bash
  flutter build apk --release
  ```

## Catatan & Troubleshooting Singkat
- **Jangan jalankan `flutter create .`** — perintah itu bisa menimpa konfigurasi Android repo (`android/settings.gradle.kts` memakai AGP `8.9.1` dan `android/gradle.properties` sudah diset `-Xmx3G` agar aman dipakai bareng emulator).
- **`ERROR: JAVA_HOME is not set` saat Run dari VS Code:** jalankan `flutter config --jdk-dir="<path-ke-jdk>"` sekali, lalu tutup total dan buka ulang VS Code.
- **`No Device` / konfigurasi lama hilang:** pastikan emulator sudah aktif terlebih dulu, lalu pilih konfigurasi **`Cashier-Klinik-Ciggarete (Debug)`** di Run and Debug.
- **Nama app di layar HP:** diatur lewat `android:label` di `android/app/src/main/AndroidManifest.xml`.
- Harga dan produk awal di app saat ini masih contoh lokal (ubah sementara dari menu **Produk**).
