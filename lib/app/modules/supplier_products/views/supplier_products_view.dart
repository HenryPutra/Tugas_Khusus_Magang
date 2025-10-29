import 'package:flutter/material.dart';
import 'package:get/get.dart';
// Import model Anda
import 'package:fesyen_umkm/app/modules/inventory/product_model.dart'; // Ganti path jika perlu
import '../controllers/supplier_products_controller.dart';
// Optional: Reuse widget dari InventoryView jika memungkinkan
// import 'package:supplychain_app/app/modules/inventory/views/inventory_view.dart';

class SupplierProductsView extends GetView<SupplierProductsController> {
  const SupplierProductsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Obx(
          () => Text(
            controller.supplier.value?.name ?? 'Produk Supplier',
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Obx(() {
        if (controller.supplierProducts.isEmpty) {
          return const Center(
            child: Text("Supplier ini tidak memiliki produk."),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.supplierProducts.length,
          itemBuilder: (context, index) {
            final product = controller.supplierProducts[index];
            // Gunakan widget yang sama/mirip dari InventoryView
            return _buildProductItemCard(product);
          },
        );
      }),
    );
  }

  // --- WIDGET CARD PRODUK (Contoh - Bisa dicopy/diimpor dari InventoryView) ---
  // Pastikan Anda meng-copy atau mengimpor _buildProductItemCard,
  // _buildStockTag, dan _buildLowStockWarning dari InventoryView ke sini
  // Atau buat file widget terpisah untuk digunakan bersama.

  // Contoh sederhana (COPY DARI InventoryView dan sesuaikan jika perlu):
  Widget _buildProductItemCard(Product product) {
    const Color primaryColor = Color(0xFF4A43EC);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                // Ikon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.widgets_outlined, color: Colors.grey[700]),
                ),
                const SizedBox(width: 12),
                // Info Produk
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Tidak perlu nama supplier di sini
                      // Text(
                      //   product.supplier,
                      //   style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      // ),
                      // const SizedBox(height: 4),
                      Text(
                        "Rp ${product.price}",
                        style: const TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
                // Stok
                _buildStockTag(product.stock, product.status),
              ],
            ),
            // Tampilkan peringatan jika stok habis/menipis
            if (product.status != StockStatus.Aman) _buildLowStockWarning(),
            const SizedBox(height: 12),
            // Tombol (Mungkin hanya perlu tombol "Tambah ke Pesanan")
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.toNamed(
                        '/create-order',
                        arguments: product,
                      ); // Langsung ke Create Order
                    },
                    icon: const Icon(Icons.add_shopping_cart, size: 18),
                    label: const Text("Pesan"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStockTag(int stock, StockStatus status) {
    Color color;
    switch (status) {
      case StockStatus.Aman:
        color = Colors.green;
        break;
      case StockStatus.Menipis:
        color = Colors.orange;
        break;
      case StockStatus.Habis:
        color = Colors.red;
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        "Stok: $stock",
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildLowStockWarning() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        color: Colors.red[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: Colors.red[700], size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              "Stok menipis! Pertimbangkan untuk reorder.",
              style: TextStyle(color: Colors.red[700], fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
