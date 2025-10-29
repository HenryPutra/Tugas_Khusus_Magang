// lib/app/modules/order/order_model.dart

enum OrderStatus { Pending, Proses, Kirim, Selesai }

class Order {
  final String id;
  final String supplier;
  final int itemCount;
  final String price;
  final String date;
  final OrderStatus status;

  Order({
    required this.id,
    required this.supplier,
    required this.itemCount,
    required this.price,
    required this.date,
    required this.status,
  });
}
