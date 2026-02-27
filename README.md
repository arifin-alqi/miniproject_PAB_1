# Aplikasi Transaksi Gadai (Flutter)

## Identitas
Nama  : Muhammad Arifin Alqi AB  
NIM   : 24091161016 

## Deskripsi Project
Aplikasi Transaksi Gadai adalah aplikasi sederhana berbasis Flutter yang digunakan untuk mencatat transaksi barang yang digadaikan.

Aplikasi ini dibuat untuk memenuhi tugas praktikum Flutter dengan menerapkan konsep dasar:
- Widget dasar
- StatefulWidget
- State Management menggunakan setState
- Navigasi antar halaman
- ListView
- Form input

---

## Fitur Aplikasi

1. Menambahkan transaksi gadai
2. Mengedit transaksi
3. Menghapus transaksi
4. Melihat detail transaksi
5. Validasi form (tidak bisa tambah jika kosong)
6. Tampilan daftar transaksi menggunakan ListView

---

## Struktur Folder

```
lib/
│
├── main.dart
├── models/
│ └── transaksi.dart
│
└── pages/
├── home_page.dart
├── form_page.dart
└── detail_page.dart
```

---

## Nilai Tambah

Aplikasi ini memiliki beberapa fitur tambahan di luar ketentuan minimum, yaitu:

### 1. Fitur Update (Edit Data)
Pengguna dapat mengubah data transaksi yang sudah dibuat.  
Fitur ini diimplementasikan dengan:
- Mengirim data transaksi ke FormPage
- Menggunakan setState() untuk memperbarui data pada list

### 2. Multi Page Navigation
Aplikasi menggunakan lebih dari satu halaman:
- HomePage (Daftar Transaksi)
- FormPage (Tambah/Edit Transaksi)
- DetailPage (Melihat Detail Transaksi)

Navigasi dilakukan menggunakan Navigator.push().

### 3. Halaman Detail Transaksi
Pengguna dapat menekan salah satu transaksi untuk melihat informasi detail barang yang digadaikan.

### 4. Validasi Form Input
Transaksi tidak dapat disimpan jika field belum diisi.  
Validasi dilakukan menggunakan Form dan TextFormField dengan validator.


---

## Screenshot Aplikasi

<img width="1291" height="946" alt="image" src="https://github.com/user-attachments/assets/db8b8d55-eb2d-402f-a104-86db4beb10f4" />

Bagian ini adalah bagian homepage (Halaman utama).

<img width="1295" height="940" alt="image" src="https://github.com/user-attachments/assets/2dc4b821-8e28-419d-9227-a3bacbee173f" />

Bagian ini bagian Create (tambah Transaksi Gadai).

<img width="1296" height="888" alt="image" src="https://github.com/user-attachments/assets/c93e43ec-e61a-433a-af98-01b899c9b09b" />

Bagian ini adalah bagian melihat detai transaksi gadai.


---

## Kesimpulan

Aplikasi ini berhasil mengimplementasikan konsep dasar Flutter seperti Widget, StatefulWidget, dan manajemen state sederhana menggunakan setState. 

Project ini menunjukkan bagaimana membuat aplikasi CRUD sederhana tanpa database dengan memanfaatkan List dan navigasi antar halaman.


