// Kode BARU (Benar)
import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/analytics/controllers/analytics_controller.dart';
import 'package:fesyen_umkm/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:fesyen_umkm/app/modules/inventory/controllers/inventory_controller.dart';
import 'package:fesyen_umkm/app/modules/supplier/controllers/supplier_controller.dart';

import '../controllers/root_controller.dart';

class RootBinding extends Bindings {
  @override
  void dependencies() {
    // Gunakan Get.put() agar controller-nya permanen
    Get.put(RootController());

    // Biarkan controller untuk setiap tab tetap lazyPut agar efisien
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<InventoryController>(() => InventoryController());
    Get.lazyPut<SupplierController>(() => SupplierController());
    Get.lazyPut<AnalyticsController>(() => AnalyticsController());
    Get.lazyPut<SupplierController>(() => SupplierController());
    Get.lazyPut<AnalyticsController>(() => AnalyticsController());
  }
}
