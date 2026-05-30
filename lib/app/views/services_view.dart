import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bisht_ji_solution/app/controllers/services_controller.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:bisht_ji_solution/app/core/theme/app_theme.dart';
import 'package:bisht_ji_solution/widgets/futuristic_background.dart';
import 'package:bisht_ji_solution/widgets/footer.dart';
import 'package:google_fonts/google_fonts.dart';

class ServicesView extends GetView<ServicesController> {
  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return FuturisticBackground(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 120),
              decoration: const BoxDecoration(
                color: Colors.transparent,
              ),
              child: Column(
                children: [
                  Text(
                    'COMPREHENSIVE\nDIGITAL SOLUTIONS',
                    style: GoogleFonts.orbitron(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 48,
                      letterSpacing: 2,
                    ),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2),
                  const SizedBox(height: 30),
                  Text(
                    'We offer end-to-end digital services to help your business thrive in the online world. From ideation to launch and beyond, we are your trusted partner.',
                    style: GoogleFonts.outfit(
                      color: Colors.white70,
                      fontSize: 20,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
                ],
              ),
            ),
  
            const SizedBox(height: 50),
  
            // All Services
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: controller.services.asMap().entries
                    .map((entry) => _AnimatedServiceWrapper(
                      index: entry.key,
                      service: entry.value,
                    ))
                    .toList(),
              ),
            ),
  
            const SizedBox(height: 100),
  
            // Global Footer
            const Footer(),
          ],
        ),
      ),
    );
  }
}

class _AnimatedServiceWrapper extends StatefulWidget {
  final Map<String, dynamic> service;
  final int index;
  const _AnimatedServiceWrapper({required this.service, required this.index});

  @override
  State<_AnimatedServiceWrapper> createState() => _AnimatedServiceWrapperState();
}

class _AnimatedServiceWrapperState extends State<_AnimatedServiceWrapper> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutBack,
        margin: const EdgeInsets.only(bottom: 40),
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001) // perspective
          ..rotateX(isHovered ? 0.02 : 0)
           ..rotateY(isHovered ? (widget.index % 2 == 0 ? 0.02 : -0.02) : 0)
          ..translate(0.0, isHovered ? -10.0 : 0.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: AppTheme.darkSurfaceColor.withOpacity(0.5),
          boxShadow: [
            BoxShadow(
              color: isHovered ? AppTheme.primaryColor.withOpacity(0.15) : Colors.black.withOpacity(0.1),
              blurRadius: isHovered ? 30 : 15,
              offset: Offset(0, isHovered ? 15 : 5),
            )
          ],
          border: Border.all(
            color: isHovered ? AppTheme.primaryColor.withOpacity(0.5) : Colors.white.withOpacity(0.05), 
            width: 1
          )
        ),
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon container with animated scale
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isHovered 
                      ? [AppTheme.primaryColor, AppTheme.primaryLightColor] 
                      : [AppTheme.primaryColor.withOpacity(0.1), AppTheme.primaryColor.withOpacity(0.05)],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    if(isHovered)
                      BoxShadow(color: AppTheme.primaryColor.withOpacity(0.4), blurRadius: 15, offset: const Offset(0, 8))
                  ]
                ),
                child: Icon(
                  widget.service['icon'], 
                  size: 50, 
                  color: isHovered ? Colors.white : AppTheme.primaryColor
                ),
              ),
              const SizedBox(width: 40),
              
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.service['title'],
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      widget.service['description'],
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
                    ),
                    const SizedBox(height: 25),
                    
                    if (widget.service['features'] != null && (widget.service['features'] as List).isNotEmpty) ...[
                      Text(
                        'Key Features:',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      ).animate(target: isHovered ? 1 : 0).slideX(begin: -0.05, duration: 250.ms),
                      const SizedBox(height: 15),
                      Column(
                        children: (widget.service['features'] as List).map((feature) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.check_circle, size: 22, color: AppTheme.accentColor),
                              const SizedBox(width: 15),
                              Expanded(child: Text(feature, style: Theme.of(context).textTheme.bodyLarge)),
                            ],
                          ),
                        )).toList(),
                      ),
                    ],
                    
                    const SizedBox(height: 30),
                    if (widget.service['technologies'] != null && (widget.service['technologies'] as List).isNotEmpty) ...[
                      Container(height: 1, color: Colors.grey.withOpacity(0.2)),
                      const SizedBox(height: 20),
                      Text(
                        'Technologies We Use:',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.blueGrey),
                      ),
                      const SizedBox(height: 15),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: widget.service['technologies']!
                            .map<Widget>((tech) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: isHovered ? Colors.blueGrey.withOpacity(0.05) : Colors.transparent,
                                border: Border.all(color: Colors.blueGrey.withOpacity(0.3)),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(tech, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.blueGrey)),
                            ))
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(delay: Duration(milliseconds: widget.index * 150)).slideY(begin: 0.1);
  }
}