import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../controllers/about_controller.dart';
import '../controllers/services_controller.dart';
import '../controllers/contact_controller.dart';
import '../controllers/privacy_controller.dart';
import '../controllers/portfolio_controller.dart';
import '../controllers/blog_controller.dart';

class AppBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController(), fenix: true);
    Get.lazyPut(() => AboutController(), fenix: true);
    Get.lazyPut(() => ServicesController(), fenix: true);
    Get.lazyPut(() => ContactController(), fenix: true);
    Get.lazyPut(() => PrivacyController(), fenix: true);
    Get.lazyPut(() => PortfolioController(), fenix: true);
    Get.lazyPut(() => BlogController(), fenix: true);
  }
}