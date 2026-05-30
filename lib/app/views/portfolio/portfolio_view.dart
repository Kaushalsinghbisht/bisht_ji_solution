import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bisht_ji_solution/app/controllers/portfolio_controller.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:bisht_ji_solution/widgets/portfolio_item.dart';
import 'package:bisht_ji_solution/app/core/theme/app_theme.dart';
import 'package:bisht_ji_solution/widgets/futuristic_background.dart';
import 'package:bisht_ji_solution/widgets/footer.dart';
import 'package:google_fonts/google_fonts.dart';

class PortfolioView extends GetView<PortfolioController> {
  const PortfolioView({super.key});

  @override
  Widget build(BuildContext context) {
    return FuturisticBackground(
      child: SingleChildScrollView(
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Futuristic Hero Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 100),
                decoration: const BoxDecoration(
                  color: Colors.transparent,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3)),
                      ),
                      child: Text('OUR WORK', style: GoogleFonts.orbitron(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, letterSpacing: 2, fontSize: 12)),
                    ).animate().fadeIn().slideY(begin: -0.5),
                    const SizedBox(height: 30),
                    Text(
                      'OUR PORTFOLIO',
                      style: GoogleFonts.orbitron(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 48, letterSpacing: 2),
                    ).animate().fadeIn(delay: 200.ms).slideX(),
                    const SizedBox(height: 20),
                    Text(
                      'Explore our successful projects across various industries and technologies.',
                      style: GoogleFonts.outfit(color: Colors.white70, fontSize: 20),
                    ).animate().fadeIn(delay: 400.ms),
                  ],
                ),
              ),
              
              const SizedBox(height: 50),
              
              // Custom Portfolio Filters
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: SizedBox(
                  height: 60,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.categories.length,
                    itemBuilder: (context, index) {
                      final category = controller.categories[index];
                      final isSelected = controller.selectedCategory == category;
                      return Padding(
                        padding: const EdgeInsets.only(right: 15),
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: () => controller.filterPortfolio(category),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                              decoration: BoxDecoration(
                                color: isSelected ? AppTheme.primaryColor : AppTheme.darkSurfaceColor,
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(color: isSelected ? AppTheme.primaryColor : Colors.white10),
                              ),
                              child: Center(
                                child: Text(
                                  category,
                                  style: GoogleFonts.orbitron(
                                    color: isSelected ? Colors.white : Colors.white70,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.5),
              
              const SizedBox(height: 60),
              
              // Portfolio Grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 30,
                    mainAxisSpacing: 30,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: controller.filteredPortfolio.length,
                  itemBuilder: (context, index) => PortfolioItem(
                    item: controller.filteredPortfolio[index],
                    index: index,
                    isDetailed: true,
                  ),
                ),
              ),
              
              const SizedBox(height: 60),
              // Global Footer
              const Footer(),
            ],
          ),
        ),
      ),
    );
  }
}
