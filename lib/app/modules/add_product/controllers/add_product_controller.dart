import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/inventory/controllers/inventory_controller.dart';

class AddProductController extends GetxController {
  final formKey = GlobalKey<FormState>();
  late TextEditingController nameC;
  late TextEditingController supplierC;
  late TextEditingController priceC;
  late TextEditingController stockC;

  @override
  void onInit() {
    super.onInit();
    nameC = TextEditingController();
    supplierC = TextEditingController();
    priceC = TextEditingController();
    stockC = TextEditingController();
  }

  @override
  void onClose() {
    nameC.dispose();
    supplierC.dispose();
    priceC.dispose();
    stockC.dispose();
    super.onClose();
  }

  void saveProduct() {
    if (formKey.currentState!.validate()) {
      String name = nameC.text;
      print("Menyimpan produk baru: $name");

      try {
        final InventoryController inventoryController = Get.find();
        inventoryController.filterProductList();
      } catch (e) {
        print("InventoryController tidak ditemukan: $e");
      }

      Get.back();
      Get.snackbar(
        "Berhasil",
        "Produk '$name' berhasil ditambahkan.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
