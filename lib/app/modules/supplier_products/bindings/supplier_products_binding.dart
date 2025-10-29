import 'package:get/get.dart';

import '../controllers/supplier_products_controller.dart';

class SupplierProductsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SupplierProductsController>(
      () => SupplierProductsController(),
    );
  }
}
