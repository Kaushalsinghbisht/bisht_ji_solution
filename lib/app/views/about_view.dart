import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bisht_ji_solution/app/controllers/about_controller.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../controllers/home_controller.dart';
import '../core/theme/app_theme.dart';
import 'package:bisht_ji_solution/widgets/futuristic_background.dart';
import 'package:bisht_ji_solution/widgets/footer.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutView extends GetView<AboutController> {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return FuturisticBackground(
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeroSection(context),
            _buildMissionAndVision(context),
            _buildOurValues(context),
            _buildTeamSection(context),
            const SizedBox(height: 100),
            const Footer(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 120),
      decoration: const BoxDecoration(
        color: Colors.transparent,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3), width: 1),
            ),
            child: const Icon(Icons.verified_rounded, size: 60, color: AppTheme.primaryColor),
          ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
          const SizedBox(height: 40),
          Text(
            'ABOUT BISHT JI SOLUTION',
            textAlign: TextAlign.center,
            style: GoogleFonts.orbitron(
              fontWeight: FontWeight.w900,
              color: Colors.white,
              fontSize: 48,
              letterSpacing: 2,
            ),
          ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2),
          const SizedBox(height: 30),
          Container(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Text(
              'We are a powerhouse team of elite software engineers, visionary digital marketers, and seasoned recruitment strategists dedicated to architecting your enterprise growth through futuristic technological solutions.',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                color: Colors.white70,
                height: 1.6,
                fontSize: 20,
              ),
            ).animate().fadeIn(delay: 300.ms, duration: 600.ms),
          ),
        ],
      ),
    );
  }

  Widget _buildMissionAndVision(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 100),
      color: Colors.transparent,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _buildInfoCard(context, Icons.rocket_launch, 'OUR MISSION', 'To empower businesses with transformative technology and cutting-edge digital experiences that are not only functional but also beautiful and intuitive.', true)),
          const SizedBox(width: 40),
          Expanded(child: _buildInfoCard(context, Icons.visibility, 'OUR VISION', 'To be a leading digital agency recognized for our creativity, innovation, and commitment to client success, shaping the future of digital interaction.', false)),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, IconData icon, String title, String text, bool isPrimary) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(50),
      decoration: BoxDecoration(
        color: isPrimary ? AppTheme.primaryColor.withOpacity(0.1) : AppTheme.darkSurfaceColor.withOpacity(0.5),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: isPrimary ? AppTheme.primaryColor : Colors.white10),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isPrimary ? Colors.white.withOpacity(0.2) : AppTheme.primaryColor.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 60, color: isPrimary ? Colors.white : AppTheme.primaryColor),
          ),
          const SizedBox(height: 30),
          Text(title, style: GoogleFonts.orbitron(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1.5,
          )),
          const SizedBox(height: 20),
          Text(text, textAlign: TextAlign.center, style: GoogleFonts.outfit(
            height: 1.6,
            color: Colors.white70,
            fontSize: 16,
          )),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.3);
  }

  Widget _buildOurValues(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 100),
      decoration: BoxDecoration(
        color: AppTheme.darkSurfaceColor,
      ),
      child: Column(
        children: [
          Text(
            'Our Core Values', 
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold)
          ),
          const SizedBox(height: 15),
          Text(
            'The principles that guide everything we do',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.blueGrey),
          ),
          const SizedBox(height: 60),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildValueCard(context, Icons.lightbulb_rounded, 'Innovation', 'We thrive on creativity and constantly seek new ways to solve problems.', 0),
              const SizedBox(width: 25),
              _buildValueCard(context, Icons.handshake_rounded, 'Integrity', 'We believe in transparent and honest relationships with our clients and team.', 1),
              const SizedBox(width: 25),
              _buildValueCard(context, Icons.star_rounded, 'Excellence', 'We are committed to delivering the highest quality work in everything we do.', 2),
              const SizedBox(width: 25),
              _buildValueCard(context, Icons.groups_rounded, 'Collaboration', 'We work together with our clients as partners to achieve shared goals.', 3),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildValueCard(BuildContext context, IconData icon, String title, String text, int index) {
    return Expanded(
      child: MouseRegion(
        cursor: SystemMouseCursors.basic,
        child: _HoverValueCardInner(icon: icon, title: title, text: text, index: index),
      ),
    );
  }

  Widget _buildTeamSection(BuildContext context) {
    // This uses the testimonials data as a placeholder for team members
    final teamMembers = Get.find<HomeController>().testimonials;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 100),
      width: double.infinity,
      color: AppTheme.darkBackgroundColor,
      child: Column(
        children: [
          Text('Meet the Experts', style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 60),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: teamMembers.take(3).map((member) => _buildTeamMemberCard(context, member)).toList()
                .animate(interval: 200.ms).slideY(begin: 0.5).fadeIn(),
          ),
        ],
      ),
    );
  }

  Widget _buildTeamMemberCard(BuildContext context, Map<String, dynamic> member) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: AppTheme.accentColor.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))
            ],
            border: Border.all(color: Colors.white, width: 5)
          ),
          child: CircleAvatar(
            radius: 80,
            backgroundImage: AssetImage(member['image']),
            backgroundColor: Colors.grey.shade200,
          ),
        ),
        const SizedBox(height: 25),
        Text(member['name'], style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(color: AppTheme.primaryLightColor.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
          child: Text(member['position'], style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}

class _HoverValueCardInner extends StatefulWidget {
  final IconData icon;
  final String title;
  final String text;
  final int index;
  const _HoverValueCardInner({required this.icon, required this.title, required this.text, required this.index});

  @override
  State<_HoverValueCardInner> createState() => _HoverValueCardInnerState();
}

class _HoverValueCardInnerState extends State<_HoverValueCardInner> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutBack,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..scale(isHovered ? 1.05 : 1.0)
          ..translate(0.0, isHovered ? -10.0 : 0.0),
        padding: const EdgeInsets.all(40.0),
        decoration: BoxDecoration(
          color: AppTheme.darkSurfaceColor.withOpacity(0.5),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isHovered ? AppTheme.accentColor : AppTheme.accentColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(widget.icon, size: 50, color: isHovered ? Colors.white : AppTheme.accentColor),
            ),
            const SizedBox(height: 25),
            Text(widget.title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Text(widget.text, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 15, height: 1.5, color: Colors.blueGrey)),
          ],
        ),
      ).animate(delay: Duration(milliseconds: widget.index * 150)).fadeIn().scale(begin: const Offset(0.8, 0.8)),
    );
  }
}