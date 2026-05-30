import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:bisht_ji_solution/app/core/theme/app_theme.dart';

class TestimonialCard extends StatefulWidget {
  final Map<String, dynamic> testimonial;

  const TestimonialCard({
    super.key,
    required this.testimonial,
  });

  @override
  State<TestimonialCard> createState() => _TestimonialCardState();
}

class _TestimonialCardState extends State<TestimonialCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateX(isHovered ? 0.02 : 0)
          ..scale(isHovered ? 1.03 : 1.0)
          ..translate(0.0, isHovered ? -5.0 : 0.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppTheme.darkSurfaceColor.withOpacity(0.5),
          boxShadow: [
            BoxShadow(
              color: isHovered 
                ? AppTheme.primaryColor.withOpacity(0.15) 
                : Colors.black.withOpacity(0.1),
              blurRadius: isHovered ? 30 : 15,
              spreadRadius: isHovered ? 2 : 0,
              offset: Offset(0, isHovered ? 15 : 5),
            ),
          ],
          border: Border.all(color: Colors.white.withOpacity(0.1), width: 1.5),
        ),
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    index < widget.testimonial['rating'] ? Icons.star_rounded : Icons.star_border_rounded,
                    color: Colors.amber,
                    size: 24,
                  ).animate(target: isHovered ? 1 : 0).scale(delay: Duration(milliseconds: index * 50)),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Text(
                  '"${widget.testimonial['content']}"',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontStyle: FontStyle.italic,
                    height: 1.5,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Container(height: 1, color: Colors.grey.withOpacity(0.2)),
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.accentColor.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ]
                    ),
                    child: CircleAvatar(
                      backgroundImage: AssetImage(widget.testimonial['image']),
                      radius: 28,
                      backgroundColor: Colors.grey[200],
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.testimonial['name'],
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        Text(
                          '${widget.testimonial['position']}, ${widget.testimonial['company']}',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.blueGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}