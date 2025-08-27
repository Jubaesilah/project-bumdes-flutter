import 'package:flutter/material.dart';

class AppColors {
  static const Color latar = Color.fromARGB(255, 255, 255, 231); // Kuning muda untuk latar
  static const Color teks = Color(0xFF212121); // Hitam untuk teks
  static const Color aksen = Color(0xFF4CAF50); // Hijau untuk aksen
  static const Color putih = Colors.white;
  static const Color kuning = Color(0xFFFFEB3B); // Kuning untuk highlight
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;
  final List<Widget> _pages = [
    // Beranda (Home)
    const _BerandaPage(),
    // Layanan/Bisnis (Services/Business)
    const _LayananPage(),
    // Transaksi (Transactions)
    const _TransaksiPage(),
    // UMKM Desa
    const _UmkmPage(),
    // Bantuan (Help)
    const _BantuanPage(),
    // Profil
    const _ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.latar,
      appBar: AppBar(
        title: const Text('BUMDESA', style: TextStyle(color: AppColors.teks)),
        backgroundColor: AppColors.kuning,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.teks),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text('Konfirmasi Logout'),
                    content: const Text('Apakah Anda yakin ingin keluar?'),
                    actions: [
                      TextButton(
                        child: const Text('Batal'),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      TextButton(
                        child: const Text('Logout'),
                        onPressed: () {
                          Navigator.of(context).pop();
                          Navigator.pushReplacementNamed(context, '/login');
                        },
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() {
          _currentIndex = index;
        }),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.kuning,
        selectedItemColor: AppColors.aksen,
        unselectedItemColor: AppColors.teks,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Layanan'),
          BottomNavigationBarItem(icon: Icon(Icons.payment), label: 'Transaksi'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'UMKM'),
          BottomNavigationBarItem(icon: Icon(Icons.help), label: 'Bantuan'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

// Halaman Beranda
class _BerandaPage extends StatelessWidget {
  const _BerandaPage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Selamat Datang di BUMDesa Semplak Barat',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.teks,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Highlight Bisnis Unggulan',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.teks,
            ),
          ),
          const SizedBox(height: 8),
          _buildHighlightCard(
            'Promo Sewa Lapangan',
            'Dapatkan diskon 20% untuk sewa lapangan sepakbola pada hari Senin-Jumat',
            Icons.sports_soccer,
          ),
          const SizedBox(height: 8),
          _buildHighlightCard(
            'Produk UMKM Terbaru',
            'Temukan produk kerajinan dan makanan khas desa dari UMKM lokal',
            Icons.shopping_bag,
          ),
        ],
      ),
    );
  }

  Widget _buildHighlightCard(String title, String description, IconData icon) {
    return Card(
      elevation: 2,
      color: AppColors.putih,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, size: 48, color: AppColors.aksen),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.teks,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.teks,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman Layanan/Bisnis
class _LayananPage extends StatelessWidget {
  const _LayananPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildServiceCard(
          'Bisnis Unit Perikanan',
          'Pengelolaan kolam ikan dan penjualan hasil perikanan',
          Icons.water,
          () => Navigator.pushNamed(context, '/perikanan/list'),
        ),
        const SizedBox(height: 8),
        _buildServiceCard(
          'Bisnis Unit Peternakan Ayam Petelur',
          'Pengelolaan peternakan ayam petelur dan penjualan telur',
          Icons.egg,
          () => Navigator.pushNamed(context, '/ayam_petelur/list'),
        ),
        const SizedBox(height: 8),
        _buildServiceCard(
          'Pengelolaan Lapangan Sepakbola',
          'Sewa lapangan sepakbola dan fasilitas olahraga',
          Icons.sports_soccer,
          () => Navigator.pushNamed(context, '/lapangan/list'),
        ),
        const SizedBox(height: 8),
        _buildServiceCard(
          'Sewa Ruko & Properti',
          'Sewa ruko dan properti untuk bisnis',
          Icons.business,
          () => Navigator.pushNamed(context, '/properti/list'),
        ),
        const SizedBox(height: 8),
        _buildServiceCard(
          'Jual Alat & Merchandise Olahraga',
          'Penjualan alat dan merchandise olahraga',
          Icons.sports,
          () => Navigator.pushNamed(context, '/merchandise/list'),
        ),
        const SizedBox(height: 8),
        _buildServiceCard(
          'UMKM Desa',
          'Produk UMKM warga desa',
          Icons.shopping_bag,
          () => Navigator.pushNamed(context, '/umkm/list'),
        ),
      ],
    );
  }

  Widget _buildServiceCard(
      String title, String description, IconData icon, VoidCallback onTap) {
    return Card(
      elevation: 2,
      color: AppColors.putih,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(icon, size: 48, color: AppColors.aksen),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.teks,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.teks,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: AppColors.teks),
            ],
          ),
        ),
      ),
    );
  }
}

// Halaman Transaksi
class _TransaksiPage extends StatelessWidget {
  const _TransaksiPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text(
          'Transaksi Terbaru',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.teks,
          ),
        ),
        const SizedBox(height: 16),
        _buildTransactionCard(
          'Sewa Lapangan',
          'Lapangan Sepakbola',
          'Rp 150.000',
          '12 Mar 2023',
          'Selesai',
        ),
        const SizedBox(height: 8),
        _buildTransactionCard(
          'Pembelian Produk',
          'Telur Ayam',
          'Rp 50.000',
          '10 Mar 2023',
          'Selesai',
        ),
        const SizedBox(height: 8),
        _buildTransactionCard(
          'Sewa Ruko',
          'Ruko Jl. Merdeka',
          'Rp 2.000.000',
          '5 Mar 2023',
          'Selesai',
        ),
      ],
    );
  }

  Widget _buildTransactionCard(String title, String description, String amount,
      String date, String status) {
    return Card(
      elevation: 2,
      color: AppColors.putih,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.teks,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: status == 'Selesai'
                        ? AppColors.aksen.withOpacity(0.2)
                        : Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      fontSize: 12,
                      color: status == 'Selesai' ? AppColors.aksen : Colors.orange,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.teks,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  amount,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.aksen,
                  ),
                ),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.teks,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman UMKM
class _UmkmPage extends StatelessWidget {
  const _UmkmPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text(
          'Produk UMKM Desa',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.teks,
          ),
        ),
        const SizedBox(height: 16),
        _buildUmkmCard(
          'Kerajinan Tangan',
          'Produk kerajinan tangan dari warga desa',
          'Rp 50.000 - Rp 200.000',
          Icons.handyman,
        ),
        const SizedBox(height: 8),
        _buildUmkmCard(
          'Makanan Khas',
          'Makanan khas desa yang lezat',
          'Rp 10.000 - Rp 50.000',
          Icons.restaurant,
        ),
        const SizedBox(height: 8),
        _buildUmkmCard(
          'Pakaian Batik',
          'Pakaian batik dengan motif khas desa',
          'Rp 100.000 - Rp 300.000',
          Icons.checkroom,
        ),
      ],
    );
  }

  Widget _buildUmkmCard(
      String title, String description, String priceRange, IconData icon) {
    return Card(
      elevation: 2,
      color: AppColors.putih,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, size: 48, color: AppColors.aksen),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.teks,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.teks,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    priceRange,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.aksen,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman Bantuan
class _BantuanPage extends StatelessWidget {
  const _BantuanPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text(
          'Bantuan & Panduan',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.teks,
          ),
        ),
        const SizedBox(height: 16),
        _buildHelpCard(
          'FAQ',
          'Pertanyaan yang sering diajukan',
          Icons.question_answer,
        ),
        const SizedBox(height: 8),
        _buildHelpCard(
          'Kontak Admin',
          'Hubungi admin untuk bantuan',
          Icons.contact_support,
        ),
        const SizedBox(height: 8),
        _buildHelpCard(
          'Panduan Penggunaan',
          'Panduan penggunaan aplikasi',
          Icons.book,
        ),
      ],
    );
  }

  Widget _buildHelpCard(String title, String description, IconData icon) {
    return Card(
      elevation: 2,
      color: AppColors.putih,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, size: 48, color: AppColors.aksen),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.teks,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.teks,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: AppColors.teks),
          ],
        ),
      ),
    );
  }
}

// Halaman Profil
class _ProfilPage extends StatelessWidget {
  const _ProfilPage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 50,
            backgroundColor: AppColors.aksen,
            child: Icon(
              Icons.person,
              size: 50,
              color: AppColors.putih,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'John Doe',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.teks,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Administrator',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.teks,
            ),
          ),
          const SizedBox(height: 30),
          _buildProfileCard(
            'Informasi Pribadi',
            [
              _buildProfileItem(Icons.person, 'Nama', 'John Doe'),
              _buildProfileItem(Icons.account_circle, 'Username', 'johndoe'),
              _buildProfileItem(Icons.email, 'Email', 'john.doe@example.com'),
              _buildProfileItem(Icons.phone, 'No. HP', '081234567890'),
              _buildProfileItem(Icons.location_on, 'Alamat', 'Jl. Contoh No. 123, Kota, Provinsi'),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // Implementasi edit profil
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.aksen,
              foregroundColor: AppColors.putih,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Edit Profil'),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(String title, List<Widget> children) {
    return Card(
      elevation: 2,
      color: AppColors.putih,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.teks,
              ),
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 24, color: AppColors.aksen),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.teks,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.teks,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
