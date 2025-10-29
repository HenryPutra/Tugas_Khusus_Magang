import 'package:get/get.dart';

import '../controllers/backup_data_controller.dart';

class BackupDataBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BackupDataController>(
      () => BackupDataController(),
    );
  }
}
