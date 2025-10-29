import 'package:get/get.dart';
// Import model Anda
import 'package:fesyen_umkm/app/modules/supplier/supplier_model.dart'; // Ganti path jika perlu
import 'package:fesyen_umkm/app/modules/inventory/product_model.dart'; // Ganti path jika perlu

class SupplierProductsController extends GetxController {
  final Rxn<Supplier> supplier = Rxn<Supplier>();
  final RxList<Product> supplierProducts = <Product>[].obs;

  // Data produk lengkap (Contoh - Idealnya ini difetch atau dari state global)
  final List<Product> _allProducts = [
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

  @override
  void onInit() {
    super.onInit();
    // Ambil data supplier dari argumen
    if (Get.arguments != null) {
      supplier.value = Get.arguments as Supplier;
      _loadSupplierProducts();
    }
  }

  void _loadSupplierProducts() {
    if (supplier.value != null) {
      supplierProducts.value = _allProducts
          .where((p) => p.supplierId == supplier.value!.id)
          .toList();
    }
  }
}

// Pastikan model Product memiliki supplierId
// Jika belum, tambahkan extension ini (atau modifikasi model Product):
extension ProductExtension on Product {
  String get supplierId {
    if (supplier == 'Toko kain Merdeka') return 'S001';
    if (supplier == 'CV Manik Indah') return 'S002';
    if (supplier == 'Supplier Kulit Jaya') return 'S003';
    return '';
  }
}
