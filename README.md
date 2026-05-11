# Book Quotes Scanner

Aplikasi mobile berbasis Flutter yang membantu pengguna menyimpan kutipan favorit dari buku secara digital dengan cepat, praktis, dan cerdas. Aplikasi ini memanfaatkan teknologi AI berbasis OCR (*Optical Character Recognition*) untuk membaca teks langsung dari gambar halaman buku tanpa perlu mengetik ulang secara manual.

---

## Features

- **Smart Scan (AI Powered)**  
  Menggunakan Google ML Kit Text Recognition untuk mengekstrak teks dari foto halaman buku secara otomatis.

- **Local Storage**  
  Menyimpan data kutipan secara lokal menggunakan SQLite sehingga data tetap aman dan dapat diakses kapan saja.

- **Quote Details**  
  Pengguna dapat menyimpan informasi tambahan seperti judul buku, nomor halaman, dan nama karakter.

- **Copy to Clipboard**  
  Kutipan dapat langsung disalin ke clipboard untuk dibagikan ke media sosial atau aplikasi pesan.

- **Clean UI Design**  
  Tampilan antarmuka dibuat sederhana, estetik, dan nyaman digunakan.

---

## Tech Stack

- **Framework:** Flutter (Dart)
- **AI / OCR:** Google ML Kit Text Recognition
- **Database:** Sqflite (SQLite)
- **Architecture:** Edge Computing

---

## Advantages

### 1. Efficient and Fast
Proses digitalisasi kutipan menjadi lebih cepat karena pengguna hanya perlu memindai halaman buku.

### 2. Privacy Focused
Semua proses OCR dilakukan langsung di perangkat (*on-device*), sehingga data pengguna tidak dikirim ke server cloud.

### 3. Offline Support
Aplikasi tetap dapat digunakan tanpa koneksi internet setelah model OCR tersedia di perangkat.

### 4. High Accuracy
Menggunakan teknologi AI dari Google untuk meningkatkan akurasi pembacaan teks.

---

## How to Use

1. Buka aplikasi.
2. Klik tombol **Scan Buku**.
3. Pilih gambar dari **Camera** atau **Gallery**.
4. Tunggu proses OCR selesai membaca teks.
5. Edit hasil scan jika diperlukan.
6. Tambahkan detail buku, halaman, dan character.
7. Klik **Simpan** untuk menyimpan kutipan.

---

## Screenshots

## Screenshots

<table align="center">
  <tr>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/b958892c-e850-44ba-b26c-b66fff212320" width="220"/>
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/fa7d8efe-feb9-4b03-a5a8-066f7efc053a" width="220"/>
    </td>
  </tr>

  <tr>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/7dd42e08-aa08-451b-beb1-792e642fbdee" width="220"/>
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/37f7d4ad-2f62-4474-b167-e1cbb4b85d50" width="220"/>
    </td>
  </tr>

  <tr>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/8efcac1f-2b30-43f7-a91a-803a26366137" width="220"/>
    </td>
    <td align="center">
      <img src="https://github.com/user-attachments/assets/86298eb1-e346-4f53-bf24-3c77de1dbacf" width="220"/>
    </td>
  </tr>
</table>





