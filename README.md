# Screenshot Aplikasi
## halaman login
<img src="skrinsut/login.png" height="600px"><br>

## halaman register
<img src="skrinsut/register.png" height="600px"><br>

## halaman home
<img src="skrinsut/home.png" height="600px">
<img src="skrinsut/pemasukan.png" height="600px">
<img src="skrinsut/pengeluaran.png" height="600px">
<img src="skrinsut/home2.png" height="600px"><br>

## halaman about
<img src="skrinsut/about.png" height="600px"><br>

## sidemenu
<img src="skrinsut/sidebar.png" height="600px"><br>


# Cara Kerja Aplikasi Flutter dengan Routing dan Local Storage

## Cara Kerja Routing
Routing dalam aplikasi ini diimplementasikan menggunakan `Navigator` dari Flutter. Setiap halaman adalah sebuah widget yang dapat dinavigasi menggunakan `MaterialPageRoute`. Berikut adalah alur routing utama:

1. **Entry Point**: Aplikasi dimulai dari `main.dart`, di mana `MaterialApp` diatur dengan `home: const LoginPage()`. Ini berarti halaman pertama yang ditampilkan adalah halaman login.
2. **Navigasi dari Login ke Register**: Pada halaman login, ada tombol "Register" yang menggunakan `Navigator.push` untuk berpindah ke `RegisterPage`.
3. **Navigasi dari Login ke Home**: Setelah login berhasil, aplikasi menggunakan `Navigator.push` untuk berpindah ke `HomePage`.
4. **Navigasi dari Home ke About**: Melalui drawer (sidemenu), pengguna dapat menekan "About Me" untuk berpindah ke `AboutPage` menggunakan `Navigator.push`.
5. **Logout**: Pada halaman home, tombol logout menggunakan `Navigator.pushAndRemoveUntil` untuk kembali ke `LoginPage` dan menghapus semua route sebelumnya, sehingga pengguna tidak bisa kembali dengan tombol back.

Routing ini memungkinkan perpindahan halaman yang mulus dan terstruktur, dengan setiap halaman memiliki AppBar dan body yang sesuai.

## Cara Kerja Local Storage
Aplikasi menggunakan paket `shared_preferences` untuk menyimpan data secara lokal. Data disimpan dalam bentuk key-value pairs dan dapat bertahan meskipun aplikasi ditutup. Berikut adalah penggunaan local storage di aplikasi:

1. **Pada Register Page**:
   - Fungsi `_saveCredentials()` menyimpan username, password, name, dan email ke SharedPreferences menggunakan `prefs.setString()`.
   - Data ini digunakan untuk validasi login di kemudian hari.

2. **Pada Login Page**:
   - Saat login, aplikasi mengambil stored username dan password dari SharedPreferences menggunakan `prefs.getString()`.
   - Jika cocok dengan input pengguna atau menggunakan akun admin default ('admin'/'admin'), login berhasil dan username disimpan ulang.
   - Saldo diinisialisasi ke 0 jika belum ada.

3. **Pada Home Page**:
   - `_loadUsername()` memuat username dan saldo dari SharedPreferences saat halaman dibuat.
   - `_setBalance()` menyimpan saldo awal ke SharedPreferences.
   - Pada dialog pemasukan dan pengeluaran, saldo diperbarui dan disimpan ke SharedPreferences.
   - Saat logout, semua data dihapus dengan `prefs.clear()`.

4. **Pada About Page**:
   - `_loadPersonalData()` memuat name dan email dari SharedPreferences untuk ditampilkan.

Local storage ini memastikan data pengguna tersimpan secara persist dan dapat diakses di seluruh aplikasi.

## Penjelasan Setiap Halaman

### 1. Login Page (`login_page.dart`)
- **Fungsi**: Halaman untuk autentikasi pengguna.
- **Komponen Utama**:
  - TextField untuk username dan password.
  - Tombol "Login" yang memvalidasi input dengan data di SharedPreferences atau akun admin.
  - Tombol "Register" untuk navigasi ke halaman register.
- **Validasi**: Jika username dan password cocok, navigasi ke HomePage; jika tidak, tampilkan dialog error.
- **UI**: Menggunakan gradient pink dan tema yang konsisten.

### 2. Register Page (`register_page.dart`)
- **Fungsi**: Halaman untuk pendaftaran pengguna baru.
- **Komponen Utama**:
  - TextField untuk username, password, konfirmasi password, name, dan email.
  - Tombol "Register" yang menyimpan data ke SharedPreferences jika password dan konfirmasi cocok.
- **Validasi**: Periksa kesamaan password; jika berhasil, tampilkan dialog sukses dan kembali ke login.
- **UI**: Gradient background dan tema pink.

### 3. Home Page (`home_page.dart`)
- **Fungsi**: Dashboard utama untuk mengelola saldo, pemasukan, dan pengeluaran.
- **Komponen Utama**:
  - Jika saldo == 0: Halaman set saldo awal dengan TextField dan tombol "Set Saldo".
  - Jika saldo != 0: Tampilan greeting, saldo saat ini, tombol "Pemasukan" dan "Pengeluaran", serta ikon logout.
  - Drawer dengan Sidemenu untuk navigasi.
- **Logika**:
  - Dialog untuk menambah pemasukan/pengeluaran dengan TextField untuk nama dan jumlah.
  - Saldo diperbarui secara real-time dan disimpan ke SharedPreferences.
- **UI**: Gradient pink, AppBar dengan gradient, dan tombol elevated.

### 4. About Page (`about_page.dart`)
- **Fungsi**: Menampilkan informasi pribadi pengguna.
- **Komponen Utama**:
  - Card yang menampilkan name dan email dari SharedPreferences.
  - Drawer dengan Sidemenu.
- **UI**: Gradient background dan tema pink.

### 5. Sidemenu (`sidemenu.dart`)
- **Fungsi**: Drawer untuk navigasi samping.
- **Komponen Utama**:
  - DrawerHeader dengan judul "Sidemenu".
  - ListTile untuk "Home" dan "About Me" yang menggunakan `Navigator.push` untuk navigasi.
- **UI**: Gradient background.

## Alur Aplikasi
1. Pengguna membuka aplikasi → Login Page.
2. Jika belum punya akun, pilih "Register" → Register Page → Simpan data → Kembali ke Login.
3. Login berhasil → Home Page.
4. Jika saldo 0, set saldo awal.
5. Kelola pemasukan/pengeluaran melalui dialog.
6. Akses About Page via drawer.
7. Logout → Kembali ke Login, data dihapus.

Aplikasi ini dirancang dengan UI yang menarik menggunakan gradient pink, dan fokus pada fungsionalitas routing dan penyimpanan data lokal untuk pengalaman pengguna yang sederhana dan efisien.
