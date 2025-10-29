import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fesyen_umkm/app/modules/analytics/views/analytics_view.dart';
import 'package:fesyen_umkm/app/modules/dashboard/views/dashboard_view.dart';
import 'package:fesyen_umkm/app/modules/inventory/views/inventory_view.dart';
import 'package:fesyen_umkm/app/modules/supplier/views/supplier_view.dart';
import 'package:fesyen_umkm/app/widgets/custom_bottom_navbar.dart';

import '../controllers/root_controller.dart';

class RootView extends GetView<RootController> {
  const RootView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack menjaga state setiap halaman saat berpindah tab
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: const [
            DashboardView(),
            InventoryView(), // Ganti dengan view Anda
            SupplierView(), // Ganti dengan view Anda
            AnalyticsView(), // Ganti dengan view Anda
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => CustomBottomNavbar(
          selectedIndex: controller.selectedIndex.value,
          onTap: controller.changeIndex,
        ),
      ),
    );
  }
}
