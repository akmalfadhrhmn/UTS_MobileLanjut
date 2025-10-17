import 'package:flutter/material.dart';
import 'register_page.dart';
import 'dashboard_page.dart';

// ============================================
// CLASS UTAMA - LoginPage (StatefulWidget)
// ============================================
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

// ============================================
// STATE CLASS - Mengelola kondisi LoginPage
// ============================================
class _LoginPageState extends State<LoginPage> {
  // Key untuk validasi form (cek apakah input valid)
  final _formKey = GlobalKey<FormState>();

  // Controller untuk mengelola input email (bisa ambil & set value)
  final _emailController = TextEditingController();

  // Controller untuk mengelola input password
  final _passwordController = TextEditingController();

  // Boolean untuk show/hide password (true = tersembunyi)
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ==========================================
  // FUNGSI LOGIN
  // Dipanggil saat tombol "Masuk" ditekan
  // ==========================================
  void _login() {
    // Validasi form: cek apakah semua input valid
    if (_formKey.currentState!.validate()) {
      // Jika valid, navigasi ke dashboard
      // pushReplacement = ganti halaman & hapus login dari stack
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => DashboardPage(
            // Ambil username dari email sebelum @
            // Contoh: budi@gmail.com → ambil "budi"
            userName: _emailController.text.split('@')[0],
          ),
        ),
      );
    }
  }

  // ==========================================
  // WIDGET BUILDER - Membuat Text Field
  // Widget reusable untuk input field
  // Bisa dipakai untuk email dan password
  // ==========================================
  Widget _buildTextField({
    required TextEditingController controller, // Controller untuk input
    required String label, // Label (Email/Password)
    required String iconPath, // Path icon (assets/images/...)
    bool isPassword = false, // Apakah input password?
    String? Function(String?)? validator, // Fungsi validasi
  }) {
    return TextFormField(
      // Controller untuk mengelola nilai input
      controller: controller,

      // Sembunyikan text jika password & _obscurePassword = true
      obscureText: isPassword ? _obscurePassword : false,

      // Tipe keyboard: email keyboard jika label = 'Email'
      keyboardType: label == 'Email' ? TextInputType.emailAddress : null,

      // ==================
      // DEKORASI INPUT
      // ==================
      decoration: InputDecoration(
        // Text label di atas input
        labelText: label,

        // Icon di sebelah kiri input
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset(iconPath, width: 24, height: 24),
        ),

        // Icon di sebelah kanan (hanya untuk password)
        suffixIcon: isPassword
            ? IconButton(
                // Icon mata: tutup/buka
                icon: Image.asset(
                  _obscurePassword
                      ? 'assets/images/visibility_off.png' // Mata tertutup
                      : 'assets/images/visibility.png', // Mata terbuka
                  width: 24,
                  height: 24,
                ),
                // Saat diklik, toggle show/hide password
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              )
            : null,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),

        // Border saat input tidak fokus (warna abu-abu)
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),

        // Border saat input fokus/diklik (warna biru, lebih tebal)
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blue.shade700, width: 2),
        ),
      ),

      // Fungsi validasi (cek input valid atau tidak)
      validator: validator,
    );
  }

  // ==========================================
  // BUILD METHOD - Membangun UI
  // Method utama untuk menampilkan widget
  // ==========================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Body utama
      body: SafeArea(
        // SafeArea: hindari notch/status bar HP
        child: SingleChildScrollView(
          // Bisa di-scroll jika keyboard muncul
          padding: const EdgeInsets.all(24.0),

          // Form widget untuk validasi input
          child: Form(
            key: _formKey,
            // Column: susun widget secara vertikal
            child: Column(
              // Ratakan widget ke kiri-kanan (stretch)
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 60),

                // ==================
                // LOGO APLIKASI
                // ==================
                Center(
                  child: Image.asset(
                    'assets/images/logo.png',
                    width: 100,
                    height: 100,
                  ),
                ),
                const SizedBox(height: 30),

                // ==================
                // HEADER TEXT
                // ==================
                const Text(
                  'Selamat Datang!',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),

                // Sub-header text (warna abu-abu)
                Text(
                  'Masuk untuk melanjutkan',
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // ==================
                // INPUT EMAIL
                // ==================
                _buildTextField(
                  controller: _emailController,
                  label: 'Email',
                  iconPath: 'assets/images/email.png',
                  // Validator: fungsi untuk validasi input
                  validator: (value) {
                    // Cek apakah email kosong
                    if (value == null || value.isEmpty)
                      return 'Email tidak boleh kosong';
                    // Cek apakah email valid (ada karakter @)
                    if (!value.contains('@')) return 'Email tidak valid';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // ==================
                // INPUT PASSWORD
                // ==================
                _buildTextField(
                  controller: _passwordController,
                  label: 'Password',
                  iconPath: 'assets/images/lock.png',
                  isPassword: true, // Tandai sebagai password field
                  // Validator password
                  validator: (value) {
                    // Cek apakah password kosong
                    if (value == null || value.isEmpty)
                      return 'Password tidak boleh kosong';
                    // Cek panjang password minimal 6 karakter
                    if (value.length < 6) return 'Password minimal 6 karakter';
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // ==================
                // TOMBOL LUPA PASSWORD
                // ==================
                Align(
                  alignment: Alignment.centerRight, // Rata kanan
                  child: TextButton(
                    onPressed: () {
                      // Tampilkan snackbar (notifikasi di bawah layar)
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Fitur lupa password')),
                      );
                    },
                    child: Text(
                      'Lupa Password?',
                      style: TextStyle(
                        color: Colors.blue.shade700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // ==================
                // TOMBOL LOGIN
                // ==================
                ElevatedButton(
                  onPressed: _login, // Panggil fungsi _login saat diklik
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.blue.shade700, // Warna background biru
                    foregroundColor: Colors.white, // Warna text putih
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        12,
                      ), // Sudut melengkung
                    ),
                  ),
                  child: const Text(
                    'Masuk',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 24),

                // ==================
                // DIVIDER (Garis pembatas dengan text "atau")
                // ==================
                Row(
                  children: [
                    // Garis kiri (expanded = ambil ruang tersisa)
                    Expanded(child: Divider(color: Colors.grey.shade300)),
                    // Text "atau" di tengah
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'atau',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ),
                    // Garis kanan
                    Expanded(child: Divider(color: Colors.grey.shade300)),
                  ],
                ),
                const SizedBox(height: 24),

                // ==================
                // TOMBOL DAFTAR
                // ==================
                OutlinedButton(
                  onPressed: () {
                    // Navigasi ke halaman register
                    // push = tambah halaman baru (bisa back)
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RegisterPage(),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.blue.shade700, // Warna text biru
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: BorderSide(
                      color: Colors.blue.shade700, // Warna border biru
                      width: 2, // Ketebalan border
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Daftar Akun Baru',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
