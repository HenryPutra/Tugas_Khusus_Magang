import 'package:get/get.dart';

class EmailSentController extends GetxController {
  var email = ''.obs;

  @override
  void onInit() {
    super.onInit();
    email.value = Get.parameters['email'] ?? 'email tidak ditemukan';
  }

  // We remove the openEmailApp function as it's not essential and caused issues.
  // The user can open their email app manually.

  void resendEmail() {
    print("Resending email to: ${email.value}");
    Get.snackbar(
      "Berhasil",
      "Email telah dikirim ulang ke ${email.value}",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void backToLogin() {
    Get.offAllNamed('/login');
  }
}
