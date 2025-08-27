import 'package:flutter/material.dart';
import '../../services/galery_services.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';

class AppColors {
  static const Color latar = Color(0xFFF5F5F5);
  static const Color teks = Color(0xFF333333);
  static const Color aksen = Color(0xFF3D5AFE);
  static const Color putih = Colors.white;
}

class GaleryScreen extends StatefulWidget {
  const GaleryScreen({super.key});

  @override
  State<GaleryScreen> createState() => _GaleryScreenState();
}

class _GaleryScreenState extends State<GaleryScreen> {
  final LayananGalery _layananGalery = LayananGalery();
  List<dynamic> _galeryItems = [];
  bool _isLoading = false;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadGalery();
  }

  Future<void> _loadGalery() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final galeryList = await _layananGalery.ambilSemuaGalery();
      setState(() {
        _galeryItems = galeryList;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorSnackBar('Gagal memuat galeri: $e');
    }
  }

  Future<void> _addGaleryItem(
      String judulGalery, String fotoGalery, String isiGalery) async {
    try {
      await _layananGalery.tambahGalery(
        judulGalery,
        fotoGalery,
        isiGalery,
        DateTime.now().toIso8601String(),
        'aktif',
        '1',
      );
      await _loadGalery();
      _showSuccessSnackBar('Item galeri berhasil ditambahkan');
    } catch (e) {
      _showErrorSnackBar('Gagal menambah item galeri: $e');
    }
  }

  Future<void> _updateGaleryItem(String kdGalery, String judulGalery,
      String fotoGalery, String isiGalery) async {
    try {
      await _layananGalery.perbaruiGalery(
        kdGalery,
        judulGalery,
        fotoGalery,
        isiGalery,
        DateTime.now().toIso8601String(),
        'aktif',
        '1',
      );
      await _loadGalery();
      _showSuccessSnackBar('Item galeri berhasil diperbarui');
    } catch (e) {
      _showErrorSnackBar('Gagal memperbarui item galeri: $e');
    }
  }

  Future<void> _deleteGaleryItem(String kdGalery) async {
    try {
      await _layananGalery.hapusGalery(kdGalery);
      await _loadGalery();
      _showSuccessSnackBar('Item galeri berhasil dihapus');
    } catch (e) {
      _showErrorSnackBar('Gagal menghapus item galeri: $e');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.green),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.latar,
      appBar: AppBar(
        title: const Text('Galeri', style: TextStyle(color: AppColors.teks)),
        backgroundColor: AppColors.putih,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.teks),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _galeryItems.length,
              itemBuilder: (context, index) {
                final item = _galeryItems[index];
                final imageUrl =
                    "https://praktikum-cpanel-unbin.com/kelompok_ojan/school_apps_api/${item['foto_galery']}";
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        height: 200,
                        width: double.infinity,
                        placeholder: (context, url) =>
                            const Center(child: CircularProgressIndicator()),
                        errorWidget: (context, url, error) {
                          print('Error memuat gambar: $error');
                          return Container(
                            color: Colors.grey[300],
                            height: 200,
                            child: const Icon(Icons.error),
                          );
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['judul_galery'],
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(item['isi_galery']),
                            const SizedBox(height: 8),
                            Text(
                              'Tanggal: ${DateFormat('dd/MM/yyyy').format(DateTime.parse(item['tgl_post_galery']))}',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ButtonBar(
                        children: [
                          TextButton(
                            child: const Text('Edit'),
                            onPressed: () => _showEditItemDialog(item),
                          ),
                          TextButton(
                            child: const Text('Hapus'),
                            onPressed: () => _showDeleteConfirmationDialog(item),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddItemDialog,
        backgroundColor: AppColors.aksen,
        child: const Icon(Icons.add_a_photo, color: AppColors.putih),
      ),
    );
  }

  Future<void> _showAddItemDialog() async {
    String judul = '';
    String isi = '';
    String fotoGalery = '';

    try {
      final XFile? berkasYangDipilih =
          await _picker.pickImage(source: ImageSource.gallery);
      if (berkasYangDipilih != null) {
        fotoGalery = berkasYangDipilih.path;
      } else {
        _showErrorSnackBar('Tidak ada gambar yang dipilih');
        return;
      }
    } catch (e) {
      _showErrorSnackBar('Error saat memilih gambar: $e');
      return;
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Tambah Item Galeri'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'Judul'),
                  onChanged: (value) => judul = value,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: 'Isi'),
                  maxLines: 3,
                  onChanged: (value) => isi = value,
                ),
                const SizedBox(height: 10),
                fotoGalery.isNotEmpty
                    ? Image.file(File(fotoGalery), height: 100)
                    : const Text('Tidak ada gambar dipilih'),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text('Batal'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Simpan'),
              onPressed: () {
                if (judul.isNotEmpty &&
                    isi.isNotEmpty &&
                    fotoGalery.isNotEmpty) {
                  _addGaleryItem(judul, fotoGalery, isi);
                  Navigator.of(context).pop();
                } else {
                  _showErrorSnackBar('Judul, isi, dan gambar harus diisi');
                }
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _showEditItemDialog(Map<String, dynamic> item) async {
    String title = item['judul_galery'];
    String content = item['isi_galery'];
    String fotoGalery = item['foto_galery'];

    try {
      final XFile? pickedFile =
          await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        fotoGalery = pickedFile.path;
      }
    } catch (e) {
      _showErrorSnackBar('Error saat memilih gambar: $e');
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit Item Galeri'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'Judul'),
                  controller: TextEditingController(text: title),
                  onChanged: (value) => title = value,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: 'Isi'),
                  controller: TextEditingController(text: content),
                  maxLines: 3,
                  onChanged: (value) => content = value,
                ),
                const SizedBox(height: 10),
                fotoGalery.startsWith('http')
                    ? CachedNetworkImage(
                        imageUrl: fotoGalery,
                        height: 100,
                        placeholder: (context, url) =>
                            const CircularProgressIndicator(),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error),
                      )
                    : Image.file(File(fotoGalery), height: 100),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text('Batal'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Simpan'),
              onPressed: () {
                if (title.isNotEmpty && content.isNotEmpty) {
                  _updateGaleryItem(
                      item['kd_galery'], title, fotoGalery, content);
                  Navigator.of(context).pop();
                } else {
                  _showErrorSnackBar('Judul dan isi harus diisi');
                }
              },
            ),
          ],
        );
      },
    );
  }

  void _showDeleteConfirmationDialog(Map<String, dynamic> item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Konfirmasi Hapus'),
          content: Text(
              'Apakah Anda yakin ingin menghapus "${item['judul_galery']}"?'),
          actions: [
            TextButton(
              child: const Text('Batal'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Hapus'),
              onPressed: () {
                Navigator.of(context).pop();
                _deleteGaleryItem(item['kd_galery']);
              },
            ),
          ],
        );
      },
    );
  }
}
