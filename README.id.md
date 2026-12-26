# EplStudio

**Alat pengembangan desktop visual dengan skrip berbahasa Mandarin** — tulis skrip dalam bahasa Mandarin, seret kontrol untuk membangun antarmuka, dan kompilasi menjadi aplikasi Windows sekali klik.

[![Rilis terbaru](https://img.shields.io/github/v/release/sfgzs/ElpStudio?label=terbaru&color=%232563eb)](https://github.com/sfgzs/ElpStudio/releases/latest)
[![Unduhan](https://img.shields.io/github/downloads/sfgzs/ElpStudio/total?label=unduhan&color=%2316a34a)](https://github.com/sfgzs/ElpStudio/releases)
[![Platform](https://img.shields.io/badge/Windows-10%20%2F%2011%20x64-0078d4)](#unduh-dan-instal)
[![Bahasa antarmuka](https://img.shields.io/badge/bahasa-%E4%B8%AD%E6%96%87%20%C2%B7%20English%20%C2%B7%20Bahasa-16a34a)](#bahasa-antarmuka)
[![Toolbox](https://img.shields.io/badge/toolbox-73%20jenis%20kontrol-7c3aed)](#kemampuan)
[![Contoh](https://img.shields.io/badge/contoh-123%20proyek-f97316)](#contoh-pembelajaran-123)
[![Lisensi](https://img.shields.io/badge/lisensi-gratis%20untuk%20pribadi%20%26%20komersial-eab308)](#lisensi)

[Situs resmi (Bahasa Indonesia)](https://ssbi.cn/id.html) · [Rilis terbaru](https://github.com/sfgzs/ElpStudio/releases/latest) · [Catatan perubahan](CHANGELOG.md) · [Bucket Scoop](https://github.com/sfgzs/scoop-bucket) · [Panduan instalasi](https://ssbi.cn/guide.html#id)

<p align="center">
  <img src="docs/images/ui-id.png" alt="Jendela utama EplStudio dalam Bahasa Indonesia" width="920">
</p>

> Repositori ini hanya menerbitkan **pemasang dan paket pembaruan yang siap dijalankan** — bukan kode sumber.
>
> [中文](README.md) · [English](README.en.md)

---

## Daftar isi

| Bagian | Isi |
| --- | --- |
| [Apa ini](#apa-ini) | Posisi, pilihan desain, beda dengan low-code berbasis web |
| [Unduh dan instal](#unduh-dan-instal) | Tautan rilis terkini, pemasang / portabel / Scoop, SHA-256 |
| [Antarmuka](#antarmuka) | Tata letak empat panel, ganti bahasa langsung, desainer |
| [Kemampuan](#kemampuan) | Bahasa, kontrol, protokol industri, debug, paket, dua backend |
| [Asisten AI](#asisten-ai) | 65 alat, desain formulir AI, mengubah/membangun/menerbitkan |
| [Contoh pembelajaran (123)](#contoh-pembelajaran-123) | Contoh siap jalan per bidang |
| [Pembaruan](#pembaruan) | Pembaruan mandiri dan aturan versi |
| [Lisensi](#lisensi) | Ketentuan dan pemberitahuan pihak ketiga |
| [FAQ](#faq) | SmartScreen, versi portabel, koneksi perangkat |
| [Masukan](#masukan) | Pusat dukungan dan templat issue |

## Apa ini

EplStudio adalah IDE untuk **otomasi industri dan pembuatan alat desktop**. Keputusan desainnya disengaja:

- **Kata kunci berbahasa Mandarin, tanpa perlu menguasai framework** — bahasa EPL memakai penanda Mandarin, antarmuka disusun dengan seret-lepas, build dan paket cukup sekali klik.
- **Terhubung langsung ke perangkat lapangan** — Modbus, Siemens S7, OPC UA, MQTT, EtherNet/IP, serial, CAN, dan lainnya tersedia sebagai komponen; cukup isi parameter di panel properti.
- **Menghasilkan biner Windows sungguhan** — EPL ditranspilasi ke C# lalu dikompilasi Roslyn, menghasilkan EXE/DLL yang dapat didistribusikan, dipasang, dan diperbarui otomatis.

Ini **bukan** alat low-code berbasis browser: desainer, debugger, dan host kompilator berjalan lokal dan bekerja offline.

| Yang Anda dapat | Bukan |
| --- | --- |
| EXE / DLL / aplikasi konsol / aplikasi web ASP.NET Core mandiri | Berkas konfigurasi yang hanya terbuka di runtime atau browser tertentu |
| 73 jenis kontrol yang bisa diseret dengan pengikatan event berbahasa Mandarin | Templat formulir yang kaku |
| Titik henti, langkah per baris, pantauan variabel, saran perbaikan galat | Hanya pesan “skrip gagal” |
| Pembaruan mandiri plus pemasang, portabel, Scoop, dan MSIX | Pengguna harus mencari versi baru sendiri |

## Unduh dan instal

**Rilis saat ini: v0.5.3 (2026-12-26)**

| Berkas | Ukuran | Tautan langsung |
| --- | --- | --- |
| **Pemasang (disarankan)** `EplStudio-Setup-0.5.3.exe` | 356,1 MB | [Unduh](https://github.com/sfgzs/ElpStudio/releases/download/v0.5.3/EplStudio-Setup-0.5.3.exe) |
| **Portabel** `EplStudio-0.5.3-win-x64.zip` | 347,9 MB | [Unduh](https://github.com/sfgzs/ElpStudio/releases/download/v0.5.3/EplStudio-0.5.3-win-x64.zip) |

SHA-256 (periksa dengan `Get-FileHash .\EplStudio-Setup-0.5.3.exe -Algorithm SHA256`):

```
EplStudio-Setup-0.5.3.exe        8f1b22d01eb78dbbae64444ee1171aca62f1f6b05090cdb15993b7f6d927b69d
EplStudio-0.5.3-win-x64.zip      29b40756978b02e5c89c250ae0db103ebacbde4af5ccb330d3d33d37f86a2438
```

> Paket memuat runtime .NET, host kompilator, seluruh 73 implementasi kontrol, 123 contoh, serta templat pemasang distribusi untuk x64 / x86 / arm64 — itu sebabnya ukurannya besar. Setelah terpasang tidak ada unduhan lain.

| Cara | Langkah |
| --- | --- |
| **Pemasang (disarankan)** | Unduh `EplStudio-Setup-x.y.z.exe` → jalankan → setujui lisensi → pilih folder → selesai. Tanpa hak admin; pintasan desktop dan entri uninstall dibuat otomatis |
| **Portabel** | Unduh `EplStudio-x.y.z-win-x64.zip` → **ekstrak seluruh arsip** → jalankan `EplStudio.App.exe` |
| **Pembaruan otomatis** | Di aplikasi: Bantuan → Periksa pembaruan → Unduh dan pasang; berkas diganti setelah keluar lalu aplikasi dijalankan ulang |
| **Persyaratan** | Windows 10 / 11 (x64); runtime .NET sudah disertakan |

Folder pemasangan bawaan: `%LOCALAPPDATA%\Programs\EplStudio`. Versi lama dan pra-rilis ada di [Releases](https://github.com/sfgzs/ElpStudio/releases).

### Instalasi melalui bucket Scoop dari penerbit

Jika [Scoop](https://scoop.sh/) dan Git sudah terpasang, jalankan di Windows PowerShell:

```powershell
scoop bucket add eplstudio https://github.com/sfgzs/scoop-bucket
scoop install eplstudio/eplstudio
```

Jalankan `scoop update` dan `scoop update eplstudio` untuk memperbarui, atau `scoop uninstall eplstudio` untuk menghapus aplikasi. Simpan proyek pribadi di luar folder instalasi. Bucket ini dikelola oleh penerbit, bukan bucket komunitas Extras. v0.5.0 telah lulus [uji instalasi dari bucket publik, peluncuran dan penghapusan](https://github.com/sfgzs/scoop-bucket/actions/runs/51868819351).

Pemasang saat ini belum ditandatangani. Verifikasi sumber resmi dan SHA-256 di atas, tetap aktifkan perlindungan Windows, dan hubungi dukungan jika Windows menampilkan peringatan keamanan.

## Antarmuka

Empat panel secara bawaan; setiap panel dapat di-dock, mengambang, atau disembunyikan, dan tata letaknya dapat disimpan:

| Area | Fungsi |
| --- | --- |
| Kiri | Pohon **Proyek** (sumber, formulir, aset, referensi), **aset**, **toolbox** (73 jenis kontrol per kategori) |
| Tengah | **Desainer visual**: seret kontrol, ubah properti, pratinjau langsung; tab berpindah antara halaman kode dan halaman formulir |
| Kanan | **Properti** (pencarian, kategori, event) dan **struktur dokumen** (pohon kontrol) |
| Bawah | **Keluaran / konsol / daftar galat / petunjuk**; klik ganda diagnostik untuk melompat ke baris |

Komponen non-visual (timer, klien komunikasi, koneksi basis data) berada di baki bawah kanvas. Menu klik kanan tersedia di editor, pohon proyek, tab kode, dan kanvas desain; menutup halaman yang belum disimpan menanyakan simpan / buang / batal.

### Bahasa antarmuka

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
| **Desainer visual** | Multi-formulir, seret-lepas, panel properti, pohon objek, pratinjau langsung, perataan/distribusi; kanvas hingga 4000×4000 dengan zoom 200% |
| **Toolbox 73 jenis kontrol** | Grid, pohon, daftar, grafik, kurva tren, daftar alarm, gauge, barcode/QR, spinner angka, pemilih tanggal, kontainer tata letak, menu/toolbar/status bar, gambar dan media, tabel/view basis data (76 pendaftaran termasuk varian SQLite / MySQL) |
| **Komunikasi industri** | Modbus TCP/RTU/UDP, Siemens S7, OPC UA, Omron FINS, MQTT, EtherNet/IP (CIP), serial, TCP/UDP, WebSocket, CAN, FTP, proksi HTTP |
| **Debug** | Titik henti, langkah masuk/lewati/keluar, tumpukan panggilan, pantauan variabel, log eksekusi, saran perbaikan galat |
| **Paket** | EXE / DLL / konsol / aplikasi web ASP.NET Core sekali klik, plus pemasang (MSI / Setup) dan paket pembaruan; pembaruan mandiri bawaan |
| **Dua backend** | Bawaan .NET WPF; backend Rust opsional yang mengompilasi EXE native lewat rustc (jembatan string, tanggal, SQLite, kurva tren, daftar alarm sudah tersambung) |
| **Bantuan AI** | Asisten kode AI dan desainer formulir AI dengan 65 alat yang mengubah properti kontrol, membangun tata letak bersarang, menjalankan build dan menerbitkan (lihat di bawah) |
| **Contoh pembelajaran** | **123** proyek contoh, dari dasar bahasa hingga dasbor industri, multi-formulir, dan lab protokol |

Parameter komunikasi juga dapat diatur dari kode (kode diutamakan daripada panel properti):

```epl
PLC.地址 = "127.0.0.1";
PLC.端口 = 44818;
PLC.超时 = 3000;

如果 PLC.连接() 则
    输出("已连接：" + PLC.读取("D100"))
结束如果
```

Properti kontrol juga dua bahasa; yang bisa diubah di desainer bisa dibaca/ditulis dari kode, sedangkan properti hanya-baca ditolak saat kompilasi:

```epl
编辑框.文本 = "就绪";
按钮.X = 120;
按钮.Tab顺序 = 3;
按钮.启用 = 假;

// Daftar alarm: tag, pesan, level, nilai, batas, satuan, waktu
长整数 编号 = 报警列表.新增报警("DT-01.TEMP.HI", "温度超限", 3, 82.4, 80, "°C", "");
输出("Alarm #" + 编号 + ", belum dikonfirmasi: " + 报警列表.未确认数);
```

## Asisten AI

Buka lewat **Tampilan → Asisten AI** dan sambungkan DeepSeek, Tongyi, Zhipu, Kimi, OpenRouter, Ollama lokal, atau API kompatibel OpenAI apa pun. Kunci dienkripsi DPAPI secara lokal dan tidak ikut proyek. Ini bukan sekadar kotak obrolan:

- **65 alat mengendalikan IDE**: membaca proyek dan sumber, mengubah editor, memasang titik henti, melipat atau merapikan teks, build massal, menerbitkan, memeriksa pembaruan, mengatur tata letak jendela dan konektor.
- **Desain formulir AI**: menghasilkan kontrol dan tata letak bersarang (Grid / StackPanel / DockPanel / WrapPanel / UniformGrid / Canvas / Border / GroupBox / Expander / ScrollViewer / Viewbox / Frame) dengan validasi induk, indeks tab, dan siklus hierarki.
- **Komponen industri dapat dikonfigurasi**: CIP, OPC UA, TCP, serial, CAN, Modbus, FINS, MQTT, WebSocket, timer, pemantau berkas, dan koneksi basis data — termasuk endpoint dan event; kredensial basis data tidak pernah dikirim ke model.
- **Mode akses**: akses penuh / konfirmasi setiap penulisan / hanya-baca / hanya-jawab, sehingga setiap aksi tulis terlihat di transkrip.

## Contoh pembelajaran (123)

Buka lewat **Bantuan → Contoh pembelajaran**; semuanya berjalan offline:

| Bidang | Contoh |
| --- | --- |
| Dasar bahasa | Pelajaran EPL, lab numerik/string/tanggal, penanganan eksepsi, workbench regex, koleksi dan kamus |
| Desain antarmuka | Kirim nilai antar formulir, tata letak kontainer, kontrol pilihan dan input, Frame/Viewbox/Canvas, tur properti kontrol |
| Komunikasi industri | Loopback dan parsing frame Modbus, baca-tulis S7 / OPC UA, workbench MQTT, WebSocket koneksi panjang, CAN, EtherNet/IP |
| Data dan bisnis | Buku besar SQLite dengan paging, penelusuran alarm, OEE dan Andon, kartu kendali SPC, penelusuran batch resep, pemantauan energi |
| Rekayasa | Manajemen pembaruan dan versi, pemakaian NuGet, tes dan diagnostik, arsitektur berlapis, pipeline rilis |
| Jalur C# | Sintaks modern, async lanjutan, migrasi EF Core, API ASP.NET Core lokal, perbandingan MVVM |

## Pembaruan

Buka **Bantuan → Periksa pembaruan**: aplikasi mengunduh dan memasang versi baru untuk Anda, proyek dan pengaturan tetap tersimpan.

Versi mengikuti semantic versioning (mis. `0.5.3`); pra-rilis memakai akhiran seperti `-beta.1` dan tidak didorong secara bawaan. Setiap judul rilis menyertakan tanggal terbit. Riwayat lengkap di [CHANGELOG.md](CHANGELOG.md).

## Lisensi

Gratis untuk penggunaan pribadi dan komersial; **perangkat lunak yang Anda buat adalah milik Anda**. Rekayasa balik, menjual ulang alat ini, atau menghapus pemberitahuan hak cipta tidak diizinkan. Disediakan "apa adanya" tanpa jaminan.

Hak cipta (C) 2026 penulis EplStudio (https://github.com/sfgzs). Seluruh hak dilindungi.

- Teks lengkap: [LICENSE.txt](LICENSE.txt)
- Pemberitahuan pihak ketiga: `THIRD-PARTY-NOTICES.txt`

## FAQ

**Windows menampilkan “Windows melindungi PC Anda”.**
Pemasang saat ini belum ditandatangani sehingga SmartScreen dapat memperingatkan. Verifikasi sumber resmi dan SHA-256 di atas, biarkan perlindungan Windows aktif, dan hentikan jika muncul peringatan keamanan — [pusat dukungan](https://ssbi.cn/support.html#id) siap membantu.

**Versi portabel tidak mau jalan / melaporkan berkas hilang.**
Ekstrak seluruh zip ke satu folder; menyalin hanya `EplStudio.App.exe` akan meninggalkan runtime, host kompilator, dan contoh.

**“Sudah versi terbaru” tetapi saya ingin versi lebih baru.**
Unduh pemasang terbaru dari [Releases](https://github.com/sfgzs/ElpStudio/releases) dan pasang di atas versi lama — proyek dan pengaturan tetap ada.

**Tidak bisa terhubung ke perangkat.**
Uji jalur dengan contoh bawaan: “Modbus multi-transport test bench” untuk Modbus, contoh terkait untuk S7 / OPC UA. Periksa alamat, port, station / NodeId, dan firewall. Penulisan dimatikan secara bawaan dan harus diaktifkan setelah perangkat dipastikan aman.

**Bisakah membangun aplikasi web atau konsol?**
Bisa. Proyek yang sama dapat menargetkan desktop Windows (EXE), pustaka (DLL), konsol, dan aplikasi web ASP.NET Core; backend Rust untuk program native satu berkas.

## Masukan

Lihat [pusat dukungan](https://ssbi.cn/support.html#id), atau buka [issue](https://github.com/sfgzs/ElpStudio/issues) dengan **versi, langkah, gejala, tangkapan layar/log**. Menu “Bantuan → Buat paket diagnostik” mengekspor log yang sudah disamarkan.

- Unduhan: [Releases](https://github.com/sfgzs/ElpStudio/releases)
- Catatan perubahan: [CHANGELOG.md](CHANGELOG.md)
- Panduan instalasi: [ssbi.cn/guide.html](https://ssbi.cn/guide.html#id)
