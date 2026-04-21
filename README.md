# 🌿 Rempah POS — Kasir Minuman Rempah Nusantara

> Aplikasi kasir (Point of Sale) modern untuk UMKM minuman rempah Indonesia, dengan **QRIS Dynamic** built-in, mobile-first, modular, dan scalable.

[![Deploy to GitHub Pages](https://github.com/mshadianto/pos-rempah/actions/workflows/deploy.yml/badge.svg)](https://github.com/mshadianto/pos-rempah/actions/workflows/deploy.yml)
[![Live Demo](https://img.shields.io/badge/demo-live-brightgreen)](https://mshadianto.github.io/pos-rempah/)

**🔗 Live Demo:** https://mshadianto.github.io/pos-rempah/

---

## ✨ Fitur Utama

### 🛒 Operasional Kasir
- **12 menu seed** minuman rempah Nusantara (Wedang Jahe, Uwuh, Bajigur, Bandrek, Sekoteng, STMJ, Kunyit Asam, Beras Kencur, dll)
- Pencarian + filter kategori real-time
- Keranjang dengan **quantity stepper** dan **catatan per-item** (less sugar, extra jahe, dll)
- Floating cart bar dengan total live
- Indikator stok rendah / habis otomatis
- Support multi-kategori (Signature, Jahe, Jamu, Teh, Kopi)

### 💳 Integrasi QRIS Dynamic
- **Konversi QRIS Statis → Dynamic** di sisi klien menggunakan CRC16 standar EMV/Bank Indonesia
- Auto-inject tag 54 (amount) dan re-hitung CRC
- Parse & validasi QRIS string (NMID, merchant name, city)
- Generate QR code PNG dengan logo overlay
- Download QR, copy string, share ke pelanggan
- **Mode Demo** untuk testing tanpa merchant real
- Support fee fixed / percentage (tip indicator)

### 📊 Dashboard & Analitik
- Revenue hari ini, transaksi count, average ticket, item terjual
- Chart penjualan per jam (24 bars)
- Top 5 menu terlaris
- Breakdown metode pembayaran
- Alert stok menipis & habis

### 🧾 Struk & Receipt
- Print-ready (CSS `@media print`)
- Web Share API + clipboard fallback
- Format WhatsApp-friendly
- Invoice auto-generate dengan timestamp

### 📦 Data Management
- **100% offline** — semua data di `localStorage`
- Backup JSON portable
- Export CSV transaksi untuk rekonsiliasi
- Reset data lengkap

---

## 🏗️ Arsitektur

```
┌─────────────────────────────────────────────┐
│  UI Layer (React Single-File SPA)           │
│  - ProductCatalog, CartSheet, PaymentSheet  │
│  - QRISDynamicSheet, Receipt, Dashboard     │
│  - HistoryScreen, ProductsScreen, Settings  │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│  State Layer (React Context)                │
│  AppProvider: products, transactions, cart  │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│  Business Logic Modules                     │
│  - QRIS (crc16, toDynamic, parse)           │
│  - Storage (get, set, clear)                │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│  Persistence (Swappable)                    │
│  localStorage → Supabase/D1/Firebase        │
└─────────────────────────────────────────────┘
```

### Tech Stack
- **Frontend:** React 18 (via CDN), TailwindCSS (CDN), Babel standalone
- **QR Generation:** `qrcode` v1.5.3 via jsDelivr CDN
- **Typography:** Fraunces (display serif) + Plus Jakarta Sans (body)
- **No build step** — langsung edit `index.html`, buka browser

---

## 🚀 Quick Start

### Lokal
```bash
git clone https://github.com/mshadianto/pos-rempah.git
cd pos-rempah
# Langsung buka index.html di browser, atau:
python3 -m http.server 8000
# Buka http://localhost:8000
```

### Deploy ke GitHub Pages (otomatis)
Sudah terkonfigurasi di `.github/workflows/deploy.yml`. Setiap push ke `main` akan auto-deploy.

1. Push ke `main`
2. Buka **Settings → Pages → Source: GitHub Actions**
3. Tunggu workflow selesai (~1 menit)
4. Akses di `https://<username>.github.io/pos-rempah/`

---

## 🔐 Setup QRIS Dynamic

### Mode 1 — DEMO (langsung pakai)
QRIS mode demo aktif by default untuk testing. QR yang di-generate tidak terhubung ke rekening real.

### Mode 2 — QRIS Merchant Anda
1. Login ke merchant app Anda (GoPay Merchant, OVO Merchant, Midtrans, Dana Bisnis, dll)
2. Download QR code statis → scan dengan **Google Lens** atau **QR Reader app**
3. Copy string hasil scan (diawali `00020101021126...`)
4. Buka **Setelan → QRIS Dynamic Payment**
5. Aktifkan toggle, paste string, klik **Parse & Validasi**
6. Klik **Simpan Konfigurasi QRIS**

Selesai! Setiap transaksi dengan metode QRIS akan auto-generate QR dengan nominal yang sudah di-inject.

### Mode 3 — Payment Gateway (untuk skala besar)
Untuk volume tinggi dengan webhook confirmation otomatis, integrasi dengan:
- [Midtrans](https://docs.midtrans.com/) QRIS API
- [Xendit](https://developers.xendit.co/) QR Code API

Struktur kode sudah modular — tinggal tambah handler di `QRISDynamicSheet` dengan `fetch()` ke backend Anda.

---

## 🗺️ Roadmap

- [x] POS core (catalog, cart, checkout)
- [x] QRIS Dynamic (static-to-dynamic conversion)
- [x] Dashboard & analytics
- [x] Export CSV / JSON backup
- [x] Print-ready receipt
- [ ] Multi-outlet mode
- [ ] Supabase cloud sync
- [ ] Payment gateway webhook (Midtrans/Xendit)
- [ ] Barcode scanner (camera API)
- [ ] Customer loyalty (points, member)
- [ ] Inventory batch & expiry date
- [ ] PWA + offline mode
- [ ] Multi-user RBAC (kasir, supervisor, owner)
- [ ] Thermal printer (Bluetooth ESC/POS)

---

## 📜 Standar QRIS yang Digunakan

Implementasi mengacu pada:
- **EMV QR Code Specification** (Merchant-Presented Mode)
- **Bank Indonesia QRIS Standard** (PADG No. 21/18/PADG/2019)
- Tag structure: `01` (indicator), `26-51` (merchant info), `52-58` (metadata), `54` (amount), `63` (CRC)
- CRC16-CCITT (polynomial `0x1021`, initial `0xFFFF`)

⚠️ **Disclaimer:** Konversi statis→dynamic dilakukan di sisi klien. Aplikasi ini **tidak** menggantikan fungsi settlement bank. Gunakan QRIS dari merchant resmi yang terdaftar di Bank Indonesia. Untuk transaksi volume besar yang butuh konfirmasi pembayaran otomatis (webhook), gunakan Payment Gateway resmi.

---

## 📄 License

MIT License — bebas dipakai & dimodifikasi untuk UMKM.

---

## 👤 Author

**M. Sopian Hadianto** (MS Hadianto)
- GitHub: [@mshadianto](https://github.com/mshadianto)
- YouTube: [@MSHadianto](https://youtube.com/@MSHadianto)
- Website: [mshadianto.my.id](https://mshadianto.my.id)

> *"Curious → Coding → Deploy → Repeat"*

---

<p align="center">Made with 🌿 for Nusantara UMKM</p>
