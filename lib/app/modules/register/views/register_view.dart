import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF4A43EC);
    const Color secondaryColor = Color(0xFF8C49F3);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [primaryColor, secondaryColor],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 50.0,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(),
                const SizedBox(height: 30),
                _buildFormCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.storefront_outlined,
            color: Color(0xFF4A43EC),
            size: 48,
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          "Daftar UMKM",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "Bergabung dengan ribuan UMKM lainnya",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildFormCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            "Buat Akun Baru",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          _buildTextField(
            controller.businessNameC,
            "Nama Usaha",
            Icons.store_outlined,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller.ownerNameC,
            "Nama Pemilik",
            Icons.person_outline,
          ),
          const SizedBox(height: 16),
          _buildTextField(controller.emailC, "Email", Icons.email_outlined),
          const SizedBox(height: 16),
          _buildTextField(
            controller.whatsappC,
            "Nomor WhatsApp",
            Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller.addressC,
            "Alamat Usaha",
            Icons.location_on_outlined,
          ),
          const SizedBox(height: 16),
          _buildDropdown(),
          const SizedBox(height: 16),
          _buildPasswordField(
            controller.passwordC,
            "Password",
            controller.isPasswordHidden,
          ),
          const SizedBox(height: 16),
          _buildPasswordField(
            controller.confirmPasswordC,
            "Konfirmasi Password",
            controller.isConfirmPasswordHidden,
          ),
          const SizedBox(height: 20),
          _buildAgreementCheckbox(),
          const SizedBox(height: 24),
          _buildSubmitButton(),
          const SizedBox(height: 16),
          _buildLoginLink(),
        ],
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController ctrl,
    String label,
    IconData icon, {
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: ctrl,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.grey[600]),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Colors.grey[100],
      ),
    );
  }

  Widget _buildPasswordField(
    TextEditingController ctrl,
    String label,
    RxBool isHidden,
  ) {
    return Obx(
      () => TextField(
        controller: ctrl,
        obscureText: isHidden.value,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(Icons.lock_outline, color: Colors.grey[600]),
          suffixIcon: IconButton(
            icon: Icon(
              isHidden.value ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey[600],
            ),
            onPressed: () => isHidden.value = !isHidden.value,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.grey[100],
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return Obx(
      () => DropdownButtonFormField<String>(
        value: controller.selectedBusinessType.value,
        items: controller.businessTypes
            .map((type) => DropdownMenuItem(value: type, child: Text(type)))
            .toList(),
        onChanged: (value) {
          controller.selectedBusinessType.value = value;
        },
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.grey[100],
        ),
        hint: const Text("Pilih Jenis Usaha"),
      ),
    );
  }

  Widget _buildAgreementCheckbox() {
    const linkStyle = TextStyle(
      color: Colors.blue,
      decoration: TextDecoration.underline,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(
          () => Checkbox(
            value: controller.isAgreed.value,
            onChanged: (value) => controller.isAgreed.value = value ?? false,
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 12.0),
            child: Text.rich(
              TextSpan(
                text: "Saya setuju dengan ",
                style: TextStyle(color: Colors.grey[600]),
                children: [
                  TextSpan(
                    text: "syarat dan ketentuan",
                    style: linkStyle,
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => print("Syarat & Ketentuan diklik"),
                  ),
                  const TextSpan(text: " serta "),
                  TextSpan(
                    text: "kebijakan privasi",
                    style: linkStyle,
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => print("Kebijakan Privasi diklik"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return ElevatedButton(
      onPressed: controller.register,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF4A43EC),
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: const Text(
        "Daftar Sekarang",
        style: TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Sudah punya akun? ", style: TextStyle(color: Colors.grey[600])),
        TextButton(
          onPressed: () {
            Get.toNamed('/login');
          },
          child: const Text(
            "Masuk di sini",
            style: TextStyle(
              color: Color(0xFF4A43EC),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
