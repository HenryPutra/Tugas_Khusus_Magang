import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileController extends GetxController {
  final formKey = GlobalKey<FormState>();
  // Controllers untuk setiap field
  late TextEditingController businessNameC;
  late TextEditingController ownerNameC;
  late TextEditingController emailC;
  late TextEditingController whatsappC;
  late TextEditingController addressC;

  @override
  void onInit() {
    super.onInit();
    // Isi dengan data awal (misalnya dari API atau state)
    businessNameC = TextEditingController(text: "Toko Fashion Vye");
    ownerNameC = TextEditingController(text: "Henry Putra");
    emailC = TextEditingController(text: "henry.putra@example.com");
    whatsappC = TextEditingController(text: "081234567890");
    addressC = TextEditingController(text: "Jl. Merdeka No. 10, Jakarta");
  }

  @override
  void onClose() {
    businessNameC.dispose();
    ownerNameC.dispose();
    emailC.dispose();
    whatsappC.dispose();
    addressC.dispose();
    super.onClose();
  }

  void saveProfile() {
    if (formKey.currentState!.validate()) {
      // Logika untuk menyimpan perubahan ke API
      print("Menyimpan profil...");
      Get.back(); // Kembali ke halaman profil
      Get.snackbar(
        "Berhasil",
        "Profil berhasil diperbarui.",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
