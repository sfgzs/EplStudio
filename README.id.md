# EplStudio

**Alat pengembangan desktop visual dengan skrip berbahasa Mandarin** — tulis skrip dalam bahasa Mandarin, seret kontrol untuk membangun antarmuka, dan kompilasi menjadi aplikasi Windows sekali klik.

[![Rilis terbaru](https://img.shields.io/github/v/release/sfgzs/EplStudio?label=terbaru&color=%232563eb)](https://github.com/sfgzs/EplStudio/releases/latest)
[![Platform](https://img.shields.io/badge/Windows-10%20%2F%2011%20x64-0078d4)](https://github.com/sfgzs/EplStudio/releases/latest)
[![Bahasa antarmuka](https://img.shields.io/badge/bahasa-%E4%B8%AD%E6%96%87%20%C2%B7%20English%20%C2%B7%20Bahasa-16a34a)](#bahasa-antarmuka)
[![Lisensi](https://img.shields.io/badge/lisensi-gratis%20untuk%20pribadi%20%26%20komersial-eab308)](#lisensi)

[Situs resmi (Bahasa Indonesia)](https://ssbi.cn/id.html) · [Rilis terbaru](https://github.com/sfgzs/EplStudio/releases/latest) · [Bucket Scoop](https://github.com/sfgzs/scoop-bucket) · [Panduan instalasi](https://ssbi.cn/guide.html#id)

<p align="center">
  <img src="docs/images/ui-id.png" alt="Jendela utama EplStudio dalam Bahasa Indonesia" width="920">
</p>

> Repositori ini hanya menerbitkan **paket pembaruan dan pemasang yang siap dijalankan** — bukan kode sumber.
>
> [中文](README.md) · [English](README.en.md)

---

## Apa ini

EplStudio adalah IDE untuk **otomasi industri dan pembuatan alat desktop**. Keputusan desainnya disengaja:

- **Kata kunci berbahasa Mandarin, tanpa perlu menguasai framework** — bahasa EPL memakai penanda Mandarin, antarmuka disusun dengan seret-lepas, build dan paket cukup sekali klik.
- **Terhubung langsung ke perangkat lapangan** — Modbus, Siemens S7, OPC UA, MQTT, EtherNet/IP, serial, CAN, dan lainnya tersedia sebagai komponen; cukup isi parameter di panel properti.
- **Menghasilkan biner Windows sungguhan** — EPL ditranspilasi ke C# lalu dikompilasi Roslyn, menghasilkan EXE/DLL yang dapat didistribusikan, dipasang, dan diperbarui otomatis.

Ini **bukan** alat low-code berbasis browser: desainer, debugger, dan host kompilator berjalan lokal dan bekerja offline.

## Mulai cepat

**Unduhan langsung v0.5.0:** [Pemasang Windows (EXE)](https://github.com/sfgzs/EplStudio/releases/download/v0.5.0/EplStudio-Setup-0.5.0.exe) · [Versi portabel Windows (ZIP)](https://github.com/sfgzs/EplStudio/releases/download/v0.5.0/EplStudio-0.5.0-win-x64.zip). Lihat [rilis stabil terbaru](https://github.com/sfgzs/EplStudio/releases/latest) untuk pembaruan.

| Cara | Langkah |
| --- | --- |
| **Pemasang (disarankan)** | Unduh `EplStudio-Setup-x.y.z.exe` → jalankan → setujui lisensi → pilih folder → selesai. Tanpa hak admin; pintasan desktop dan entri uninstall dibuat otomatis |
| **Portabel** | Unduh `EplStudio-x.y.z-win-x64.zip` → **ekstrak seluruh arsip** → jalankan `EplStudio.App.exe` |
| **Pembaruan otomatis** | Di aplikasi: Bantuan → Periksa pembaruan → Unduh dan pasang; berkas diganti setelah keluar lalu aplikasi dijalankan ulang |
| **Persyaratan** | Windows 10 / 11 (x64); runtime .NET sudah disertakan |

Folder pemasangan bawaan: `%LOCALAPPDATA%\Programs\EplStudio`.


### Instalasi melalui bucket Scoop dari penerbit

Jika [Scoop](https://scoop.sh/) dan Git sudah terpasang, jalankan di Windows PowerShell:

```powershell
scoop bucket add eplstudio https://github.com/sfgzs/scoop-bucket
scoop install eplstudio/eplstudio
```

Jalankan `scoop update` dan `scoop update eplstudio` untuk memperbarui, atau `scoop uninstall eplstudio` untuk menghapus aplikasi. Simpan proyek pribadi di luar folder instalasi. Bucket ini dikelola oleh penerbit, bukan bucket komunitas Extras. v0.5.0 telah lulus [uji instalasi dari bucket publik, peluncuran dan penghapusan](https://github.com/sfgzs/scoop-bucket/actions/runs/51868819351).

Pemasang saat ini belum ditandatangani. Verifikasi sumber resmi dan SHA-256, tetap aktifkan perlindungan Windows, dan hubungi dukungan jika Windows menampilkan peringatan keamanan.

## Bahasa antarmuka

Ubah di **Bantuan → Bahasa** antara **简体中文 / English / Bahasa Indonesia** — langsung, tanpa memulai ulang:

<p align="center">
  <img src="docs/images/ui-zh.png" alt="中文界面" width="440">
  <img src="docs/images/ui-en.png" alt="English UI" width="440">
</p>

- Judul jendela, menu, toolbar, panel, tombol, dan tooltip diterjemahkan saat itu juga; pilihan disimpan.
- Kamus ada di `Localization/ui-texts.tsv` (teks Mandarin / Inggris / Indonesia, satu baris per teks). Teks yang belum diterjemahkan tetap Mandarin — tidak pernah kosong atau rusak.
- Nama proyek dan teks kontrol adalah konten pengguna dan tidak diterjemahkan.

## Kemampuan

| Bidang | Rincian |
| --- | --- |
| **Tiga bahasa, satu proyek** | EPL (skrip Mandarin), C#, dan C++ berdampingan; EPL ditranspilasi ke C# lalu dikompilasi |
| **Desainer visual** | Multi-formulir, seret-lepas, panel properti, pohon objek, pratinjau langsung, perataan/distribusi |
| **Kontrol bisnis** | Grid, pohon, grafik, kurva tren, alarm, resep, timer, pemantau berkas, tabel/view basis data |
| **Komunikasi industri** | Modbus TCP/RTU/UDP, Siemens S7, OPC UA, MQTT, EtherNet/IP (CIP), serial, TCP/UDP, WebSocket, CAN, FTP, proksi HTTP |
| **Debug** | Titik henti, langkah masuk/lewati/keluar, tumpukan panggilan, pantauan variabel, log eksekusi, saran perbaikan galat |
| **Paket** | EXE / DLL / konsol / aplikasi web ASP.NET Core sekali klik; pembaruan mandiri bawaan |
| **Bantuan AI** | Asisten kode AI dan desainer formulir AI: DeepSeek, Tongyi, Zhipu, Kimi, OpenRouter, Ollama lokal, atau API kompatibel OpenAI. Kunci dienkripsi DPAPI secara lokal |
| **Contoh pembelajaran** | **112** proyek contoh, dari dasar bahasa hingga dasbor industri, multi-formulir, dan lab protokol |

Parameter komunikasi juga dapat diatur dari kode (kode diutamakan daripada panel properti):

```epl
PLC.地址 = "127.0.0.1";
PLC.端口 = 44818;
PLC.超时 = 3000;

如果 PLC.连接() 则
    输出("已连接：" + PLC.读取("D100"))
结束如果
```

## Pembaruan

Buka **Bantuan → Periksa pembaruan**: aplikasi mengunduh dan memasang versi baru untuk Anda, proyek dan pengaturan tetap tersimpan.

Versi mengikuti semantic versioning (mis. `0.2.0`), dan setiap judul rilis menyertakan tanggal terbit sehingga mudah melihat versi mana yang lebih baru.

## Lisensi

Gratis untuk penggunaan pribadi dan komersial; **perangkat lunak yang Anda buat adalah milik Anda**. Rekayasa balik, menjual ulang alat ini, atau menghapus pemberitahuan hak cipta tidak diizinkan. Disediakan "apa adanya" tanpa jaminan.

- Teks lengkap: `LICENSE.txt`
- Pemberitahuan pihak ketiga: `THIRD-PARTY-NOTICES.txt`

## Masukan

Lihat [pusat dukungan](https://ssbi.cn/support.html#id), atau buka [issue](https://github.com/sfgzs/EplStudio/issues) dengan **versi, langkah, gejala, tangkapan layar/log**. Menu “Bantuan → Buat paket diagnostik” mengekspor log yang sudah disamarkan.
