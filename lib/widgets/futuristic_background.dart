import 'dart:math';
import 'package:flutter/material.dart';

class FuturisticBackground extends StatefulWidget {
  final Widget child;
  const FuturisticBackground({super.key, required this.child});

  @override
  State<FuturisticBackground> createState() => _FuturisticBackgroundState();
}

class _FuturisticBackgroundState extends State<FuturisticBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Base dark background
        Container(color: const Color(0xFF020408)),
        
        // Animated Mesh/Grid
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: MeshPainter(_controller.value),
              size: Size.infinite,
            );
          },
        ),
        
        // Glow spots
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.7, -0.6),
                radius: 1.2,
                colors: [
                  const Color(0xFF00F2FF).withOpacity(0.05),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        
        widget.child,
      ],
    );
  }
}

class MeshPainter extends CustomPainter {
  final double progress;
  MeshPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF00F2FF).withOpacity(0.05)
      ..strokeWidth = 0.5;

    const spacing = 40.0;
    final offsetX = (progress * spacing) % spacing;
    final offsetY = (progress * spacing) % spacing;

    // Draw vertical lines
    for (double x = -spacing + offsetX; x < size.width + spacing; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Draw horizontal lines
    for (double y = -spacing + offsetY; y < size.height + spacing; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    
    // Draw some random "nodes"
    final nodePaint = Paint()
      ..color = const Color(0xFF00F2FF).withOpacity(0.15)
      ..style = PaintingStyle.fill;
      
    final random = Random(42);
    for (int i = 0; i < 50; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final pulse = (0.5 + 0.5 * sin(progress * 2 * pi + i)).abs();
      canvas.drawCircle(Offset(x, y), 2 * pulse, nodePaint);
      
      // Draw faint connections to nearby nodes
      if (i > 0 && i < 10) {
        canvas.drawCircle(Offset(x, y), 4 * pulse, Paint()..color = const Color(0xFF00F2FF).withOpacity(0.05 * pulse)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10));
      }
    }
  }

  @override
  bool shouldRepaint(covariant MeshPainter oldDelegate) => true;
}
