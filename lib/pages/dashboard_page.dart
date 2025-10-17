import 'package:flutter/material.dart';
import 'profile_page.dart';

// ============================================
// CLASS UTAMA - DashboardPage (StatefulWidget)
// Halaman utama aplikasi setelah login/register
// ============================================
class DashboardPage extends StatefulWidget {
  // Parameter userName diterima dari Login/Register
  final String userName;

  const DashboardPage({super.key, required this.userName});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

// ============================================
// STATE CLASS - Mengelola kondisi DashboardPage
// ============================================
class _DashboardPageState extends State<DashboardPage> {
  // ==================
  // VARIABEL GLOBAL
  // ==================

  // Index untuk bottom navigation bar (0 = Dashboard, 1 = Profil)
  int _selectedIndex = 0;

  // ==========================================
  // DATA LIST - Layanan (8 item)
  // List berisi Map dengan struktur: name, icon, color
  // ==========================================
  final List<Map<String, dynamic>> _services = [
    {
      'name': 'RideCar', // Nama layanan
      'icon': 'assets/images/car.png', // Path icon
      'color': Colors.blue, // Warna background icon
    },
    {
      'name': 'RideBike',
      'icon': 'assets/images/bike.png',
      'color': Colors.green,
    },
    {'name': 'RideFood', 'icon': 'assets/images/food.png', 'color': Colors.red},
    {
      'name': 'RideSend',
      'icon': 'assets/images/send.png',
      'color': Colors.orange,
    },
    {
      'name': 'RideShop',
      'icon': 'assets/images/shop.png',
      'color': Colors.purple,
    },
    {
      'name': 'RideMart',
      'icon': 'assets/images/mart.png',
      'color': Colors.cyan,
    },
    {
      'name': 'RidePay',
      'icon': 'assets/images/payment.png',
      'color': Colors.indigo,
    },
    {
      'name': 'RideMore',
      'icon': 'assets/images/more.png',
      'color': Colors.grey,
    },
  ];

  // ==========================================
  // DATA LIST - Promo (3 item)
  // Ditampilkan sebagai horizontal scrollable cards
  // ==========================================
  final List<Map<String, dynamic>> _promos = [
    {
      'title': 'Diskon 50% RideCar', // Judul promo
      'desc': 'Hemat hingga Rp50.000', // Deskripsi
      'color': Colors.blue.shade700, // Warna gradient
    },
    {
      'title': 'Gratis Ongkir RideFood',
      'desc': 'Min. transaksi Rp30.000',
      'color': Colors.red.shade700,
    },
    {
      'title': 'Cashback RidePay',
      'desc': 'Bayar tagihan dapat cashback',
      'color': Colors.green.shade700,
    },
  ];

  // ==========================================
  // DATA LIST - Riwayat Transaksi (3 item)
  // Ditampilkan sebagai vertical list
  // ==========================================
  final List<Map<String, dynamic>> _history = [
    {
      'service': 'RideCar', // Nama layanan
      'from': 'Jl. Sudirman', // Lokasi asal
      'to': 'Jl. Thamrin', // Lokasi tujuan
      'date': '10 Okt 2025', // Tanggal transaksi
      'price': 'Rp 25.000', // Harga
      'icon': 'assets/images/car.png', // Icon layanan
    },
    {
      'service': 'RideFood',
      'from': 'McDonald\'s', // \' untuk escape apostrophe
      'to': 'Rumah',
      'date': '9 Okt 2025',
      'price': 'Rp 45.000',
      'icon': 'assets/images/food.png',
    },
    {
      'service': 'RideSend',
      'from': 'Kantor',
      'to': 'Jl. Gatot Subroto',
      'date': '8 Okt 2025',
      'price': 'Rp 15.000',
      'icon': 'assets/images/send.png',
    },
  ];

  // ==========================================
  // FUNGSI NAVIGASI - Bottom Navigation Bar
  // Dipanggil saat item bottom nav di-tap
  // ==========================================
  void _onItemTapped(int index) {
    if (index == 1) {
      // Jika tap Profil (index 1), navigasi ke ProfilePage
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfilePage(userName: widget.userName),
        ),
      );
    } else {
      // Jika tap Dashboard (index 0), update selected index
      setState(() => _selectedIndex = index);
    }
  }

  // ==========================================
  // WIDGET BUILDER - Header dengan Gradient
  // Bagian atas halaman: User info + Saldo
  // ==========================================
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      // Gradient background biru (diagonal dari kiri atas ke kanan bawah)
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade700, Colors.blue.shade500],
          begin: Alignment.topLeft, // Mulai dari kiri atas
          end: Alignment.bottomRight, // Berakhir di kanan bawah
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ==================
          // HEADER USER INFO
          // ==================
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Kolom kiri: Greeting + Username
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Halo,',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  // Tampilkan username yang diterima dari Login/Register
                  Text(
                    widget.userName, // Akses userName dari parent widget
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              // Kolom kanan: Icon Notifikasi + Profil
              Row(
                children: [
                  // Icon Notifikasi
                  IconButton(
                    icon: Image.asset(
                      'assets/images/notification.png',
                      width: 24,
                      height: 24,
                      color: Colors.white, // Warna icon putih
                    ),
                    onPressed: () {}, // Saat ini belum ada fungsi
                  ),
                  // Icon Profil
                  IconButton(
                    icon: Image.asset(
                      'assets/images/profile.png',
                      width: 24,
                      height: 24,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      // Navigasi ke ProfilePage saat diklik
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ProfilePage(userName: widget.userName),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          // ==================
          // KARTU SALDO RIDEPAY
          // ==================
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white, // Background putih
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Bagian kiri: Icon + Info Saldo
                Row(
                  children: [
                    // Container icon wallet dengan background biru muda
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50, // Background biru muda
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.asset(
                        'assets/images/wallet.png',
                        width: 24,
                        height: 24,
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Column: Label + Nominal Saldo
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'RidePay',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        // Nominal saldo
                        Text(
                          'Rp 250.000',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // Bagian kanan: Tombol Top Up
                ElevatedButton(
                  onPressed: () {}, // Belum ada fungsi top up
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Top Up'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // WIDGET BUILDER - Grid Layanan (4x2)
  // Menampilkan 8 layanan dalam grid 4 kolom
  // ==========================================
  Widget _buildServices() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header "Layanan"
          const Text(
            'Layanan',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // ==================
          // GRIDVIEW.BUILDER
          // ==================
          GridView.builder(
            shrinkWrap: true, // Sesuaikan tinggi dengan konten
            physics: const NeverScrollableScrollPhysics(), // Disable scroll
            // Grid Delegate: Atur kolom, spacing, aspect ratio
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, // 4 kolom
              crossAxisSpacing: 16, // Jarak horizontal antar item
              mainAxisSpacing: 16, // Jarak vertical antar item
              childAspectRatio: 0.85, // Rasio lebar:tinggi (0.85 = agak tinggi)
            ),

            itemCount: _services.length, // Jumlah item = 8
            // Builder: Buat widget untuk setiap item
            itemBuilder: (context, index) {
              // Ambil data layanan dari list berdasarkan index
              final service = _services[index];

              return GestureDetector(
                // Aksi saat layanan di-tap
                onTap: () {
                  // Tampilkan snackbar dengan nama layanan
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${service['name']} dipilih'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
                child: Column(
                  children: [
                    // Container icon dengan background warna sesuai layanan
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        // Warna dengan opacity 10% (transparansi 90%)
                        color: service['color'].withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        // Tampilkan icon dari assets
                        child: Image.asset(service['icon']),
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Nama layanan di bawah icon
                    Text(
                      service['name'],
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ==========================================
  // WIDGET BUILDER - Promo Horizontal
  // Menampilkan 3 promo dalam horizontal scroll
  // ==========================================
  Widget _buildPromos() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header dengan tombol "Lihat Semua"
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Promo Menarik',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {}, // Belum ada fungsi lihat semua
                child: Text(
                  'Lihat Semua',
                  style: TextStyle(
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // ==================
          // LISTVIEW.BUILDER HORIZONTAL
          // ==================
          SizedBox(
            height: 150, // Tinggi tetap untuk horizontal list
            child: ListView.builder(
              scrollDirection: Axis.horizontal, // HORIZONTAL SCROLL
              itemCount: _promos.length, // 3 promo
              // Builder: Buat card untuk setiap promo
              itemBuilder: (context, index) {
                // Ambil data promo dari list
                final promo = _promos[index];

                return Container(
                  width: 280, // Lebar tetap per card
                  margin: const EdgeInsets.only(right: 12), // Jarak antar card
                  padding: const EdgeInsets.all(20),

                  // Gradient background sesuai warna promo
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        promo['color'], // Warna penuh
                        promo['color'].withOpacity(0.7), // Warna 70% opacity
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Bagian atas: Judul + Deskripsi
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Judul promo (bold, putih)
                          Text(
                            promo['title'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Deskripsi promo (putih transparan)
                          Text(
                            promo['desc'],
                            style: const TextStyle(
                              color: Colors.white70, // Putih 70% opacity
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),

                      // Bagian bawah: Tombol "Pakai"
                      ElevatedButton(
                        onPressed: () {}, // Belum ada fungsi pakai promo
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white, // Background putih
                          foregroundColor: promo['color'], // Text warna promo
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              20,
                            ), // Rounded pill shape
                          ),
                        ),
                        child: const Text(
                          'Pakai',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // WIDGET BUILDER - Riwayat Transaksi
  // Menampilkan 3 riwayat dalam vertical list
  // ==========================================
  Widget _buildHistory() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header dengan tombol "Lihat Semua"
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Riwayat Transaksi',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {}, // Belum ada fungsi lihat semua
                child: Text(
                  'Lihat Semua',
                  style: TextStyle(
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // ==================
          // LISTVIEW.BUILDER VERTICAL
          // ==================
          ListView.builder(
            shrinkWrap: true, // Sesuaikan tinggi dengan konten
            physics:
                const NeverScrollableScrollPhysics(), // Disable scroll internal
            itemCount: _history.length, // 3 riwayat
            // Builder: Buat card untuk setiap riwayat
            itemBuilder: (context, index) {
              // Ambil data riwayat dari list
              final history = _history[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 12), // Jarak antar card
                padding: const EdgeInsets.all(16),

                // Styling card: background putih + border + shadow
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1), // Shadow abu-abu 10%
                      blurRadius: 4, // Blur radius
                      offset: const Offset(0, 2), // Offset Y = 2 (ke bawah)
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    // Bagian kiri: Icon layanan
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50, // Background biru muda
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Image.asset(history['icon']),
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Bagian tengah: Info transaksi (Expanded = ambil sisa ruang)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Nama layanan (bold)
                          Text(
                            history['service'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),

                          // Rute: dari → ke
                          Text(
                            '${history['from']} → ${history['to']}',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 13,
                            ),
                            overflow: TextOverflow
                                .ellipsis, // Potong jika terlalu panjang
                          ),
                          const SizedBox(height: 4),

                          // Tanggal transaksi
                          Text(
                            history['date'],
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Bagian kanan: Harga (bold, biru)
                    Text(
                      history['price'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.blue.shade700,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ==========================================
  // BUILD METHOD - Membangun UI Utama
  // ==========================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Body: ScrollView dengan semua section
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(), // Section 1: Header dengan gradient
              const SizedBox(height: 20),
              _buildServices(), // Section 2: Grid layanan 4x2
              const SizedBox(height: 24),
              _buildPromos(), // Section 3: Promo horizontal scroll
              const SizedBox(height: 24),
              _buildHistory(), // Section 4: Riwayat vertical list
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      // ==================
      // BOTTOM NAVIGATION BAR
      // ==================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex, // Index yang aktif
        onTap: _onItemTapped, // Fungsi saat item di-tap
        selectedItemColor: Colors.blue.shade700, // Warna item aktif
        unselectedItemColor: Colors.grey, // Warna item tidak aktif
        items: [
          // Item 1: Dashboard
          BottomNavigationBarItem(
            icon: Image.asset(
              // Gunakan icon filled jika aktif (index 0)
              _selectedIndex == 0
                  ? 'assets/images/home_filled.png'
                  : 'assets/images/home.png',
              width: 24,
              height: 24,
            ),
            label: 'Dashboard',
          ),
          // Item 2: Profil
          BottomNavigationBarItem(
            icon: Image.asset(
              // Gunakan icon filled jika aktif (index 1)
              _selectedIndex == 1
                  ? 'assets/images/profile_filled.png'
                  : 'assets/images/profile.png',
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
