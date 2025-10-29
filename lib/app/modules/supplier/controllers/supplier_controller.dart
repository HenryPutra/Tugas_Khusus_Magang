import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/supplier/supplier_model.dart';

class SupplierController extends GetxController {
  // State untuk chip filter yang aktif
  var selectedChipIndex = 0.obs;

  // Daftar nama chip filter
  final List<String> filterChips = [
    'Semua',
    'Terdekat',
    'Rating Tertinggi',
    'Terverifikasi',
  ];

  // Master list untuk semua supplier
  final List<Supplier> allSuppliers = [
    Supplier(
      id: 'S001',
      name: 'Toko Kain Merdeka',
      category: 'Kain & Tekstil',
      location: 'Jakarta',
      rating: 4.8,
      distance: '2.3 km',
      productCount: 245,
      isVerified: true,
    ),
    Supplier(
      id: 'S002',
      name: 'CV Manik Indah',
      category: 'Aksesoris & Manik',
      location: 'Bandung',
      rating: 4.6,
      distance: '15 km',
      productCount: 156,
      isVerified: true,
    ),
    Supplier(
      id: 'S003',
      name: 'Supplier Kulit Jaya',
      category: 'Leather',
      location: 'Yogyakarta',
      rating: 4.8,
      distance: '800 km',
      productCount: 69,
      isVerified: false,
    ),
  ];

  // Daftar supplier yang akan ditampilkan (setelah difilter)
  late RxList<Supplier> filteredSuppliers;

  @override
  void onInit() {
    super.onInit();
    // Inisialisasi daftar yang difilter dengan semua supplier
    filteredSuppliers = allSuppliers.obs;
    // Menambahkan listener agar daftar produk diperbarui saat chip berubah
    ever(selectedChipIndex, (_) => filterSupplierList());
  }

  // Fungsi untuk mengubah chip yang aktif
  void changeChipIndex(int index) {
    selectedChipIndex.value = index;
  }

  // Logika untuk memfilter
  void filterSupplierList() {
    String selectedFilter = filterChips[selectedChipIndex.value];

    // (Ini adalah contoh logika filter sederhana, bisa Anda kembangkan)
    switch (selectedFilter) {
      case 'Terverifikasi':
        filteredSuppliers.value = allSuppliers
            .where((s) => s.isVerified)
            .toList();
        break;
      case 'Rating Tertinggi':
        // Buat salinan list agar tidak mengubah list asli
        var sortedList = List<Supplier>.from(allSuppliers);
        sortedList.sort((a, b) => b.rating.compareTo(a.rating));
        filteredSuppliers.value = sortedList;
        break;
      case 'Terdekat':
        // (Membutuhkan parsing string 'km' yang lebih kompleks, kita skip untuk contoh)
        filteredSuppliers.value = allSuppliers;
        break;
      case 'Semua':
      default:
        filteredSuppliers.value = allSuppliers;
        break;
    }
  }

  // Fungsi untuk navigasi ke halaman produk supplier
  void goToSupplierProducts(Supplier supplier) {
    Get.toNamed('/supplier-products', arguments: supplier);
  }
}
