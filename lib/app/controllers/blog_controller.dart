import 'package:get/get.dart';
import 'home_controller.dart';

class BlogController extends GetxController {
  final _allPosts = <Map<String, dynamic>>[].obs;

  final Rx<Map<String, dynamic>?> _featuredPost = Rx(null);
  Map<String, dynamic>? get featuredPost => _featuredPost.value;

  final _filteredPosts = <Map<String, dynamic>>[].obs;
  List<Map<String, dynamic>> get filteredPosts => _filteredPosts;

  final _selectedCategory = 'All'.obs;
  String get selectedCategory => _selectedCategory.value;

  final List<String> categories = [
    'All',
    'Development',
    'Marketing',
    'Design',
    'Business'
  ];

  @override
  void onInit() {
    final homeController = Get.find<HomeController>();
    // Add author details to posts for the detailed blog view
    final detailedPosts = homeController.blogPosts.map((post) {
      String authorName = "Rajesh Sharma";
      String authorImage = "assets/images/testimonials/person1.jpg";
      if (post['category'] == 'Marketing') {
        authorName = "Priya Patel";
        authorImage = "assets/images/testimonials/person2.jpg";
      } else if (post['category'] == 'Design' || post['category'] == 'Business') {
        authorName = "Amit Singh";
        authorImage = "assets/images/testimonials/person3.jpg";
      }
      return {
        ...post,
        'author': authorName,
        'authorImage': authorImage,
      };
    }).toList();

    _allPosts.assignAll(detailedPosts);
    if (_allPosts.isNotEmpty) {
      _featuredPost.value = _allPosts.first;
      // Show all other posts, not excluding the featured one
      _filteredPosts.assignAll(_allPosts);
    }
    super.onInit();
  }

  void filterPosts(String category) {
    _selectedCategory.value = category;
    if (category == 'All') {
      _filteredPosts.assignAll(_allPosts);
    } else {
      _filteredPosts.assignAll(_allPosts
          .where((post) => post['category'] == category)
          .toList());
    }
  }
}