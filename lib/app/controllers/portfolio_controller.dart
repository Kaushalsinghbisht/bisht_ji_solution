import 'package:get/get.dart';
import 'home_controller.dart';

class PortfolioController extends GetxController {
  final _portfolioItems = <Map<String, dynamic>>[].obs;

  final _filteredPortfolio = <Map<String, dynamic>>[].obs;
  List<Map<String, dynamic>> get filteredPortfolio => _filteredPortfolio;

  final _selectedCategory = 'All'.obs;
  String get selectedCategory => _selectedCategory.value;

  final List<String> categories = [
    'All',
    'Mobile App',
    'Web Development',
    'Recruitment',
    'Marketing'
  ];

  final List<Map<String, dynamic>> caseStudies = [
    {
      'title': 'Case Study: Enterprise FinTech App',
      'image': 'assets/images/portfolio/health.jpg',
      'category': 'Mobile App',
      'client': 'Global Finance Corp',
      'challenge': 'GFC needed a scalable, zero-latency mobile platform to handle millions of transactions across borders securely.',
      'solution': 'We deployed an agile squad of top Flutter engineers to architect a robust, beautiful cross-platform application interconnected with Node.js microservices.',
      'results': ['Zero Security Breaches', '4.9 App Store Rating', '300% Growth in Digital Transactions'],
    },
    {
      'title': 'Case Study: HR Talent Acquisition Scaling',
      'image': 'assets/images/portfolio/corporate.jpg',
      'category': 'Recruitment',
      'client': 'NextGen Innovators',
      'challenge': 'NextGen was expanding rapidly but bleeding capital trying to find top 1% engineers for their internal teams.',
      'solution': 'Our Recruitment division took over their staffing pipeline, sourcing elite remote talent globally and cutting overhead.',
      'results': ['20+ Senior Devs Placed', '50% Reduction in Hiring Time', '98% Retention Rate'],
    }
  ];

  @override
  void onInit() {
    // Get portfolio data from HomeController to avoid duplication
    final homeController = Get.find<HomeController>();
    _portfolioItems.assignAll(homeController.portfolioItems);
    filterPortfolio('All');
    super.onInit();
  }

  void filterPortfolio(String category) {
    _selectedCategory.value = category;
    if (category == 'All') {
      _filteredPortfolio.assignAll(_portfolioItems);
    } else {
      _filteredPortfolio.assignAll(_portfolioItems
          .where((item) => item['category'] == category)
          .toList());
    }
  }
}