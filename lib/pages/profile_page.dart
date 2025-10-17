import 'package:flutter/material.dart';
import 'login_page.dart';
import 'dashboard_page.dart';

// ============================================
// CLASS UTAMA - ProfilePage (StatefulWidget)
// Halaman profil pengguna dengan info akun & menu
// ============================================
class ProfilePage extends StatefulWidget {
  // Parameter userName diterima dari Dashboard
  final String userName;

  const ProfilePage({super.key, required this.userName});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

// ============================================
// STATE CLASS - Mengelola kondisi ProfilePage
// ============================================
class _ProfilePageState extends State<ProfilePage> {
  // ==================
  // VARIABEL GLOBAL
  // ==================

  // Index untuk bottom navigation bar (1 = Profil, 0 = Dashboard)
  int _selectedIndex = 1; // Profil adalah index 1

  // ==========================================
  // FUNGSI NAVIGASI - Bottom Navigation Bar
  // Dipanggil saat item bottom nav di-tap
  // ==========================================
  void _onItemTapped(int index) {
    if (index == 0) {
      // Jika tap Dashboard (index 0), navigasi ke DashboardPage
      // pushReplacement: ganti halaman saat ini (tidak bisa back)
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => DashboardPage(userName: widget.userName),
        ),
      );
    } else {
      // Jika tap Profil (index 1), update selected index
      setState(() => _selectedIndex = index);
    }
  }

  // ==========================================
  // WIDGET BUILDER - Header Profil dengan Gradient
  // Bagian atas: Avatar + Username
  // ==========================================
  Widget _buildHeader() {
    return Container(
      width: double.infinity, // Full width
      padding: const EdgeInsets.all(24),

      // Gradient background biru (diagonal dari kiri atas ke kanan bawah)
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade700, Colors.blue.shade500],
          begin: Alignment.topLeft, // Mulai dari kiri atas
          end: Alignment.bottomRight, // Berakhir di kanan bawah
        ),
      ),

      child: Column(
        children: [
          // ==================
          // AVATAR CIRCLE
          // ==================
          CircleAvatar(
            radius: 50, // Ukuran radius lingkaran
            backgroundColor: Colors.white, // Background putih
            child: Text(
              // Ambil huruf pertama username, jadikan uppercase
              widget.userName[0].toUpperCase(),
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade700, // Warna text biru
              ),
            ),
          ),
          const SizedBox(height: 16),

          // ==================
          // USERNAME TEXT
          // ==================
          Text(
            widget.userName, // Tampilkan username penuh
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white, // Warna putih
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // WIDGET BUILDER - Kartu Statistik
  // Card untuk menampilkan info statistik (Poin/Kupon)
  // Parameter: icon, title, value, color
  // ==========================================
  Widget _buildStatCard({
    required String icon, // Path icon asset
    required String title, // Judul (Poin/Kupon)
    required String value, // Nilai numerik
    required Color color, // Warna tema (tidak digunakan saat ini)
  }) {
    return Container(
      padding: const EdgeInsets.all(16),

      // Styling card: background putih + border + shadow
      decoration: BoxDecoration(
        color: Colors.white, // Background putih
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200), // Border abu-abu tipis
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1), // Shadow abu-abu 10%
            blurRadius: 4, // Blur radius
            offset: const Offset(0, 2), // Offset Y = 2 (ke bawah)
          ),
        ],
      ),

      child: Column(
        children: [
          // Icon dari assets
          Image.asset(icon, width: 28, height: 28),
          const SizedBox(height: 8),

          // Nilai statistik (bold, besar)
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),

          // Label/judul (kecil, abu-abu)
          Text(
            title,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // WIDGET BUILDER - Item Menu
  // ListTile untuk menu navigasi (Edit Profil, RidePay, dll)
  // Parameter: icon, title, subtitle, onTap
  // ==========================================
  Widget _buildMenuItem({
    required String icon, // Path icon asset
    required String title, // Judul menu
    required String subtitle, // Deskripsi menu
    required VoidCallback onTap, // Fungsi saat menu di-tap
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12), // Jarak antar menu
      // Styling card: background putih + border
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200), // Border abu-abu tipis
      ),

      // ==================
      // LISTTILE WIDGET
      // ==================
      child: ListTile(
        // Leading: Icon di sebelah kiri
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.blue.shade50, // Background biru muda
            borderRadius: BorderRadius.circular(8),
          ),
          child: Image.asset(icon, width: 24, height: 24),
        ),

        // Title: Judul menu (bold)
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),

        // Subtitle: Deskripsi menu (kecil, abu-abu)
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),

        // Trailing: Icon chevron kanan
        trailing: Image.asset(
          'assets/images/chevron_right.png',
          width: 20,
          height: 20,
        ),

        // onTap: Aksi saat menu diklik
        onTap: onTap,
      ),
    );
  }

  // ==========================================
  // FUNGSI DIALOG - Konfirmasi Logout
  // Menampilkan dialog konfirmasi sebelum logout
  // ==========================================
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          // Judul dialog
          title: const Text('Keluar'),

          // Konten/pesan dialog
          content: const Text('Apakah Anda yakin ingin keluar?'),

          // Rounded corner dialog
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          // ==================
          // TOMBOL AKSI
          // ==================
          actions: [
            // Tombol Batal (TextButton)
            TextButton(
              onPressed: () => Navigator.pop(context), // Tutup dialog
              child: const Text('Batal'),
            ),

            // Tombol Keluar (ElevatedButton merah)
            ElevatedButton(
              onPressed: () {
                // pushAndRemoveUntil: Navigasi ke Login & hapus semua route
                // (route) => false: Hapus semua halaman dari stack
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false, // Clear semua route
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red, // Background merah
                foregroundColor: Colors.white, // Text putih
              ),
              child: const Text('Keluar'),
            ),
          ],
        );
      },
    );
  }

  // ==========================================
  // BUILD METHOD - Membangun UI Utama
  // ==========================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ==================
      // APP BAR
      // ==================
      appBar: AppBar(
        title: const Text('Profil Saya'),
        centerTitle: true, // Judul di tengah
        automaticallyImplyLeading: false, // Hilangkan tombol back
      ),

      // ==================
      // BODY - ScrollView dengan semua section
      // ==================
      body: SingleChildScrollView(
        child: Column(
          children: [
            // SECTION 1: Header profil dengan gradient
            _buildHeader(),
            const SizedBox(height: 20),

            // ==========================================
            // SECTION 2: STATISTIK - Poin & Kupon
            // Grid 2 kolom untuk Poin dan Kupon
            // ==========================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  // Card Poin (expanded = ambil 50% ruang)
                  Expanded(
                    child: _buildStatCard(
                      icon: 'assets/images/points.png',
                      title: 'Poin',
                      value: '1,250', // Nilai hardcoded
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(width: 12), // Jarak antar card
                  // Card Kupon (expanded = ambil 50% ruang)
                  Expanded(
                    child: _buildStatCard(
                      icon: 'assets/images/coupon.png',
                      title: 'Kupon',
                      value: '5', // Nilai hardcoded
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ==========================================
            // SECTION 3: MENU LIST - 8 Menu Navigasi
            // Daftar menu profil dalam bentuk ListTile
            // ==========================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  // Menu 1: Edit Profil
                  _buildMenuItem(
                    icon: 'assets/images/edit_profile.png',
                    title: 'Edit Profil',
                    subtitle: 'Ubah informasi akun Anda',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Fitur Edit Profil')),
                    ),
                  ),

                  // Menu 2: RidePay
                  _buildMenuItem(
                    icon: 'assets/images/wallet.png',
                    title: 'RidePay',
                    subtitle: 'Kelola saldo dan transaksi',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Fitur RidePay')),
                    ),
                  ),

                  // Menu 3: Favorit
                  _buildMenuItem(
                    icon: 'assets/images/favorite.png',
                    title: 'Favorit',
                    subtitle: 'Tempat dan pesanan favorit',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Fitur Favorit')),
                    ),
                  ),

                  // Menu 4: Alamat Tersimpan
                  _buildMenuItem(
                    icon: 'assets/images/location.png',
                    title: 'Alamat Tersimpan',
                    subtitle: 'Kelola alamat pengiriman',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Fitur Alamat')),
                    ),
                  ),

                  // Menu 5: Notifikasi
                  _buildMenuItem(
                    icon: 'assets/images/notification.png',
                    title: 'Notifikasi',
                    subtitle: 'Atur preferensi notifikasi',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Fitur Notifikasi')),
                    ),
                  ),

                  // Menu 6: Keamanan
                  _buildMenuItem(
                    icon: 'assets/images/security.png',
                    title: 'Keamanan',
                    subtitle: 'Password dan verifikasi',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Fitur Keamanan')),
                    ),
                  ),

                  // Menu 7: Bantuan
                  _buildMenuItem(
                    icon: 'assets/images/help.png',
                    title: 'Bantuan',
                    subtitle: 'Pusat bantuan dan FAQ',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Fitur Bantuan')),
                    ),
                  ),

                  // Menu 8: Pengaturan
                  _buildMenuItem(
                    icon: 'assets/images/settings.png',
                    title: 'Pengaturan',
                    subtitle: 'Preferensi aplikasi',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Fitur Pengaturan')),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // ==========================================
                  // TOMBOL LOGOUT
                  // OutlinedButton dengan icon dan border merah
                  // ==========================================
                  SizedBox(
                    width: double.infinity, // Full width
                    child: OutlinedButton.icon(
                      onPressed:
                          _showLogoutDialog, // Tampilkan dialog konfirmasi
                      // Icon logout dari assets
                      icon: Image.asset(
                        'assets/images/logout.png',
                        width: 20,
                        height: 20,
                      ),

                      // Label "Keluar"
                      label: const Text(
                        'Keluar',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      // Styling tombol: border merah, text merah
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red, // Text & icon merah
                        side: const BorderSide(
                          color: Colors.red,
                          width: 2,
                        ), // Border merah 2px
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // ==================
                  // VERSI APLIKASI
                  // ==================
                  Text(
                    'Versi 1.0.0',
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),

      // ==========================================
      // BOTTOM NAVIGATION BAR
      // Navigasi antara Dashboard dan Profil
      // ==========================================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex, // Index yang aktif (1 = Profil)
        onTap: _onItemTapped, // Fungsi saat item di-tap
        selectedItemColor: Colors.blue.shade700, // Warna item aktif
        unselectedItemColor: Colors.grey, // Warna item tidak aktif
        items: [
          // Item 1: Dashboard
          BottomNavigationBarItem(
            icon: Image.asset('assets/images/home.png', width: 24, height: 24),
            label: 'Dashboard',
          ),

          // Item 2: Profil (aktif)
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/profile_filled.png', // Icon filled untuk aktif
              width: 24,
              height: 24,
            ),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
