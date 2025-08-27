import 'package:flutter/material.dart';
import 'form_produk.dart';

class AppColors {
  static const Color latar = Color(0xFFFFEB3B); // Kuning untuk latar
  static const Color teks = Color(0xFF212121); // Hitam untuk teks
  static const Color aksen = Color(0xFF4CAF50); // Hijau untuk aksen
  static const Color putih = Colors.white;
  static const Color kuning = Color(0xFFFFEB3B); // Kuning untuk highlight
}

class ListProdukPage extends StatefulWidget {
  const ListProdukPage({super.key});

  @override
  State<ListProdukPage> createState() => _ListProdukPageState();
}

class _ListProdukPageState extends State<ListProdukPage> {
  List<Map<String, dynamic>> _produkList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.latar,
      appBar: AppBar(
        title: const Text('Daftar Properti', 
          style: TextStyle(color: AppColors.teks)),
        backgroundColor: AppColors.kuning,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.teks),
      ),
      body: _produkList.isEmpty
          ? const Center(
              child: Text(
                'Belum ada properti',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.teks,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _produkList.length,
              itemBuilder: (context, index) {
                final produk = _produkList[index];
                return Card(
                  elevation: 2,
                  color: AppColors.putih,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.aksen,
                      child: Text(
                        produk['nama'][0].toUpperCase(),
                        style: const TextStyle(
                          color: AppColors.putih,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      produk['nama'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.teks,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kategori: ${produk['kategori']}',
                          style: const TextStyle(color: AppColors.teks),
                        ),
                        Text(
                          'Harga: Rp ${produk['harga']}',
                          style: const TextStyle(color: AppColors.teks),
                        ),
                        Text(
                          'Luas: ${produk['luas']} m²',
                          style: const TextStyle(color: AppColors.teks),
                        ),
                        Text(
                          'Lokasi: ${produk['lokasi']}',
                          style: const TextStyle(color: AppColors.teks),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: AppColors.aksen),
                          onPressed: () => _editProduk(produk, index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _hapusProduk(index),
                        ),
                      ],
                    ),
                    onTap: () => _showDetailProduk(produk),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _tambahProduk,
        backgroundColor: AppColors.aksen,
        child: const Icon(Icons.add, color: AppColors.putih),
      ),
    );
  }

  void _tambahProduk() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FormProdukPage(),
      ),
    );

    if (result != null) {
      setState(() {
        _produkList.add(result);
      });
    }
  }

  void _editProduk(Map<String, dynamic> produk, int index) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FormProdukPage(produk: produk),
      ),
    );

    if (result != null) {
      setState(() {
        _produkList[index] = result;
      });
    }
  }

  void _hapusProduk(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Konfirmasi Hapus'),
          content: Text('Apakah Anda yakin ingin menghapus ${_produkList[index]['nama']}?'),
          actions: [
            TextButton(
              child: const Text('Batal'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Hapus'),
              onPressed: () {
                setState(() {
                  _produkList.removeAt(index);
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Properti berhasil dihapus'),
                    backgroundColor: AppColors.aksen,
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  void _showDetailProduk(Map<String, dynamic> produk) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(produk['nama']),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Kategori: ${produk['kategori']}'),
                const SizedBox(height: 8),
                Text('Harga: Rp ${produk['harga']}'),
                const SizedBox(height: 8),
                Text('Luas: ${produk['luas']} m²'),
                const SizedBox(height: 8),
                Text('Lokasi: ${produk['lokasi']}'),
                const SizedBox(height: 8),
                Text('Deskripsi: ${produk['deskripsi']}'),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text('Tutup'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }
}
