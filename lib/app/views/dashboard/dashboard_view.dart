import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bisht_ji_solution/app/controllers/dashboard_controller.dart';
import 'package:bisht_ji_solution/widgets/custom_appbar.dart';
import '../home/home_view.dart';
import '../services_view.dart';
import '../portfolio/portfolio_view.dart';
import '../about_view.dart';
import '../blog/blog_view.dart';
import '../contact/contact_view.dart';
class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The AppBar is now defined in one single place!
      appBar: CustomAppBar(
        onNavItemTapped: (index) {
          controller.changeTabIndex(index);
        },
      ),
      body: Obx(() => IndexedStack(
        index: controller.tabIndex.value,
        children: [
          const HomeView(),
          const ServicesView(),
          const PortfolioView(),
          const AboutView(),
          const BlogView(),
          ContactView(),
        ],
      )),
    );
  }
}