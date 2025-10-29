import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/inventory/product_model.dart';

class InventoryController extends GetxController {
  // State untuk chip filter yang aktif
  var selectedChipIndex = 0.obs;

  // Daftar nama chip filter
  final List<String> filterChips = [
    'Semua',
    'Kain',
    'Aksesoris',
    'Kulit',
    'Benang',
    'Tools',
  ];

  // Master list untuk semua produk
  final List<Product> allProducts = [
    Product(
      id: '001',
      name: 'Kain Katun Premium',
      supplier: 'Toko kain Merdeka',
      price: '45,000',
      stock: 150,
      category: ProductCategory.Kain,
      status: StockStatus.Aman,
      icon: 'assets/icons/ic_kain.png',
      supplierId: 'S001',
    ),
    Product(
      id: '002',
      name: 'Kulit Sintesis',
      supplier: 'Supplier Kulit Jaya',
      price: '25,000',
      stock: 50,
      category: ProductCategory.Kulit,
      status: StockStatus.Menipis,
      icon: 'assets/icons/ic_kulit.png',
      supplierId: 'S002',
    ),
    Product(
      id: '003',
      name: 'Benang Polyester',
      supplier: 'Toko kain Merdeka',
      price: '75,000',
      stock: 7,
      category: ProductCategory.Benang,
      status: StockStatus.Habis,
      icon: 'assets/icons/ic_benang.png',
      supplierId: 'S003',
    ),
  ];

  // Daftar produk yang akan ditampilkan (setelah difilter)
  late RxList<Product> filteredProducts;

  @override
  void onInit() {
    super.onInit();
    // Inisialisasi daftar yang difilter dengan semua produk
    filteredProducts = allProducts.obs;
    // Menambahkan listener agar daftar produk diperbarui saat chip berubah
    ever(selectedChipIndex, (_) => filterProductList());
  }

  // Fungsi untuk mengubah chip yang aktif
  void changeChipIndex(int index) {
    selectedChipIndex.value = index;
  }

  // Logika untuk memfilter produk
  void filterProductList() {
    String selectedCategory = filterChips[selectedChipIndex.value];
    if (selectedCategory == 'Semua') {
      filteredProducts.value = allProducts;
    } else {
      filteredProducts.value = allProducts.where((product) {
        // Mencocokkan string dari chip dengan enum Kategori
        return product.category.name.toLowerCase() ==
            selectedCategory.toLowerCase();
      }).toList();
    }
  }

  // Navigasi ke halaman Tambah Produk baru
  void goToAddProduct() {
    Get.toNamed('/add-product');
  }

  // Navigasi ke halaman Update Stok, kirim data produk
  void goToUpdateStock(Product product) {
    Get.toNamed('/update-stock', arguments: product);
  }

  // Navigasi ke halaman Buat Pesanan (misalnya, untuk menambahkan item)
  void goToCreateOrder(Product product) {
    // Anda bisa mengirim product sebagai argumen jika halaman CreateOrder
    // bisa menerimanya untuk pra-seleksi
    Get.toNamed('/create-order', arguments: product);
    Get.snackbar(
      "Info",
      "Menambahkan ${product.name} ke pesanan baru (implementasi detail diperlukan).",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Data untuk kartu ringkasan
  int get totalProduk => allProducts.length;
  int get stokMenipis => allProducts
      .where(
        (p) => p.status == StockStatus.Menipis || p.status == StockStatus.Habis,
      )
      .length;
  int get totalKategori =>
      ProductCategory.values.length - 1; // Kurangi 'Lainnya'
}
