import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:bisht_ji_solution/app/core/theme/app_theme.dart';

class PortfolioItem extends StatefulWidget {
  final Map<String, dynamic> item;
  final int index;
  final bool isDetailed;

  const PortfolioItem({
    super.key,
    required this.item,
    required this.index,
    this.isDetailed = false,
  });

  @override
  State<PortfolioItem> createState() => _PortfolioItemState();
}

class _PortfolioItemState extends State<PortfolioItem> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutQuart,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateY(isHovered ? -0.05 : 0)
          ..rotateX(isHovered ? 0.02 : 0)
          ..translate(0.0, isHovered ? -8.0 : 0.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: AppTheme.darkSurfaceColor.withOpacity(0.7),
          border: Border.all(color: isHovered ? AppTheme.primaryColor.withOpacity(0.5) : Colors.white10),
          boxShadow: [
            BoxShadow(
              color: isHovered 
                ? AppTheme.primaryLightColor.withOpacity(0.15)
                : Colors.black.withOpacity(0.2),
              blurRadius: isHovered ? 40 : 20,
              spreadRadius: isHovered ? 5 : 0,
              offset: Offset(0, isHovered ? 20 : 10),
            )
          ]
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: InkWell(
            onTap: () {},
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    // Wrapping image in Animate container to scale slightly on hover
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeOutQuint,
                      transformAlignment: Alignment.center,
                      transform: Matrix4.identity()..scale(isHovered ? 1.05 : 1.0),
                      child: Image.asset(
                        widget.item['image'],
                        height: widget.isDetailed ? 220 : 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          height: widget.isDetailed ? 220 : 180,
                          color: Colors.grey[200],
                          child: const Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
                        ),
                      ),
                    ),
                    // Gradient overlay to make text pop
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(isHovered ? 0.3 : 0.0)
                            ],
                          )
                        ),
                      )
                    ),
                    Positioned(
                      top: 15,
                      right: 15,
                      child: AnimatedSlide(
                        duration: const Duration(milliseconds: 300),
                        offset: Offset(0, isHovered ? 0 : -0.1),
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 300),
                          opacity: isHovered ? 1.0 : 0.8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppTheme.accentColor.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.accentColor.withOpacity(0.5),
                                  blurRadius: 8,
                                )
                              ]
                            ),
                            child: Text(
                              widget.item['category'],
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (isHovered)
                      Positioned.fill(
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.open_in_new, color: AppTheme.primaryColor),
                          ).animate().scale(duration: 250.ms, curve: Curves.easeOutBack),
                        ),
                      ),
                  ],
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.item['title'],
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isHovered ? AppTheme.primaryColor : Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          widget.item['description'],
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            height: 1.5,
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                          maxLines: widget.isDetailed ? 3 : 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Spacer(),
                        if (widget.isDetailed) ...[
                          const SizedBox(height: 15),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: (widget.item['technologies'] as List<String>)
                                .map((tech) => Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryLightColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: AppTheme.primaryLightColor.withOpacity(0.2))
                                  ),
                                  child: Text(
                                    tech,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.primaryColor,
                                    ),
                                  ),
                                ))
                                .toList()
                                .animate(interval: const Duration(milliseconds: 50)).fadeIn().slideX(begin: 0.2),
                          ),
                        ]
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(delay: Duration(milliseconds: widget.index * 150)).slideY(begin: 0.3, curve: Curves.easeOutQuad);
  }
}