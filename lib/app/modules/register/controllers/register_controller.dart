import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  // Controllers untuk setiap text field
  late TextEditingController businessNameC;
  late TextEditingController ownerNameC;
  late TextEditingController emailC;
  late TextEditingController whatsappC;
  late TextEditingController addressC;
  late TextEditingController passwordC;
  late TextEditingController confirmPasswordC;

  // State untuk dropdown jenis usaha
  final List<String> businessTypes = [
    'Kuliner',
    'Fashion',
    'Jasa',
    'Kerajinan',
    'Lainnya',
  ];
  var selectedBusinessType = Rxn<String>(); // Rxn agar bisa null

  // State untuk checkbox persetujuan
  var isAgreed = false.obs;

  // State untuk visibilitas password
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  @override
  void onInit() {
    super.onInit();
    businessNameC = TextEditingController();
    ownerNameC = TextEditingController();
    emailC = TextEditingController();
    whatsappC = TextEditingController();
    addressC = TextEditingController();
    passwordC = TextEditingController();
    confirmPasswordC = TextEditingController();
  }

  @override
  void onClose() {
    businessNameC.dispose();
    ownerNameC.dispose();
    emailC.dispose();
    whatsappC.dispose();
    addressC.dispose();
    passwordC.dispose();
    confirmPasswordC.dispose();
    super.onClose();
  }

  void register() {
    // 1. Cek checkbox persetujuan
    if (!isAgreed.value) {
      Get.snackbar(
        'Gagal',
        'Anda harus menyetujui syarat dan ketentuan.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // 2. Cek apakah semua field terisi
    if (businessNameC.text.isEmpty ||
        ownerNameC.text.isEmpty ||
        emailC.text.isEmpty ||
        whatsappC.text.isEmpty ||
        addressC.text.isEmpty ||
        selectedBusinessType.value == null ||
        passwordC.text.isEmpty ||
        confirmPasswordC.text.isEmpty) {
      Get.snackbar(
        'Gagal',
        'Semua kolom wajib diisi.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // 3. Cek apakah password cocok
    if (passwordC.text != confirmPasswordC.text) {
      Get.snackbar(
        'Gagal',
        'Konfirmasi password tidak cocok.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // Jika semua validasi lolos
    print("Pendaftaran Berhasil!");
    print("Nama Usaha: ${businessNameC.text}");
    print("Jenis Usaha: ${selectedBusinessType.value}");

    Get.snackbar(
      'Berhasil',
      'Akun Anda berhasil dibuat.',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    // Arahkan ke halaman login setelah berhasil
    Get.offAllNamed('/login');
  }
}
