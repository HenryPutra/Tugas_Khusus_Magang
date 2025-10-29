import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Kita butuh 'GetSingleTickerProviderStateMixin' untuk vsync dari TabController
class NotificationController extends GetxController
    with GetSingleTickerProviderStateMixin {
  // List dari tab yang akan ditampilkan
  final List<Tab> myTabs = <Tab>[
    const Tab(text: 'Semua'),
    const Tab(text: 'Alert'),
    const Tab(text: 'Pesanan'),
    const Tab(text: 'Harga'),
    const Tab(text: 'Info'),
  ];

  late TabController tabController;

  @override
  void onInit() {
    super.onInit();
    // Inisialisasi TabController
    tabController = TabController(vsync: this, length: myTabs.length);
  }

  @override
  void onClose() {
    // Hapus controller dari memori
    tabController.dispose();
    super.onClose();
  }

  // Fungsi untuk tombol "Tandai Semua Dibaca"
  void markAllAsRead() {
    Get.snackbar(
      "Berhasil",
      "Semua notifikasi ditandai sebagai dibaca.",
      snackPosition: SnackPosition.BOTTOM,
    );
    // Tambahkan logika Anda di sini
  }
}
