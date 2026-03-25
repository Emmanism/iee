import 'package:get/get.dart';

import '../../dashboard/controllers/dashboard_controller.dart';
import '../../orders/controllers/orders_controller.dart';
import '../controllers/wrapper_controller.dart';

class WrapperBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WrapperController>(() => WrapperController());
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<OrdersController>(() => OrdersController());
  }
}
