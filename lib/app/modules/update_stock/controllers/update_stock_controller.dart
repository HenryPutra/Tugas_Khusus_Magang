import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/inventory/product_model.dart';
// Import controller inventory untuk refresh list (opsional)
import 'package:fesyen_umkm/app/modules/inventory/controllers/inventory_controller.dart';

class UpdateStockController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final Rxn<Product> product = Rxn<Product>();
  late TextEditingController stockC;

  @override
  void onInit() {
    super.onInit();
    stockC = TextEditingController();
    // Ambil data produk dari argumen
    if (Get.arguments != null) {
      product.value = Get.arguments as Product;
      stockC.text =
          product.value?.stock.toString() ?? '0'; // Isi field stok awal
    }
  }

  @override
  void onClose() {
    stockC.dispose();
    super.onClose();
  }

  void updateStock() {
    if (formKey.currentState!.validate()) {
      // Logika untuk mengirim update stok ke API
      String newStock = stockC.text;
      String productName = product.value?.name ?? 'Produk';
      print("Update stok $productName menjadi $newStock");

      // Opsional: Refresh daftar inventory jika Anda mau
      try {
        final InventoryController inventoryController = Get.find();
        // inventoryController.fetchProducts(); // Ganti dengan fungsi refresh Anda
        inventoryController.filterProductList(); // Atau filter ulang data dummy
      } catch (e) {
        print("InventoryController tidak ditemukan: $e");
      }

      Get.back(); // Kembali ke halaman inventory
      Get.snackbar(
        "Berhasil",
        "Stok $productName berhasil diperbarui.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
