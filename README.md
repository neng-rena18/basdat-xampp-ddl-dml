# Praktikum Basis Data - Database Perpustakaan

Implementasi **DDL**, **Trigger**, dan **DML** menggunakan MySQL/MariaDB via XAMPP Command Prompt.

## Struktur Tabel (DDL)
- `Mahasiswa` & `kartu_mahasiswa` (Relasi 1:1)
- `Petugas`, `Petugas_tetap`, `Petugas_kontrak` (Superclass-Subclass)
- `Buku`, `Peminjaman`, `Detail_peminjaman`

## Fitur Utama
- **Trigger `trg_status_pengembalian`**: Otomatis menghitung status pengembalian (`Tepat Waktu` / `Terlambat`) dan denda Rp5.000/hari saat `INSERT` ke `Detail_peminjaman`.
- **Manipulasi Data (DML)**: `INSERT`, `UPDATE`, `DELETE`, dan `ALTER TABLE`.
