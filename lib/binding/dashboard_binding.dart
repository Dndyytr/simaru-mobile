import 'package:get/get.dart';

import '../controllers/booking_controller.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/profile_controller.dart';
import '../controllers/rooms_controller.dart';
import '../controllers/schedule_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(DashboardController.new);
    Get.lazyPut<RoomsController>(RoomsController.new);
    Get.lazyPut<BookingController>(BookingController.new);
    Get.lazyPut<ScheduleController>(ScheduleController.new);
    Get.lazyPut<ProfileController>(ProfileController.new);
  }
}
