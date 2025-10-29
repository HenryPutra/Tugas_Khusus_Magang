// lib/app/modules/inventory/product_model.dart

enum StockStatus { Aman, Menipis, Habis }

enum ProductCategory { Kain, Aksesoris, Kulit, Benang, Tools, Lainnya }

class Product {
  final String id;
  final String name;
  final String supplier;
  final String price;
  final int stock;
  final ProductCategory category;
  final StockStatus status;
  final String icon;
  final String supplierId;

  Product({
    required this.id,
    required this.name,
    required this.supplier,
    required this.price,
    required this.stock,
    required this.category,
    required this.status,
    required this.icon,
    required this.supplierId,
  });
}
