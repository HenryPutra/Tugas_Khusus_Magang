import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/supplier/supplier_model.dart';
import 'package:fesyen_umkm/app/modules/inventory/product_model.dart';

class CreateOrderController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final RxList<Supplier> allSuppliers = <Supplier>[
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
  ].obs;

  final List<Product> _allProducts = [
    // Data produk lengkap (contoh)
    Product(
      id: 'P001',
      name: 'Kain Katun Premium',
      supplier: 'Toko kain Merdeka',
      price: '45,000',
      stock: 150,
      category: ProductCategory.Kain,
      status: StockStatus.Aman,
      icon: '',
      supplierId: 'S001',
    ),
    Product(
      id: 'P002',
      name: 'Benang Polyester',
      supplier: 'Toko kain Merdeka',
      price: '75,000',
      stock: 7,
      category: ProductCategory.Benang,
      status: StockStatus.Habis,
      icon: '',
      supplierId: 'S001',
    ),
    Product(
      id: 'P003',
      name: 'Kancing Kayu',
      supplier: 'CV Manik Indah',
      price: '5,000',
      stock: 500,
      category: ProductCategory.Aksesoris,
      status: StockStatus.Aman,
      icon: '',
      supplierId: 'S002',
    ),
    Product(
      id: 'P004',
      name: 'Resleting YKK',
      supplier: 'CV Manik Indah',
      price: '10,000',
      stock: 250,
      category: ProductCategory.Aksesoris,
      status: StockStatus.Aman,
      icon: '',
      supplierId: 'S002',
    ),
    Product(
      id: 'P005',
      name: 'Kulit Sintesis',
      supplier: 'Supplier Kulit Jaya',
      price: '25,000',
      stock: 50,
      category: ProductCategory.Kulit,
      status: StockStatus.Menipis,
      icon: '',
      supplierId: 'S003',
    ),
    Product(
      id: 'P006',
      name: 'Kulit Asli (Lembaran)',
      supplier: 'Supplier Kulit Jaya',
      price: '150,000',
      stock: 20,
      category: ProductCategory.Kulit,
      status: StockStatus.Menipis,
      icon: '',
      supplierId: 'S003',
    ),
  ];

  // --- State untuk Form ---
  final Rxn<Supplier> selectedSupplier = Rxn<Supplier>();
  final RxList<Product> availableProducts = <Product>[].obs;

  // Menyimpan produk yang dipilih: Map<productId, quantity>
  final RxMap<String, int> selectedProducts = <String, int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    // Di sini Anda bisa fetch data supplier dari API jika perlu
  }

  // Dipanggil saat supplier di dropdown berubah
  void selectSupplier(Supplier? supplier) {
    selectedSupplier.value = supplier;
    selectedProducts.clear(); // Kosongkan pilihan produk saat ganti supplier
    if (supplier != null) {
      // Filter produk berdasarkan supplierId
      availableProducts.value = _allProducts
          .where((p) => p.supplierId == supplier.id)
          .toList();
    } else {
      availableProducts.clear(); // Kosongkan jika tidak ada supplier dipilih
    }
  }

  // Menambah atau mengurangi jumlah produk
  void incrementQuantity(String productId) {
    selectedProducts[productId] = (selectedProducts[productId] ?? 0) + 1;
  }

  void decrementQuantity(String productId) {
    int currentQuantity = selectedProducts[productId] ?? 0;
    if (currentQuantity > 1) {
      selectedProducts[productId] = currentQuantity - 1;
    } else {
      // Hapus produk jika jumlahnya 0 atau kurang
      selectedProducts.remove(productId);
    }
  }

  // Mengecek apakah produk sudah dipilih
  bool isProductSelected(String productId) {
    return selectedProducts.containsKey(productId);
  }

  // Mendapatkan jumlah produk yang dipilih
  int getQuantity(String productId) {
    return selectedProducts[productId] ?? 0;
  }

  // Fungsi untuk menyimpan pesanan
  void createOrder() {
    // Validasi form (terutama dropdown supplier)
    if (formKey.currentState!.validate()) {
      if (selectedProducts.isEmpty) {
        Get.snackbar(
          "Gagal",
          "Pilih minimal satu produk.",
          backgroundColor: Colors.orange,
        );
        return;
      }

      // --- Logika Simpan Pesanan ---
      print("Supplier Dipilih: ${selectedSupplier.value?.name}");
      print("Produk Dipesan: ${selectedProducts}");
      // Di sini Anda akan mengirim data ke API

      Get.back(); // Kembali ke halaman list pesanan
      Get.snackbar(
        "Berhasil",
        "Pesanan baru berhasil dibuat.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}

// Tambahkan extension ini ke product_model.dart atau di sini
extension ProductExtension on Product {
  // Tambahkan supplierId jika belum ada di model asli Anda
  String get supplierId {
    // Logika untuk mendapatkan supplierId dari field 'supplier' atau field lain
    // Contoh sederhana (asumsi nama supplier unik dan cocok dengan ID):
    if (supplier == 'Toko kain Merdeka') return 'S001';
    if (supplier == 'CV Manik Indah') return 'S002';
    if (supplier == 'Supplier Kulit Jaya') return 'S003';
    return ''; // Default
  }
}
