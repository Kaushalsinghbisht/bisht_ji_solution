import 'package:get/get.dart';
import '../routes/app_pages.dart';

class DashboardController extends GetxController {
  static const int nestedKey = 1;

  var tabIndex = 0.obs;



  void changeTabIndex(int index) {
      tabIndex.value = index;
  }

  String getInitialRoute() {
    return Routes.home;
  }
}