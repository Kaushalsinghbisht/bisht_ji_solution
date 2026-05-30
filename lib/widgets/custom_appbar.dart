import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bisht_ji_solution/app/controllers/dashboard_controller.dart';
import 'package:bisht_ji_solution/app/core/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Function(int) onNavItemTapped;
  const CustomAppBar({super.key, required this.onNavItemTapped});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.find();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            height: 90,
            decoration: BoxDecoration(
              color: AppTheme.darkSurfaceColor.withOpacity(0.4),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  blurRadius: 40,
                  offset: const Offset(0, 10),
                )
              ]
            ),
            child: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: Colors.transparent,
              elevation: 0,
              toolbarHeight: 90,

              title: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => onNavItemTapped(0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(width: 10),
                      // Futuristic Logo
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 50, height: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppTheme.primaryColor.withOpacity(0.1),
                              border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3), width: 1),
                            ),
                          ),
                          const Icon(Icons.token_rounded, color: AppTheme.primaryColor, size: 30),
                        ],
                      ),
                      const SizedBox(width: 15),
                      Text(
                        'BISHT JI',
                        style: GoogleFonts.orbitron(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 22,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        ' SOLUTION',
                        style: GoogleFonts.orbitron(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 22,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              centerTitle: false,

              actions: [
                Obx(
                  () => Row(
                    children: [
                      _buildNavItem(context, 'HOME', 0, controller.tabIndex.value, onNavItemTapped),
                      _buildNavItem(context, 'SERVICES', 1, controller.tabIndex.value, onNavItemTapped),
                      _buildNavItem(context, 'PORTFOLIO', 2, controller.tabIndex.value, onNavItemTapped),
                      _buildNavItem(context, 'ABOUT', 3, controller.tabIndex.value, onNavItemTapped),
                      _buildNavItem(context, 'BLOG', 4, controller.tabIndex.value, onNavItemTapped),
                      const SizedBox(width: 20),
                      _buildCtaItem(context, 'CONTACT', 5, controller.tabIndex.value, onNavItemTapped),
                      const SizedBox(width: 30),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, String title, int index, int currentIndex, Function(int) onTap) {
    final bool isSelected = index == currentIndex;
    return _HoverableNavItem(
      title: title,
      isSelected: isSelected,
      onTap: () => onTap(index),
    );
  }
  
  Widget _buildCtaItem(BuildContext context, String title, int index, int currentIndex, Function(int) onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppTheme.primaryColor, AppTheme.accentColor],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryColor.withOpacity(0.4),
                blurRadius: 15,
                offset: const Offset(4, 4),
              )
            ],
          ),
          child: Text(
            title,
            style: GoogleFonts.orbitron(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(130); // Higher to account for margin
}

class _HoverableNavItem extends StatefulWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _HoverableNavItem({required this.title, required this.isSelected, required this.onTap});

  @override
  State<_HoverableNavItem> createState() => _HoverableNavItemState();
}

class _HoverableNavItemState extends State<_HoverableNavItem> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: widget.isSelected || isHovered 
                  ? AppTheme.primaryColor 
                  : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            widget.title,
            style: GoogleFonts.orbitron(
              color: widget.isSelected || isHovered ? AppTheme.primaryColor : Colors.white70,
              fontWeight: widget.isSelected || isHovered ? FontWeight.bold : FontWeight.w500,
              fontSize: 13,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}