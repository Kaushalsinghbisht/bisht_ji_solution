import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:bisht_ji_solution/app/controllers/dashboard_controller.dart';
import 'package:bisht_ji_solution/app/core/theme/app_theme.dart';

class ServiceCard extends StatefulWidget {
  final Map<String, dynamic> service;
  final int index;

  const ServiceCard({
    super.key,
    required this.service,
    required this.index,
  });

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: () => Get.find<DashboardController>().changeTabIndex(1),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutBack,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001) // perspective
            ..rotateX(isHovered ? -0.05 : 0)
            ..rotateY(isHovered ? 0.05 : 0)
            ..translate(0.0, isHovered ? -10.0 : 0.0), // elevate on hover
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: AppTheme.darkSurfaceColor.withOpacity(0.5),
            boxShadow: [
              if (!isHovered)
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              else
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.15),
                  blurRadius: 30,
                  spreadRadius: 2,
                  offset: const Offset(0, 15),
                ),
            ],
            // A subtle border to give the glass/3D edge effect
            border: Border.all(
              color: isHovered ? AppTheme.primaryColor.withOpacity(0.5) : Colors.white10,
              width: 1.5,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Container(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      widget.service['icon'],
                      size: 40,
                      color: AppTheme.primaryColor,
                    ),
                  ).animate(target: isHovered ? 1 : 0).scale(duration: 300.ms, curve: Curves.easeOut),
                  const SizedBox(height: 24),
                  Text(
                    widget.service['title'],
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.service['description'],
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 1.6,
                      fontSize: 15,
                    ),
                  ),
                  const Spacer(),
                  // Let's add a nice cool animated "Learn More" arrow
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: EdgeInsets.only(left: isHovered ? 8.0 : 0.0),
                    child: Row(
                      children: [
                        Text(
                          'Learn More',
                          style: TextStyle(
                            color: AppTheme.accentColor,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: AppTheme.accentColor,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ).animate().fadeIn(delay: (widget.index * 150).ms, duration: 600.ms).slideY(begin: 0.2, curve: Curves.easeOutCubic);
  }
}