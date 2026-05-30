import 'package:get/get.dart';
import 'package:bisht_ji_solution/app/bindings/dashboard_binding.dart';
import 'package:bisht_ji_solution/app/views/dashboard/dashboard_view.dart';
import '../bindings/app_bindings.dart';
import '../views/about_view.dart';
import '../views/contact/contact_view.dart';
import '../views/home/home_view.dart';
import '../views/privacy_view.dart';
import '../views/portfolio/portfolio_view.dart';
import '../views/blog/blog_view.dart';
import '../views/services_view.dart';
part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.dashboard;

  static final routes = [
    // Main Dashboard Route with its children
    GetPage(
        name: _Paths.dashboard, // This is '/'
        page: () => const DashboardView(),
        binding: DashboardBinding(),
        bindings: [AppBinding()],
        children: [
          // FIX: The names are back to using the absolute paths from _Paths
          GetPage(name: _Paths.home, page: () => const HomeView()),
          GetPage(name: _Paths.about, page: () => const AboutView()),
          GetPage(name: _Paths.services, page: () => const ServicesView()),
          GetPage(name: _Paths.portfolio, page: () => const PortfolioView()),
          GetPage(name: _Paths.blog, page: () => const BlogView()),
          GetPage(name: _Paths.contact, page: () => ContactView()),
        ]),
    // Privacy can be a separate page outside the main layout
    GetPage(
      name: _Paths.privacy,
      page: () => const PrivacyView(),
      binding: AppBinding(),
    ),
  ];
}