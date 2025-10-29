import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/business_info_controller.dart';

class BusinessInfoView extends GetView<BusinessInfoController> {
  const BusinessInfoView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          'Informasi Usaha',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          InfoTile(
            icon: Icons.store_outlined,
            title: "Nama Usaha",
            value: "Toko Fashion Vye",
          ),
          InfoTile(
            icon: Icons.person_outline,
            title: "Nama Pemilik",
            value: "Henry Putra",
          ),
          InfoTile(
            icon: Icons.email_outlined,
            title: "Email",
            value: "henry.putra@example.com",
          ),
          InfoTile(
            icon: Icons.phone_outlined,
            title: "Nomor WhatsApp",
            value: "081234567890",
          ),
          InfoTile(
            icon: Icons.location_on_outlined,
            title: "Alamat Usaha",
            value: "Jl. Merdeka No. 10, Jakarta",
          ),
          InfoTile(
            icon: Icons.category_outlined,
            title: "Jenis Usaha",
            value: "Fashion",
          ),
          InfoTile(
            icon: Icons.calendar_today_outlined,
            title: "Bergabung Sejak",
            value: "Januari 2024",
          ),
        ],
      ),
    );
  }
}

class InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const InfoTile({
    Key? key,
    required this.icon,
    required this.title,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0.5,
      child: ListTile(
        leading: Icon(icon, color: Colors.grey[700]),
        title: Text(
          title,
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),
        subtitle: Text(
          value,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
