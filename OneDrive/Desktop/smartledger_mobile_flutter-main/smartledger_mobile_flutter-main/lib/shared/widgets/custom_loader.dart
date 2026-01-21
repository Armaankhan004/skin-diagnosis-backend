import 'dart:math';
import 'package:flutter/material.dart';

class CustomLoadingIndicator extends StatefulWidget {
  final double size;
  final Color navyColor;
  final Color orangeColor;
  final Widget? centerChild;

  const CustomLoadingIndicator({
    super.key,
    this.size = 120.0,
    this.navyColor = const Color(0xFF1E2B58),
    this.orangeColor = const Color(0xFFFF6600),
    this.centerChild,
  });

  @override
  State<CustomLoadingIndicator> createState() => _CustomLoadingIndicatorState();
}

class _CustomLoadingIndicatorState extends State<CustomLoadingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.rotate(
                angle: _controller.value * 2 * pi,
                child: CustomPaint(
                  size: Size(widget.size, widget.size),
                  painter: _LoadingRingPainter(
                    navyColor: widget.navyColor,
                    orangeColor: widget.orangeColor,
                  ),
                ),
              );
            },
          ),
          SizedBox(
            width: widget.size * 0.90,
            height: widget.size * 0.90,
            child: widget.centerChild ?? Image.asset(
              'img/loading.png',
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingRingPainter extends CustomPainter {
  final Color navyColor;
  final Color orangeColor;

  _LoadingRingPainter({required this.navyColor, required this.orangeColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 4;
    final strokeWidth = size.width * 0.08; // Proportional stroke width

    final paintNavy = Paint()
      ..color = navyColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final paintOrange = Paint()
      ..color = orangeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    const double gap = 0.2;
    const double sweepAngle = pi - gap;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2 + (gap / 2),
      sweepAngle,
      false,
      paintNavy,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi / 2 + (gap / 2),
      sweepAngle,
      false,
      paintOrange,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
