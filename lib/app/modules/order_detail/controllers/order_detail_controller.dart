import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/order/order_model.dart';

class OrderDetailController extends GetxController {
  // Gunakan Rxn (Rx-Nullable) agar bisa menampung 'null' diawal
  final Rxn<Order> order = Rxn<Order>();

  @override
  void onInit() {
    super.onInit();
    // Ambil data 'order' yang dikirim dari halaman sebelumnya
    if (Get.arguments != null) {
      order.value = Get.arguments as Order;
    }
  }
}
