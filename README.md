# KirimAja — Sistem Manajemen Logistik & Ekspedisi Kurir

Project PHP native + MySQL untuk dijalankan di Laragon / XAMPP dan diedit melalui VS Code.

## Fitur
- Login, logout, dan registrasi pengguna (password disimpan dengan `password_hash`).
- Hak akses `admin` dan `user`.
- Dashboard admin dengan ringkasan data.
- CRUD admin untuk pengirim, penerima, cabang agen, kurir, armada, paket, pengiriman, riwayat tracking, tarif wilayah, dan biaya pengiriman.
- User dapat membuat pengiriman, melihat riwayat, melacak resi, dan mengubah profil.
- Relasi kepemilikan pengiriman ke akun user.

## Cara menjalankan di Laragon
1. Ekstrak folder `ekspedisi_web` ke `C:\laragon\www\`.
2. Jalankan **Apache** dan **MySQL** dari Laragon.
3. Buka `http://localhost/phpmyadmin`.
4. Import file `database.sql`. File ini membuat database `db_ekspedisi`, seluruh tabel dari SQL awal, tabel `users`, relasi akun ke pengiriman, dan beberapa data master contoh.
5. Pastikan pengaturan database di `config.php` sesuai Laragon (default Laragon: host `127.0.0.1`, user `root`, password kosong).
6. Buka `http://localhost/ekspedisi_web/setup_admin.php` satu kali untuk membuat akun admin.
7. Login melalui `http://localhost/ekspedisi_web/login.php`.
8. **Hapus `setup_admin.php` setelah akun admin berhasil dibuat.**

## Akun admin awal
- Email: `admin@kirimaja.test`
- Password: `Admin123!`

Pengguna baru mendaftar melalui tombol/link Daftar pada halaman login. Semua akun yang mendaftar otomatis mendapat role `user`. Role admin hanya dibuat melalui setup awal atau diubah langsung oleh pengelola database.

## Catatan database
- Database memakai nama `db_ekspedisi` sesuai file SQL yang diberikan.
- Kolom `id_user` ditambahkan ke tabel `pengiriman` untuk memastikan user hanya melihat pengiriman miliknya.
- Tabel dan relasi inti tetap mengikuti database awal. Beberapa data master contoh ditambahkan agar fitur buat pengiriman bisa langsung dicoba.
- Bila database `db_ekspedisi` sudah ada dan berisi data, lakukan backup terlebih dahulu. Import `database.sql` dirancang untuk database baru/kosong karena berisi perintah `CREATE DATABASE` dan `ALTER TABLE`.

## Teknologi
PHP 8+, PDO, MySQL, HTML5, CSS3, JavaScript.
