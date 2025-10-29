import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  // Gunakan TextEditingController untuk mendapatkan value dari text field
  late TextEditingController emailController;
  late TextEditingController passwordController;

  // Gunakan RxBool agar UI bisa bereaksi terhadap perubahan status checkbox
  var rememberMe = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Inisialisasi controller saat halaman dibuka
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onClose() {
    // Hapus controller dari memori saat halaman ditutup untuk mencegah memory leak
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  // Fungsi untuk handle logic saat tombol "Masuk" ditekan
  void login() {
    String email = emailController.text;
    String password = passwordController.text;
    bool isRemembered = rememberMe.value;

    // Di sini Anda bisa menambahkan logika validasi atau API call
    print("Email: $email");
    print("Password: $password");
    print("Remember Me: $isRemembered");

    // Contoh navigasi setelah berhasil login
    Get.offAllNamed('/root');
  }
}
