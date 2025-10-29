import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/order/order_model.dart';
import '../controllers/order_controller.dart';

class OrderView extends GetView<OrderController> {
  const OrderView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9), // Latar belakang abu-abu muda
      appBar: _buildAppBar(context),
      body: TabBarView(
        controller: controller.tabController,
        children: [
          _buildOrderList(controller.allOrders),
          _buildOrderList(controller.pendingOrders),
          _buildOrderList(controller.prosesOrders),
          _buildOrderList(controller.kirimOrders),
          _buildOrderList(controller.selesaiOrders),
        ],
      ),
    );
  }

  // WIDGET UNTUK APP BAR + TAB BAR
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    const Color primaryColor = Color(0xFF4A43EC);
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.close, color: Colors.black),
        onPressed: () => Get.back(),
      ),
      title: const Text(
        'Pesanan',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ElevatedButton.icon(
            onPressed: () {
              Get.toNamed('/create-order');
            },
            icon: const Icon(Icons.add, size: 20),
            label: const Text("Buat"),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ],
      bottom: TabBar(
        controller: controller.tabController,
        tabs: controller.myTabs,
        isScrollable: true,
        labelColor: primaryColor,
        unselectedLabelColor: Colors.grey[600],
        indicatorColor: primaryColor,
        indicatorWeight: 3.0,
        labelStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  // WIDGET UNTUK MENAMPILKAN LIST PESANAN
  Widget _buildOrderList(List<Order> orders) {
    if (orders.isEmpty) {
      return const Center(child: Text("Tidak ada pesanan."));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        return _buildOrderItemCard(orders[index]);
      },
    );
  }

  // WIDGET TEMPLATE UNTUK SATU KARTU PESANAN
  Widget _buildOrderItemCard(Order order) {
    const Color primaryColor = Color(0xFF4A43EC);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Baris 1: ID, Status, Tanggal
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      order.id,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildStatusTag(order.status),
                  ],
                ),
                Text(
                  order.date,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Baris 2: Nama Supplier & Jumlah Item
            Text(
              order.supplier,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              "${order.itemCount} items",
              style: TextStyle(color: Colors.grey[700], fontSize: 14),
            ),
            const SizedBox(height: 12),
            // Baris 3: Harga & Tombol
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Rp ${order.price}",
                  style: const TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: () {
                        Get.toNamed('/order-detail', arguments: order);
                      },
                      child: const Text("Detail"),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey[400]!),
                        foregroundColor: Colors.black,
                      ),
                    ),
                    // Hanya tampilkan tombol "Pesan Lagi" jika status Selesai
                    if (order.status == OrderStatus.Selesai)
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: ElevatedButton(
                          onPressed: () {
                            controller.reOrder(order);
                          },
                          child: const Text("Pesan Lagi"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const Divider(height: 24),
            // Baris 4: Status Tracker
            _buildStatusTracker(order.status),
          ],
        ),
      ),
    );
  }

  // WIDGET UNTUK TAG STATUS
  Widget _buildStatusTag(OrderStatus status) {
    String text;
    Color color;
    switch (status) {
      case OrderStatus.Selesai:
        text = "Selesai";
        color = Colors.green;
        break;
      case OrderStatus.Kirim:
        text = "Dikirim";
        color = Colors.blue;
        break;
      case OrderStatus.Proses:
        text = "Proses";
        color = Colors.orange;
        break;
      case OrderStatus.Pending:
        text = "Pending";
        color = Colors.grey;
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  // WIDGET UNTUK STATUS TRACKER DI BAWAH
  Widget _buildStatusTracker(OrderStatus status) {
    // Logika untuk menentukan step mana yang aktif
    bool dikonfirmasi =
        status == OrderStatus.Pending ||
        status == OrderStatus.Proses ||
        status == OrderStatus.Kirim ||
        status == OrderStatus.Selesai;
    bool diproses =
        status == OrderStatus.Proses ||
        status == OrderStatus.Kirim ||
        status == OrderStatus.Selesai;
    bool dikirim = status == OrderStatus.Kirim || status == OrderStatus.Selesai;
    bool selesai = status == OrderStatus.Selesai;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatusStep(
          "Dikonfirmasi",
          dikonfirmasi ? const Color(0xFF4A43EC) : Colors.grey[400]!,
        ),
        _buildStatusStep(
          "Diproses",
          diproses ? const Color(0xFF4A43EC) : Colors.grey[400]!,
        ),
        _buildStatusStep(
          "Dikirim",
          dikirim ? const Color(0xFF4A43EC) : Colors.grey[400]!,
        ),
        _buildStatusStep("Selesai", selesai ? Colors.green : Colors.grey[400]!),
      ],
    );
  }

  // WIDGET TEMPLATE UNTUK SATU STEP DI TRACKER
  Widget _buildStatusStep(String title, Color color) {
    return Row(
      children: [
        Icon(Icons.circle, size: 12, color: color),
        const SizedBox(width: 6),
        Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
