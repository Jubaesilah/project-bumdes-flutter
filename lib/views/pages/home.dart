import 'dart:async';
import 'package:flutter/material.dart';

class AppColors {
  static const latar = Color(0xFFE0F2FE);
  static const teks = Color(0xFF1E40AF);
  static const aksen = Color(0xFF60A5FA);
  static const putih = Colors.white;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _pageController = PageController();
  Timer? _timer;
  final _images = List.generate(5, (index) => 'assets/images/${index + 1}.jpg');

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) => _nextPage());
  }

  void _nextPage() {
    _pageController.nextPage(
        duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.latar,
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      toolbarHeight: 60,
      title: _buildWelcomeRow(),
      backgroundColor: AppColors.putih,
      iconTheme: const IconThemeData(color: AppColors.teks),
      actions: [
        IconButton(
            icon: const Icon(Icons.notifications, size: 20), onPressed: () {})
      ],
    );
  }

  Widget _buildWelcomeRow() {
    return const Row(
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: AppColors.aksen,
          child: Icon(Icons.person, color: AppColors.putih, size: 14),
        ),
        SizedBox(width: 6),
        Expanded(
          child: Text(
            'Selamat Datang, Mahasiswa!',
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.teks),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildBody() {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageSlider(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildScheduleTable(),
                  const SizedBox(height: 16),
                  _buildTaskTable(),
                  const SizedBox(height: 16),
                  _buildAdditionalIcons(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSlider() {
    return SizedBox(
      height: 200,
      child: PageView.builder(
        controller: _pageController,
        itemCount: _images.length,
        itemBuilder: (_, index) => _buildSliderItem(_images[index]),
      ),
    );
  }

  Widget _buildSliderItem(String imagePath) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: const [
          BoxShadow(
              color: Colors.black26, blurRadius: 5.0, offset: Offset(0, 2))
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: Text('Gambar tidak dapat dimuat'),
            );
          },
        ),
      ),
    );
  }

  Widget _buildScheduleTable() {
    return _buildCard(
      'Jadwal Hari Ini',
      Table(
        border: TableBorder.all(color: AppColors.aksen),
        children: [
          _buildTableRow(['Waktu', 'Mata Pelajaran', 'Ruang Kelas', 'Pengajar'],
              isHeader: true),
          _buildTableRow(['08:00 - 09:30', 'Matematika', 'R-101', 'Pak Budi']),
          _buildTableRow(
              ['10:00 - 11:30', 'Bahasa Indonesia', 'R-202', 'Bu Siti']),
        ],
      ),
    );
  }

  Widget _buildTaskTable() {
    return _buildCard(
      'Tugas',
      Table(
        border: TableBorder.all(color: AppColors.aksen),
        children: [
          _buildTableRow(['Mata Pelajaran', 'Pengajar', 'Tenggat'],
              isHeader: true),
          _buildTableRow(['Matematika', 'Pak Budi', '20 April 2024']),
          _buildTableRow(['Bahasa Indonesia', 'Bu Siti', '22 April 2024']),
        ],
      ),
    );
  }

  Widget _buildCard(String title, Widget content) {
    return Card(
      color: AppColors.putih,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
                  color: AppColors.teks),
            ),
            const SizedBox(height: 12),
            content,
          ],
        ),
      ),
    );
  }

  TableRow _buildTableRow(List<String> cells, {bool isHeader = false}) {
    return TableRow(
      children: cells
          .map((cell) => TableCell(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    cell,
                    style: TextStyle(
                      fontWeight:
                          isHeader ? FontWeight.bold : FontWeight.normal,
                      color: isHeader ? AppColors.teks : null,
                    ),
                  ),
                ),
              ))
          .toList(),
    );
  }

  Widget _buildAdditionalIcons() {
    final icons = [
      ['Jadwal', Icons.schedule],
      ['Tugas', Icons.assignment],
      ['Nilai', Icons.grade],
      ['Absensi', Icons.how_to_reg],
      ['Perpustakaan', Icons.library_books],
      ['Pengumuman', Icons.announcement],
      ['Ekstrakurikuler', Icons.sports_soccer],
      ['Kontak Guru', Icons.contact_mail],
    ];

    return Column(
      children: [
        for (int i = 0; i < icons.length; i += 4)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: icons
                  .sublist(i, i + 4)
                  .map((icon) =>
                      _buildIconButton(icon[0] as String, icon[1] as IconData))
                  .toList(),
            ),
          ),
      ],
    );
  }

  Widget _buildIconButton(String label, IconData icon) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
            icon: Icon(icon, color: AppColors.aksen, size: 30),
            onPressed: () {}),
        Text(label,
            style: const TextStyle(color: AppColors.teks, fontSize: 12)),
      ],
    );
  }
}
