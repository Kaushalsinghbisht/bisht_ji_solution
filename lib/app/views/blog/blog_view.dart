import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:bisht_ji_solution/app/controllers/blog_controller.dart';
import 'package:bisht_ji_solution/app/core/theme/app_theme.dart';
import 'package:bisht_ji_solution/widgets/futuristic_background.dart';
import 'package:bisht_ji_solution/widgets/footer.dart';
import 'package:google_fonts/google_fonts.dart';

class BlogView extends GetView<BlogController> {
  const BlogView({super.key});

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
                      child: Text('INSIGHTS & NEWS', style: GoogleFonts.orbitron(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, letterSpacing: 2, fontSize: 12)),
                    ).animate().fadeIn().slideY(begin: -0.5),
                    const SizedBox(height: 30),
                    Text(
                      'OUR BLOG',
                      style: GoogleFonts.orbitron(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 48, letterSpacing: 2),
                    ).animate().fadeIn(delay: 200.ms).slideX(),
                    const SizedBox(height: 20),
                    Text(
                      'Discover actionable insights, technical trends, and the best practices driving digital solutions forward.',
                      style: GoogleFonts.outfit(color: Colors.white70, fontSize: 20),
                    ).animate().fadeIn(delay: 400.ms),
                  ],
                ),
              ),
              const SizedBox(height: 50),
              
              // Featured Post
              if (controller.featuredPost != null)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: _AnimatedFeaturedPost(post: controller.featuredPost!)
                      .animate()
                      .fadeIn()
                      .slideY(begin: 0.2),
                ),
                    
              const SizedBox(height: 60),
              
              // Posts Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: GridView.builder(
                    key: ValueKey<int>(controller.filteredPosts.length),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, 
                      crossAxisSpacing: 30,
                      mainAxisSpacing: 40,
                      childAspectRatio: 0.8,
                    ),
                    itemCount: controller.filteredPosts.length,
                    itemBuilder: (context, index) => _AnimatedBlogPostCard(
                        post: controller.filteredPosts[index], index: index),
                  ),
                ),
              ),
              const SizedBox(height: 100),
              // Global Footer
              const Footer(),
            ],
          ),
        ),
      ),
    );
  }




}

class _AnimatedFeaturedPost extends StatefulWidget {
  final Map<String, dynamic> post;
  const _AnimatedFeaturedPost({required this.post});

  @override
  State<_AnimatedFeaturedPost> createState() => _AnimatedFeaturedPostState();
}

class _AnimatedFeaturedPostState extends State<_AnimatedFeaturedPost> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutQuart,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..scale(isHovered ? 1.01 : 1.0)
          ..translate(0.0, isHovered ? -10.0 : 0.0),
        decoration: BoxDecoration(
          color: AppTheme.darkSurfaceColor.withOpacity(0.5),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
          boxShadow: [
            BoxShadow(
              color: isHovered ? AppTheme.primaryColor.withOpacity(0.1) : Colors.black.withOpacity(0.1),
              blurRadius: isHovered ? 40 : 20,
              offset: Offset(0, isHovered ? 20 : 10),
            )
          ]
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: InkWell(
            onTap: () {},
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Stack(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        transformAlignment: Alignment.center,
                        transform: Matrix4.identity()..scale(isHovered ? 1.05 : 1.0),
                        child: Image.asset(
                          widget.post['image'],
                          height: 450,
                          fit: BoxFit.cover,
                          errorBuilder: (_,__,___) => Container(height: 450, color: Colors.blueGrey[100], child: const Center(child: Icon(Icons.broken_image, size: 60, color: Colors.grey))),
                        ),
                      ),
                      Positioned(
                        top: 20, left: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(color: AppTheme.accentColor, borderRadius: BorderRadius.circular(20)),
                          child: const Text('FEATURED', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.5)),
                        ),
                      )
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(50),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                          decoration: BoxDecoration(color: AppTheme.primaryLightColor.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                          child: Text(widget.post['category'], style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(height: 25),
                        Text(
                          widget.post['title'],
                          style: GoogleFonts.orbitron(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 32),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          widget.post['excerpt'],
                          style: GoogleFonts.outfit(color: Colors.white70, height: 1.6, fontSize: 16),
                        ),
                        const SizedBox(height: 40),
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundImage: AssetImage(widget.post['authorImage']),
                              radius: 25,
                            ),
                            const SizedBox(width: 15),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.post['author'],
                                  style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: Colors.white),
                                ),
                                Text(
                                  widget.post['date'],
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                                ),
                              ],
                            ),
                            const Spacer(),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isHovered ? AppTheme.accentColor : AppTheme.accentColor.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.arrow_forward_rounded, color: isHovered ? Colors.white : AppTheme.accentColor, size: 20),
                            ).animate(target: isHovered ? 1 : 0).moveX(begin: 0, end: 5),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedBlogPostCard extends StatefulWidget {
  final Map<String, dynamic> post;
  final int index;
  const _AnimatedBlogPostCard({required this.post, required this.index});

  @override
  State<_AnimatedBlogPostCard> createState() => _AnimatedBlogPostCardState();
}

class _AnimatedBlogPostCardState extends State<_AnimatedBlogPostCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutBack,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateY(isHovered ? (widget.index % 2 == 0 ? 0.01 : -0.01) : 0)
          ..translate(0.0, isHovered ? -12.0 : 0.0),
        decoration: BoxDecoration(
          color: AppTheme.darkSurfaceColor.withOpacity(0.4),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: isHovered ? AppTheme.primaryColor.withOpacity(0.1) : Colors.black.withOpacity(0.1),
              blurRadius: isHovered ? 30 : 15,
              offset: Offset(0, isHovered ? 15 : 5),
            )
          ],
          border: Border.all(color: Colors.white.withOpacity(isHovered ? 0.3 : 0.05)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    transformAlignment: Alignment.center,
                    transform: Matrix4.identity()..scale(isHovered ? 1.1 : 1.0),
                    child: Image.asset(
                      widget.post['image'],
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_,__,___) => Container(height: 220, color: Colors.blueGrey[50], child: const Center(child: Icon(Icons.image, size: 50, color: Colors.grey))),
                    ),
                  ),
                  Positioned(
                    bottom: 15, right: 15,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          color: Colors.white.withOpacity(0.8),
                          child: Text(widget.post['date'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        ),
                      ),
                    ),
                  )
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(color: AppTheme.accentColor.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
                        child: Text(widget.post['category'] ?? 'Design', style: TextStyle(color: AppTheme.accentColor, fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 15),
                      Expanded(
                        child: Text(
                          widget.post['title'],
                          style: GoogleFonts.orbitron(fontWeight: FontWeight.bold, height: 1.3, color: Colors.white, fontSize: 18),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Divider(height: 30),
                      Row(
                        children: [
                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 200),
                            style: TextStyle(color: isHovered ? AppTheme.accentColor : AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 16),
                            child: const Text('Read Article'),
                          ),
                          const Spacer(),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            padding: EdgeInsets.all(isHovered ? 8 : 4),
                            decoration: BoxDecoration(
                              color: isHovered ? AppTheme.accentColor.withOpacity(0.1) : Colors.transparent,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.arrow_forward_rounded, size: 18, color: isHovered ? AppTheme.accentColor : Colors.grey),
                          ).animate(target: isHovered ? 1 : 0).moveX(begin: 0, end: 5),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(delay: Duration(milliseconds: widget.index * 150)).slideY(begin: 0.1);
  }
}