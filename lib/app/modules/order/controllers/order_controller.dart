import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/order/order_model.dart';

class OrderController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  final List<Tab> myTabs = <Tab>[
    const Tab(text: 'Semua'),
    const Tab(text: 'Pending'),
    const Tab(text: 'Proses'),
    const Tab(text: 'Kirim'),
    const Tab(text: 'Selesai'),
  ];

  // Master list of orders
  final allOrders = <Order>[
    Order(
      id: '#001',
      supplier: 'Toko Kain Merdeka',
      itemCount: 3,
      price: '450,000',
      date: '2024-01-15',
      status: OrderStatus.Selesai,
    ),
    Order(
      id: '#002',
      supplier: 'CV Manik Indah',
      itemCount: 2,
      price: '275,000',
      date: '2024-01-14',
      status: OrderStatus.Kirim,
    ),
    Order(
      id: '#003',
      supplier: 'Supplier Kulit Jaya',
      itemCount: 5,
      price: '850,000',
      date: '2024-01-13',
      status: OrderStatus.Proses,
    ),
    Order(
      id: '#004',
      supplier: 'Supplier Kulit Jaya',
      itemCount: 5,
      price: '850,000',
      date: '2024-01-12',
      status: OrderStatus.Pending,
    ),
  ].obs;

  // Filtered lists
  var pendingOrders = <Order>[].obs;
  var prosesOrders = <Order>[].obs;
  var kirimOrders = <Order>[].obs;
  var selesaiOrders = <Order>[].obs;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(vsync: this, length: myTabs.length);
    // Initialize filtered lists
    filterLists();
  }

  void filterLists() {
    pendingOrders.value = allOrders
        .where((o) => o.status == OrderStatus.Pending)
        .toList();
    prosesOrders.value = allOrders
        .where((o) => o.status == OrderStatus.Proses)
        .toList();
    kirimOrders.value = allOrders
        .where((o) => o.status == OrderStatus.Kirim)
        .toList();
    selesaiOrders.value = allOrders
        .where((o) => o.status == OrderStatus.Selesai)
        .toList();
  }

  // Fungsi untuk tombol "Pesan Lagi"
  void reOrder(Order order) {
    // Di aplikasi nyata, Anda akan memanggil API di sini
    // Untuk sekarang, kita akan tampilkan notifikasi
    print("Memesan lagi: ${order.id}");
    Get.snackbar(
      "Berhasil Dipesan",
      "Pesanan ${order.id} (${order.supplier}) telah dipesan lagi.",
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
