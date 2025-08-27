import '../models/produk_model.dart';

class AyamPetelurController {
  static final List<Produk> _produkList = [];

  static List<Produk> getAll() => _produkList;

  static void tambahProduk(Produk produk) {
    _produkList.add(produk);
  }

  static void editProduk(String id, Produk newProduk) {
    final index = _produkList.indexWhere((p) => p.id == id);
    if (index != -1) _produkList[index] = newProduk;
  }

  static void hapusProduk(String id) {
    _produkList.removeWhere((p) => p.id == id);
  }

  static List<Produk> cariProduk(String keyword) {
    return _produkList
        .where((p) => p.nama.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }
}
