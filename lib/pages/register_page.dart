import 'package:flutter/material.dart';
import 'dashboard_page.dart';

// ============================================
// CLASS UTAMA - RegisterPage (StatefulWidget)
// Widget untuk halaman registrasi akun baru
// ============================================
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

// ============================================
// STATE CLASS - Mengelola kondisi RegisterPage
// ============================================
class _RegisterPageState extends State<RegisterPage> {
  // ==================
  // VARIABEL GLOBAL
  // ==================

  // Key untuk validasi form
  final _formKey = GlobalKey<FormState>();

  // Controller untuk 5 input field
  final _nameController = TextEditingController(); // Nama lengkap
  final _emailController = TextEditingController(); // Email
  final _phoneController = TextEditingController(); // Nomor telepon
  final _passwordController = TextEditingController(); // Password
  final _confirmPasswordController =
      TextEditingController(); // Konfirmasi password

  // Boolean untuk show/hide password
  bool _obscurePassword = true; // Untuk password utama
  bool _obscureConfirmPassword = true; // Untuk konfirmasi password

  // Boolean untuk checkbox syarat & ketentuan
  bool _agreeToTerms = false;

  // ==========================================
  // DISPOSE METHOD - Pembersihan Memory
  // Hapus semua controller saat widget dihancurkan
  // ==========================================
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // ==========================================
  // FUNGSI REGISTER
  // Dipanggil saat tombol "Daftar" ditekan
  // ==========================================
  void _register() {
    // Validasi form: return jika tidak valid
    if (!_formKey.currentState!.validate()) return;

    // Cek apakah checkbox syarat & ketentuan sudah dicentang
    if (!_agreeToTerms) {
      // Tampilkan snackbar merah jika belum dicentang
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Anda harus menyetujui syarat dan ketentuan'),
          backgroundColor: Colors.red, // Background merah = error
        ),
      );
      return; // Stop eksekusi
    }

    // Jika semua valid, navigasi ke dashboard
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => DashboardPage(
          userName:
              _nameController.text, // Kirim nama lengkap (bukan dari email)
        ),
      ),
    );
  }

  // ==========================================
  // WIDGET BUILDER - Membuat Text Field
  // Reusable widget untuk semua input field
  // ==========================================
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String iconPath,
    TextInputType? keyboardType, // Tipe keyboard (email, phone, text)
    bool isPassword = false, // Apakah field password?
    bool isConfirmPassword = false, // Apakah konfirmasi password?
    String? Function(String?)? validator,
  }) {
    // Tentukan apakah text harus di-obscure (disembunyikan)
    // Jika password → cek apakah konfirmasi atau bukan
    final obscure = isPassword
        ? (isConfirmPassword
              ? _obscureConfirmPassword // Gunakan variable konfirmasi
              : _obscurePassword) // Gunakan variable password utama
        : false; // Bukan password = tidak disembunyikan

    return TextFormField(
      controller: controller,
      obscureText: obscure, // Sembunyikan text sesuai kondisi
      keyboardType: keyboardType, // Tipe keyboard
      // ==================
      // DEKORASI INPUT
      // ==================
      decoration: InputDecoration(
        labelText: label,

        // Icon prefix (di kiri)
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset(iconPath, width: 24, height: 24),
        ),

        // Icon suffix (di kanan) - hanya untuk password
        suffixIcon: isPassword
            ? IconButton(
                icon: Image.asset(
                  obscure
                      ? 'assets/images/visibility_off.png' // Mata tertutup
                      : 'assets/images/visibility.png', // Mata terbuka
                  width: 24,
                  height: 24,
                ),
                onPressed: () => setState(() {
                  // Toggle show/hide password sesuai jenisnya
                  if (isConfirmPassword) {
                    // Jika konfirmasi password, toggle variable konfirmasi
                    _obscureConfirmPassword = !_obscureConfirmPassword;
                  } else {
                    // Jika password utama, toggle variable utama
                    _obscurePassword = !_obscurePassword;
                  }
                }),
              )
            : null,

        // Border styling (sama seperti login)
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blue.shade700, width: 2),
        ),
      ),
      validator: validator,
    );
  }

  // ==========================================
  // BUILD METHOD - Membangun UI
  // ==========================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ==================
      // APP BAR dengan tombol back
      // ==================
      appBar: AppBar(
        leading: IconButton(
          icon: Image.asset(
            'assets/images/arrow_back.png',
            width: 24,
            height: 24,
          ),
          onPressed: () =>
              Navigator.pop(context), // Kembali ke halaman sebelumnya
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),

          // Form untuk validasi
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ==================
                // LOGO APLIKASI
                // ==================
                Center(
                  child: Image.asset(
                    'assets/images/logo.png',
                    width: 80,
                    height: 80,
                  ),
                ),
                const SizedBox(height: 24),

                // ==================
                // HEADER
                // ==================
                const Text(
                  'Buat Akun Baru',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Daftar untuk memulai',
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // ==================
                // INPUT NAMA LENGKAP
                // ==================
                _buildTextField(
                  controller: _nameController,
                  label: 'Nama Lengkap',
                  iconPath: 'assets/images/person.png',
                  // Validator: cek kosong
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Nama tidak boleh kosong' : null,
                ),
                const SizedBox(height: 16),

                // ==================
                // INPUT EMAIL
                // ==================
                _buildTextField(
                  controller: _emailController,
                  label: 'Email',
                  iconPath: 'assets/images/email.png',
                  keyboardType: TextInputType.emailAddress, // Keyboard email
                  validator: (v) {
                    if (v == null || v.isEmpty)
                      return 'Email tidak boleh kosong';
                    if (!v.contains('@')) return 'Email tidak valid';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // ==================
                // INPUT NOMOR TELEPON
                // ==================
                _buildTextField(
                  controller: _phoneController,
                  label: 'Nomor Telepon',
                  iconPath: 'assets/images/phone.png',
                  keyboardType: TextInputType.phone, // Keyboard angka
                  validator: (v) => v == null || v.isEmpty
                      ? 'Nomor telepon tidak boleh kosong'
                      : null,
                ),
                const SizedBox(height: 16),

                // ==================
                // INPUT PASSWORD
                // ==================
                _buildTextField(
                  controller: _passwordController,
                  label: 'Password',
                  iconPath: 'assets/images/lock.png',
                  isPassword: true, // Tandai sebagai password
                  validator: (v) {
                    if (v == null || v.isEmpty)
                      return 'Password tidak boleh kosong';
                    if (v.length < 6) return 'Password minimal 6 karakter';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // ==================
                // INPUT KONFIRMASI PASSWORD
                // ==================
                _buildTextField(
                  controller: _confirmPasswordController,
                  label: 'Konfirmasi Password',
                  iconPath: 'assets/images/lock.png',
                  isPassword: true,
                  isConfirmPassword: true, // Tandai sebagai konfirmasi password
                  validator: (v) {
                    if (v == null || v.isEmpty)
                      return 'Konfirmasi password tidak boleh kosong';
                    // PENTING: Bandingkan dengan password utama
                    if (v != _passwordController.text)
                      return 'Password tidak cocok';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // ==================
                // CHECKBOX SYARAT & KETENTUAN
                // ==================
                Row(
                  children: [
                    // Checkbox widget
                    Checkbox(
                      value: _agreeToTerms, // Nilai boolean
                      onChanged: (v) =>
                          setState(() => _agreeToTerms = v ?? false),
                      activeColor: Colors.blue.shade700, // Warna saat dicentang
                    ),

                    // Text bisa diklik juga (tidak hanya checkbox)
                    Expanded(
                      child: GestureDetector(
                        onTap: () =>
                            setState(() => _agreeToTerms = !_agreeToTerms),
                        child: Text.rich(
                          TextSpan(
                            text: 'Saya setuju dengan ',
                            style: TextStyle(color: Colors.grey.shade700),
                            children: [
                              // Text dengan warna berbeda (biru & bold)
                              TextSpan(
                                text: 'Syarat & Ketentuan',
                                style: TextStyle(
                                  color: Colors.blue.shade700,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // ==================
                // TOMBOL DAFTAR
                // ==================
                ElevatedButton(
                  onPressed: _register, // Panggil fungsi register
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Daftar',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),

                // ==================
                // LINK KE HALAMAN LOGIN
                // ==================
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Sudah punya akun? ',
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context), // Kembali ke login
                      child: Text(
                        'Masuk',
                        style: TextStyle(
                          color: Colors.blue.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
