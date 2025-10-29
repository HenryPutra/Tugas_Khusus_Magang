import 'package:get/get.dart';

import '../controllers/update_stock_controller.dart';

class UpdateStockBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UpdateStockController>(
      () => UpdateStockController(),
    );
  }
}
