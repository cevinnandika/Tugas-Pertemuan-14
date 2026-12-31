# Tugas Pertemuan 14 — Dart Fundamental & Dasar Framework Flutter

**Mata Kuliah:** Pemrograman Mobile (`INF23531`)  
**Nama:** Cevin Nur Andika  
**NIM:** 241080200122  
**Program Studi:** Informatika  

---

## Struktur Repositori

```text
Tugas-Pertemuan-14/
├── latihan_dart.dart          # Tugas 1: Class Mahasiswa + Sound Null Safety
├── project_pertama/           # Tugas 2 & 3: Aplikasi Profil Mahasiswa (Flutter Material 3)
│   ├── lib/main.dart          # Kode utama UI (Colors.teal, profil, FAB, tombol Reset, Drawer)
│   └── test/widget_test.dart  # Pengujian widget otomatis (tampilan awal, tambah, reset)
├── docs/
│   └── preview_profil.png     # Tangkapan layar tampilan aplikasi di browser
└── README.md                  # Dokumentasi tugas & Diagram Widget Tree
```

---

## 1. Latihan Dart (`latihan_dart.dart`)

Mengimplementasikan `class Mahasiswa` dengan `const` constructor, *named parameters*, field `final` (*immutable*), serta properti nullable `final String? catatan;` untuk mendemonstrasikan **Sound Null Safety**:
- `??` (*if-null operator*): memberikan nilai cadangan `'Tidak ada catatan'` saat `catatan == null`.
- `?.` (*null-aware access*): membaca `catatan?.length` secara aman tanpa *runtime error* saat `null`.
- Pengecekan eksplisit pada variabel lokal (`final teksCatatan = catatan; if (teksCatatan != null)`) sebelum memanggil `.toUpperCase()` tanpa perlu memaksa operator `!`.

### Cara Menjalankan
```bash
dart run latihan_dart.dart
```

### Output Pengujian
```text
--- Pengujian Class Mahasiswa & Sound Null Safety ---
==========================================
Nama        : Cevin Nur Andika
NIM         : 241080200122
Prodi       : Informatika
Catatan     : Tidak ada catatan
Panjang     : 0 karakter (raw ?.length = null)
Status      : Belum memiliki catatan akademik.
==========================================
Nama        : Cevin Nur Andika
NIM         : 241080200122
Prodi       : Informatika
Catatan     : Aktif praktikum Dart & Flutter Pertemuan 14
Panjang     : 43 karakter (raw ?.length = 43)
Huruf Besar : AKTIF PRAKTIKUM DART & FLUTTER PERTEMUAN 14
==========================================
```

---

## 2. Modifikasi `project_pertama` & Uji Interaksi

Modifikasi yang dilakukan pada `project_pertama/lib/main.dart`:
- **Identitas Profil:** Menampilkan `Cevin Nur Andika` dan `NIM: 241080200122 | Informatika`.
- **Tema Material 3:** Mengubah `seedColor` pada `ColorScheme.fromSeed(...)` dari biru bawaan (`0xFF02569B`) menjadi `Colors.teal`, sehingga seluruh palet warna (`primary`, `inversePrimary`, `primaryContainer`, `onPrimaryContainer`) menyesuaikan secara otomatis melalui `Theme.of(context)`.
- **Interaksi Reaktif (`setState`):**
  - Menekan tombol jempol (`FloatingActionButton`) memanggil `_tambahApresiasi()` → menaikkan `_jumlahLike` dan memperbarui tampilan `Jumlah Apresiasi`.
  - Menekan tombol Reset (`IconButton` dengan `Icons.refresh` di `AppBar`) memanggil `_resetApresiasi()` → mengembalikan `_jumlahLike` ke `0`.
  - Menekan ikon menu (`≡`) di `AppBar` membuka `Drawer` navigasi samping.

### Cara Menjalankan & Menguji
```bash
cd project_pertama
flutter pub get
flutter test
flutter run -d chrome
```

### Pratinjau Aplikasi
![Tampilan Profil Mahasiswa](docs/preview_profil.png)

---

## 3. Diagram Widget Tree (`project_pertama/lib/main.dart`)

Diagram berikut memetakan hierarki widget **1-ke-1** sesuai kode aktual di `project_pertama/lib/main.dart`:

```mermaid
flowchart TD
    Root["ProjectPertamaApp (StatelessWidget)"] --> MatApp["MaterialApp (Material 3, seedColor: Colors.teal)"]
    MatApp -->|home| Page["HalamanProfil (StatefulWidget / _HalamanProfilState)"]
    Page --> Scaf["Scaffold"]

    Scaf -->|appBar| AB["AppBar (centerTitle: true)"]
    AB -->|title| ABTitle["Text('Profil Mahasiswa')"]
    AB -->|actions| ABReset["IconButton (onPressed: _resetApresiasi)"]
    ABReset -->|icon| ABIcon["Icon(Icons.refresh)"]

    Scaf -->|drawer| Drw["Drawer"]
    Drw -->|child| LV["ListView"]
    LV --> DH["DrawerHeader"]
    DH -->|child| DHCol["Column"]
    DHCol --> DH1["Icon(Icons.flutter_dash)"]
    DHCol --> DH2["SizedBox(height: 8)"]
    DHCol --> DH3["Text('Pemrograman Mobile')"]
    DHCol --> DH4["Text('Project Pertama Flutter')"]
    LV --> LT1["ListTile (onTap: Navigator.pop)"]
    LT1 -->|leading| LT1I["Icon(Icons.person)"]
    LT1 -->|title| LT1T["Text('Profil Mahasiswa')"]
    LV --> LT2["ListTile (onTap: Navigator.pop)"]
    LT2 -->|leading| LT2I["Icon(Icons.info_outline)"]
    LT2 -->|title| LT2T["Text('Tentang Aplikasi')"]

    Scaf -->|body| Ctr["Center"]
    Ctr -->|child| PadOut["Padding (all: 24.0)"]
    PadOut -->|child| Crd["Card (elevation: 3)"]
    Crd -->|child| PadIn["Padding (symmetric: 32, 28)"]
    PadIn -->|child| BodyCol["Column (mainAxisSize: min)"]
    BodyCol --> Avt["CircleAvatar (radius: 48)"]
    Avt -->|child| AvtIcon["Icon(Icons.person)"]
    BodyCol --> SB1["SizedBox(height: 16)"]
    BodyCol --> TxtNama["Text('Cevin Nur Andika')"]
    BodyCol --> SB2["SizedBox(height: 4)"]
    BodyCol --> TxtNim["Text('NIM: 241080200122 | Informatika')"]
    BodyCol --> SB3["SizedBox(height: 20)"]
    BodyCol --> Badge["Container (primaryContainer, radius: 20)"]
    Badge -->|child| TxtLike["Text('Jumlah Apresiasi: $_jumlahLike')"]

    Scaf -->|floatingActionButton| FAB["FloatingActionButton (onPressed: _tambahApresiasi)"]
    FAB -->|child| FABIcon["Icon(Icons.thumb_up)"]
```
