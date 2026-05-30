import 'dart:math';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bisht_ji_solution/app/controllers/home_controller.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:bisht_ji_solution/widgets/service_card.dart';
import 'package:bisht_ji_solution/widgets/testimonial_card.dart';
import 'package:bisht_ji_solution/widgets/portfolio_item.dart';
import 'package:bisht_ji_solution/app/controllers/dashboard_controller.dart';
import 'package:bisht_ji_solution/app/core/theme/app_theme.dart';
import 'package:bisht_ji_solution/widgets/futuristic_background.dart';
import 'package:bisht_ji_solution/widgets/footer.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return FuturisticBackground(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section
            _buildHeroSection(context),
  
            // Services Overview Section
            _buildServicesSection(context),
  
            // About Us Summary
            _buildAboutSection(context),
  
            // Portfolio Showcase
            _buildPortfolioSection(context),
  
            // Testimonials
            _buildTestimonialsSection(context),
  
            // Our Process
            _buildProcessSection(context),
  
            // Technology Stack
            _buildTechStackSection(context),
  
            // Blog Highlights
            _buildBlogSection(context),
  
            // CTA Section
            _buildCtaSection(context),

            // Global Footer
            const Footer(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Container(
      height: 850, // Slightly taller for more impact
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.transparent, // Background handled by FuturisticBackground widget
      ),
      child: Stack(
        children: [
          // Background floating shapes for 3D depth
          Positioned(
            top: -50,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.primaryLightColor.withOpacity(0.2),
                boxShadow: [BoxShadow(color: AppTheme.accentColor.withOpacity(0.3), blurRadius: 150)]
              ),
            ).animate(onPlay: (controller) => controller.repeat(reverse: true))
             .scale(duration: const Duration(seconds: 4), begin: const Offset(1, 1), end: const Offset(1.1, 1.1)),
          ),
          Positioned(
            bottom: -100,
            left: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.accentColor.withOpacity(0.15),
                boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 150)]
              ),
            ).animate(onPlay: (controller) => controller.repeat(reverse: true))
             .move(duration: const Duration(seconds: 5), begin: const Offset(0, 0), end: const Offset(30, -30)),
          ),
          
          // Main Content
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // A glassmorphic badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                      boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 10)]
                    ),
                    child: Text(
                      'YOUR WORLD-CLASS DIGITAL PARTNER',
                      style: TextStyle(
                        color: Colors.blue[100],
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                        fontSize: 12
                      ),
                    ),
                  ).animate().fadeIn(duration: 800.ms).slideY(begin: -2),
                  const SizedBox(height: 30),
                  
                  // Massive 3D Text
                  Text(
                    'Building Digital Excellence.\nSourcing Elite Talent.',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 64,
                      height: 1.1,
                      shadows: [
                        const Shadow(
                          color: Colors.black54,
                          offset: Offset(4, 4),
                          blurRadius: 15,
                        ),
                        Shadow( // Added colored shadow for neon 3D effect
                          color: AppTheme.primaryLightColor.withOpacity(0.6),
                          offset: const Offset(-2, -2),
                          blurRadius: 30,
                        )
                      ]
                    ),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(duration: 800.ms, delay: 300.ms).scale(begin: const Offset(0.95, 0.95), curve: Curves.easeOutCubic),
                  
                  const SizedBox(height: 30),
                  SizedBox(
                    width: 800,
                    child: Text(
                      'We provide end-to-end solutions combining award-winning App & Web Development, exponential Digital Marketing, and high-caliber Human Capital services.',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white.withOpacity(0.9),
                        fontWeight: FontWeight.w300,
                        letterSpacing: 0.5,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.5),
                  ),
            const SizedBox(height: 80),
            
            // Tech Logos Scrolling Marquee
            Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.02),
                border: const Border.symmetric(horizontal: BorderSide(color: Colors.white10)),
              ),
              child: Center(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildTechLogo('FLUTTER'),
                      _buildTechLogo('DART'),
                      _buildTechLogo('REACT'),
                      _buildTechLogo('NODE.JS'),
                      _buildTechLogo('SWIFT'),
                      _buildTechLogo('PYTHON'),
                      _buildTechLogo('AWS'),
                      _buildTechLogo('DOCKER'),
                      _buildTechLogo('FIREBASE'),
                      _buildTechLogo('NEXT.JS'),
                    ],
                  ),
                ),
              ),
            ).animate().fadeIn(delay: 1000.ms),
            
            const SizedBox(height: 80),
                  
                  // 3D Animated CTA Button
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => Get.find<DashboardController>().changeTabIndex(5), // Switch to Contact Tab
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 22),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppTheme.accentColor, const Color(0xFFC51162)],
                          ),
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.accentColor.withOpacity(0.5),
                              blurRadius: 30,
                              offset: const Offset(0, 10),
                            ),
                            const BoxShadow(
                              color: Colors.black26,
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            )
                          ],
                          border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.5),
                        ),
                        child: const Text('Start Your Project', style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2
                        )),
                      ),
                    ),
                  ).animate().fadeIn(delay: 900.ms).moveY(begin: 20).shimmer(duration: const Duration(seconds: 2), delay: const Duration(seconds: 2)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(color: AppTheme.primaryLightColor.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
            child: const Text('OUR EXPERTISE', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, letterSpacing: 2)),
          ).animate().fadeIn().slideY(),
          const SizedBox(height: 20),
          Text(
            'Quad-Pillar Business Model',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold),
          ).animate().fadeIn().slideY(),
          const SizedBox(height: 60),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, // 4 columns for exactly 4 services
              crossAxisSpacing: 30,
              mainAxisSpacing: 30,
              childAspectRatio: 0.75, // Adjust ratio for taller cards accommodating text
            ),
            itemCount: controller.services.length,
            itemBuilder: (context, index) => ServiceCard(
              service: controller.services[index],
              index: index,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection(BuildContext context) {
    return Container(
      color: Theme.of(context).cardColor,
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 80),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 2,
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(color: AppTheme.accentColor.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                    child: const Text('ABOUT US', style: TextStyle(color: AppTheme.accentColor, fontWeight: FontWeight.bold, letterSpacing: 2)),
                  ).animate().fadeIn().slideX(begin: -0.5),
                  const SizedBox(height: 20),
                  Text(
                    'Pioneering Digital Solutions & Elite Resourcing.',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold, height: 1.2),
                  ).animate().fadeIn().slideX(begin: -0.5),
                  const SizedBox(height: 30),
                  Text(
                    'At Bisht Ji Solution, we don\'t just build applications; we scale businesses. By combining top-tier App & Web engineering with aggressive Digital Marketing and premium Human Capital talent acquisition, we offer a comprehensive engine for your enterprise growth.',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.blueGrey, height: 1.6),
                  ).animate().fadeIn(delay: 200.ms),
                  const SizedBox(height: 50),
                  Wrap(
                    spacing: 50,
                    runSpacing: 40,
                    children: [
                      _buildStatCard(context, '150+', 'Global Clients'),
                      _buildStatCard(context, '98%', 'Retention Rate'),
                      _buildStatCard(context, '3M+', 'Users Reached'),
                    ]
                        .animate(interval: 200.ms)
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: 0.5),
                  ),
                  const SizedBox(height: 60),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => Get.find<DashboardController>().changeTabIndex(3),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [BoxShadow(color: AppTheme.primaryColor.withOpacity(0.4), blurRadius: 15, offset: const Offset(0, 5))]
                        ),
                        child: const Text('Discover Our Story', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                    ),
                  ).animate().fadeIn(delay: 600.ms),
                ]),
          ),
          const SizedBox(width: 80),
          Expanded(
            flex: 2,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    'assets/images/about-team.jpg', // Ensure this high qual img is available
                    height: 550,
                    fit: BoxFit.cover,
                  ),
                ).animate().fadeIn(delay: 300.ms).scale(begin: const Offset(0.9, 0.9)),
                Positioned(
                  bottom: -20,
                  left: -20,
                  child: Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 30, offset: Offset(0, 10))]
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.military_tech_rounded, size: 50, color: AppTheme.accentColor),
                        SizedBox(height: 10),
                        Text('Award\nWinning', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      ]
                    )
                  )
                ).animate().fadeIn(delay: 700.ms).slideX(begin: -0.5),
              ]
            )
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            color: AppTheme.accentColor,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.blueGrey, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildPortfolioSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(color: AppTheme.primaryLightColor.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
            child: const Text('OUR PORTFOLIO', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, letterSpacing: 2)),
          ).animate().fadeIn().slideY(),
          const SizedBox(height: 20),
          Text(
            'Case Studies in Excellence',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold),
          ).animate().fadeIn().slideY(),
          const SizedBox(height: 60),
          SizedBox(
            height: 480, // Increased height for better view
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.portfolioItems.length,
              itemBuilder: (context, index) => Container(
                width: 400, // Set fixed width for items
                margin: const EdgeInsets.symmetric(horizontal: 15),
                child: PortfolioItem(
                  item: controller.portfolioItems[index],
                  index: index,
                  isDetailed: true,
                ),
              ),
            ),
          ),
          const SizedBox(height: 60),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => Get.find<DashboardController>().changeTabIndex(2),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: AppTheme.primaryColor, width: 2)
                ),
                child: const Text('View Full Portfolio', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          ).animate().fadeIn(delay: 500.ms),
        ],
      ),
    );
  }

  Widget _buildTestimonialsSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 20),
      color: Theme.of(context).cardColor,
      child: Column(
        children: [
          Text(
            'Client Success Stories',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold),
          ).animate().fadeIn().slideY(),
          const SizedBox(height: 60),
          SizedBox(
            height: 350, // Increased height
            child: PageView.builder(
              controller: PageController(viewportFraction: 0.35, initialPage: 1),
              itemCount: controller.testimonials.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TestimonialCard(
                  testimonial: controller.testimonials[index],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProcessSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 60),
      color: AppTheme.darkSurfaceColor, // Changed from primaryColor to darkSurfaceColor
      child: Column(
        children: [
          Text(
            'The Execution Engine',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
          ).animate().fadeIn().slideY(),
          const SizedBox(height: 80),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: controller.processSteps.map((step) {
              int index = controller.processSteps.indexOf(step);
              return Expanded(child: _buildProcessStep(context, step, index));
            }).toList().animate(interval: 200.ms).fadeIn().slideX(begin: 0.5),
          ),
        ],
      ),
    );
  }

  Widget _buildProcessStep(BuildContext context, Map<String, dynamic> step, int index) {
    return Column(
      children: [
        Container(
          width: 80, height: 80,
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.05),
            shape: BoxShape.circle,
            border: Border.all(color: AppTheme.primaryColor.withOpacity(0.5), width: 2)
          ),
          child: Center(
            child: Text(
              '0${index + 1}',
              style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 30),
        Text(
          step['title'],
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            step['description'],
            style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white70, height: 1.5),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildTechStackSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      color: Theme.of(context).cardColor,
      child: Column(
        children: [
          Text(
            'Empowered by Next-Gen Technologies',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold),
          ).animate().fadeIn().slideY(),
          const SizedBox(height: 60),
          Wrap(
            spacing: 50,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: controller.technologies
                .map((tech) => _buildTechItem(context, tech))
                .toList()
                .animate(interval: 50.ms)
                .fadeIn()
                .scale(begin: const Offset(0.8, 0.8)),
          ),
        ],
      ),
    );
  }

  Widget _buildTechItem(BuildContext context, Map<String, dynamic> tech) {
    // Mapping tech names to reliable icons
    IconData getTechIcon(String name) {
      switch (name.toLowerCase()) {
        case 'flutter': return Icons.flutter_dash_rounded;
        case 'dart': return Icons.code_rounded;
        case 'react': return Icons.rebase_edit;
        case 'node.js': return Icons.javascript_rounded;
        case 'swift': return Icons.apple_rounded;
        case 'python': return Icons.terminal_rounded;
        case 'aws': return Icons.cloud_rounded;
        case 'docker': return Icons.layers_rounded;
        case 'firebase': return Icons.local_fire_department_rounded;
        case 'kubernetes': return Icons.hub_rounded;
        default: return Icons.code_rounded;
      }
    }

    return Tooltip(
      message: tech['name'],
      child: Container(
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: AppTheme.darkSurfaceColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
          boxShadow: [BoxShadow(color: AppTheme.primaryColor.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5))]
        ),
        child: Column(
          children: [
            Image.asset(
              tech['icon'],
              width: 50,
              height: 50,
              errorBuilder: (context, error, stackTrace) => Icon(
                getTechIcon(tech['name']),
                size: 50,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              tech['name'],
              style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBlogSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(color: AppTheme.primaryLightColor.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
            child: const Text('LATEST INSIGHTS', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, letterSpacing: 2)),
          ).animate().fadeIn().slideY(),
          const SizedBox(height: 20),
          Text(
            'Thought Leadership',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold),
          ).animate().fadeIn().slideY(),
          const SizedBox(height: 60),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 40,
              mainAxisSpacing: 40,
              childAspectRatio: 0.8,
            ),
            itemCount: min(3, controller.blogPosts.length),
            itemBuilder: (context, index) =>
                _buildBlogPostCard(context, controller.blogPosts[index], index),
          ),
        ],
      ),
    );
  }

  Widget _buildBlogPostCard(BuildContext context, Map<String, dynamic> post, int index) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkSurfaceColor.withOpacity(0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 10))]
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          /* Navigate to blog post detail */
          Get.find<DashboardController>().changeTabIndex(4);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              post['image'],
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_,__,___) => Container(height: 220, color: AppTheme.darkSurfaceColor),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: AppTheme.accentColor.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
                      child: Text(post['category'], style: const TextStyle(color: AppTheme.accentColor, fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      post['title'],
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: Colors.white, height: 1.3),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    const Divider(),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text('Read Article',
                            style: TextStyle(
                                color: Theme.of(context).primaryColor,
                                fontWeight: FontWeight.bold)),
                        const Spacer(),
                        Icon(Icons.arrow_forward_rounded, size: 18, color: Theme.of(context).primaryColor)
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (index * 150).ms).slideY(begin: 0.5);
  }

  Widget _buildCtaSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 150, horizontal: 40),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border(
          top: BorderSide(color: Colors.white.withOpacity(0.05), width: 1),
        ),
      ),
      child: Column(
        children: [
          Text(
            'READY TO DOMINATE\nYOUR INDUSTRY?',
            style: GoogleFonts.orbitron(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 48,
              letterSpacing: 2,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn().slideY(),
          const SizedBox(height: 30),
          Text(
            'Partner with us for world-class development, marketing, and top-tier talent acquisition.',
            style: GoogleFonts.outfit(
              color: Colors.white70,
              fontSize: 20,
              letterSpacing: 0.5,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 200.ms),
          const SizedBox(height: 70),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => Get.find<DashboardController>().changeTabIndex(5),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 25),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primaryColor, AppTheme.accentColor],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: AppTheme.primaryColor.withOpacity(0.5), blurRadius: 30, offset: const Offset(0, 10))
                  ]
                ),
                child: Text(
                  'START YOUR TRANSFORMATION',
                  style: GoogleFonts.orbitron(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5
                  ),
                ),
              ),
            ),
          ).animate().fadeIn(delay: 400.ms).scale(begin: const Offset(0.9, 0.9)),
        ],
      ),
    );
  }
  Widget _buildTechLogo(String text) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40),
      child: Text(
        text,
        style: GoogleFonts.orbitron(
          color: Colors.white24,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
      ),
    );
  }
}