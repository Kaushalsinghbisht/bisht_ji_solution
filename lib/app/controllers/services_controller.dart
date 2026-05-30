import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ServicesController extends GetxController {
  final List<Map<String, dynamic>> services = [
    {
      'title': 'Mobile App Development',
      'icon': Icons.phone_iphone_rounded,
      'description':
      'Award-winning cross-platform and native mobile applications that look gorgeous, run flawlessly, and scale endlessly.',
      'features': [
        'iOS & Android Native Development',
        'Cross-platform Flutter apps',
        'Intuitive UI/UX and micro-interactions',
        'Robust secure backend integration',
        'Ongoing support and App Store optimization',
      ],
      'technologies': ['Flutter', 'Swift', 'Kotlin', 'React Native'],
    },
    {
      'title': 'Web Development',
      'icon': Icons.language_rounded,
      'description':
      'High-performance web applications and enterprise portals designed to convert users and power your global operations.',
      'features': [
        'Immersive Glassmorphic & 3D Web UI',
        'Progressive Web Apps (PWAs)',
        'Complex SaaS portals & dashboards',
        'E-commerce platforms',
        'High-speed SEO optimized architectures',
      ],
      'technologies': ['React', 'Vue', 'Next.js', 'Node.js', 'Flutter Web'],
    },
    {
      'title': 'Digital Marketing',
      'icon': Icons.rocket_launch_rounded,
      'description':
      'Data-driven, exponential marketing strategies. We do not just run ads—we build modern digital growth engines for your brand.',
      'features': [
        'Conversion Rate Optimization (CRO)',
        'B2B SEO and Content Strategy',
        'Paid Social & Search (PPC, Meta, Google ads)',
        'Influencer and Brand Ambassador planning',
        'Advanced Analytics Integration',
      ],
      'technologies': ['Google Analytics 4', 'Ahrefs', 'HubSpot', 'Meta Business'],
    },
    {
      'title': 'Recruitment Services',
      'icon': Icons.groups_rounded,
      'description':
      'Connecting visionary companies with world-class talent. We provide comprehensive staffing, recruitment, and HR consulting.',
      'features': [
        'Executive IT & Tech Recruitment',
        'Contract and Temporary Staffing',
        'Onboarding & Culture Alignment',
        'Talent Acquisition Strategy',
        'Global Remote Team Building',
      ],
      'technologies': ['Workday', 'Greenhouse', 'Lever', 'LinkedIn Recruiter'],
    },
  ];
}