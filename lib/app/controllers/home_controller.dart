import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bisht_ji_solution/app/controllers/services_controller.dart';

class HomeController extends GetxController {

  List<Map<String, dynamic>> get services => Get.find<ServicesController>().services;

  final List<Map<String, dynamic>> portfolioItems = [
    {
      'title': 'FinTech Mobile App',
      'description': 'Award-winning iOS & Android application for seamless global transactions.',
      'image': 'assets/images/portfolio/portfolio_bg_placeholder.jpg',
      'category': 'Mobile App',
      'technologies': ['Flutter', 'Node.js', 'Firebase'],
    },
    {
      'title': 'Enterprise SaaS Portal',
      'description': 'Complex B2B web application with real-time analytics and global state management.',
      'image': 'assets/images/portfolio/ecommerce.jpg', // Placeholder
      'category': 'Web Development',
      'technologies': ['React', 'Next.js', 'PostgreSQL'],
    },
    {
      'title': 'Tech Recruitment Platform',
      'description': 'AI-driven recruitment platform connecting developers with top-tier tech firms.',
      'image': 'assets/images/portfolio/ecommerce.jpg', // Using existing asset
      'category': 'Recruitment',
      'technologies': ['Node.js', 'BullMQ', 'AWS'],
    },
    {
      'title': 'Global Brand Revival',
      'description': '360° Digital Marketing campaign driving a 4X increase in qualified B2B leads.',
      'image': 'assets/images/portfolio/ecommerce.jpg',
      'category': 'Marketing',
      'technologies': ['Google Ads', 'HubSpot', 'Meta'],
    },
    {
      'title': 'E-Learning Portal',
      'description': 'LMS for higher education with interactive courses and progress tracking.',
      'image': 'assets/images/portfolio/portfolio_bg_placeholder.jpg',
      'category': 'Web Development',
      'technologies': ['Vue.js', 'Firebase', 'Moodle'],
    },
    {
      'title': 'Health Monitoring App',
      'description': 'Real-time health tracking app with wearable integration.',
      'image': 'assets/images/portfolio/portfolio_bg_placeholder.jpg',
      'category': 'Mobile App',
      'technologies': ['Flutter', 'HealthKit', 'Google Fit'],
    },
    {
      'title': 'Crypto Exchange UI',
      'description': 'Modern, high-performance UI for a multi-currency crypto exchange.',
      'image': 'assets/images/portfolio/portfolio_bg_placeholder.jpg',
      'category': 'Web Development',
      'technologies': ['React', 'D3.js', 'WebSockets'],
    },
    {
      'title': 'AI Content Generator',
      'description': 'LLM-powered dashboard for generating enterprise marketing copy.',
      'image': 'assets/images/portfolio/portfolio_bg_placeholder.jpg',
      'category': 'Web Development',
      'technologies': ['OpenAI', 'Python', 'FastAPI'],
    },
  ];

  final List<Map<String, dynamic>> testimonials = [
    {
      'name': 'Sarah Jenkins',
      'company': 'TechFlow Innovations',
      'position': 'CTO',
      'content':
      'Bisht Ji Solution delivered our cross-platform mobile app flawlessly. The UI is breathtaking and their Flutter expertise saved us months of development time.',
      'rating': 5,
      'image': 'assets/images/testimonials/person1.jpg', // Placeholder
    },
    {
      'name': 'David Chen',
      'company': 'Global Retail Partners',
      'position': 'VP of Talent Acquisition',
      'content':
      'Their Recruitment division found us three senior Full-Stack developers within two weeks. Absolutely stellar matchmaking and understanding of technical culture.',
      'rating': 5,
      'image': 'assets/images/testimonials/person1.jpg',
    },
    {
      'name': 'Elena Rodriguez',
      'company': 'Alura Financial',
      'position': 'Marketing Director',
      'content':
      'The B2B marketing strategy they deployed revolutionized our outreach. We saw a 300% ROI on our ad spend in the first quarter alone.',
      'rating': 5,
      'image': 'assets/images/testimonials/person1.jpg', // Placeholder
    },
  ];

  final List<Map<String, dynamic>> processSteps = [
    {
      'title': 'Strategic Discovery',
      'description': 'We analyze your business objectives, target audience, and current digital footprint.',
    },
    {
      'title': 'Architecture & Design',
      'description': 'Mapping out highly scalable mobile/web architectures and pixel-perfect UIs.',
    },
    {
      'title': 'Agile Execution',
      'description': 'Rapid, sprint-based development alongside elite talent acquisition if needed.',
    },
    {
      'title': 'Growth & Marketing',
      'description': 'Launching your product followed by aggressive data-driven marketing campaigns.',
    },
  ];

  final List<Map<String, dynamic>> technologies = [
    {'name': 'Flutter', 'icon': 'assets/images/tech/flutter.png'},
    {'name': 'Dart', 'icon': 'assets/images/tech/dart.png'},
    {'name': 'React', 'icon': 'assets/images/tech/react.png'},
    {'name': 'Node.js', 'icon': 'assets/images/tech/nodejs.png'},
    {'name': 'Swift', 'icon': 'assets/images/tech/swift.png'},
    {'name': 'Python', 'icon': 'assets/images/tech/python.png'},
    {'name': 'AWS', 'icon': 'assets/images/tech/aws.png'},
    {'name': 'Docker', 'icon': 'assets/images/tech/docker.png'},
    {'name': 'Firebase', 'icon': 'assets/images/tech/firebase.png'},
    {'name': 'Kubernetes', 'icon': 'assets/images/tech/k8s.png'},
    {'name': 'GoLang', 'icon': 'assets/images/tech/go.png'},
    {'name': 'Azure', 'icon': 'assets/images/tech/azure.png'},
  ];

  final List<Map<String, dynamic>> blogPosts = [
    {
      'title': 'Why Flutter is Dominating Mobile App Development in 2024',
      'excerpt': 'Discover how cross-platform technologies are saving enterprises millions without sacrificing native quality.',
      'date': 'Oct 12, 2024',
      'image': 'assets/images/blog/mobile.jpg', // Placeholder
      'category': 'Mobile Development',
    },
    {
      'title': 'The Importance of Expert Recruitment in Tech',
      'excerpt': 'Why finding the right talent is more critical than finding the right stack for long-term scalability.',
      'date': 'Oct 05, 2024',
      'image': 'assets/images/blog/seo.jpg',
      'category': 'Recruitment',
    },
    {
      'title': 'Maximizing ROI with Data-Driven B2B Marketing',
      'excerpt': 'Stop guessing. Learn how advanced analytics and targeted PPC can revolutionize your lead generation.',
      'date': 'Sep 28, 2024',
      'image': 'assets/images/blog/ux.jpg', // Placeholder
      'category': 'Marketing',
    },
  ];
}