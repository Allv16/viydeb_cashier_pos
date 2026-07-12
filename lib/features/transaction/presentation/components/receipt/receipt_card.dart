// lib/features/transaction/presentation/components/receipt/receipt_card.dart
import 'package:flutter/material.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';

class ReceiptCard extends StatelessWidget {
  final Widget child;
  static const double _notchRadius = 6;

  const ReceiptCard({super.key, required this.child});

  Widget _notchStrip(Color color, {required bool centerAtBottom}) {
    return ClipRect(
      child: SizedBox(
        height: _notchRadius,
        width: double.infinity,
        child: CustomPaint(
          painter: ScallopedEdgePainter(
            color: color,
            radius: _notchRadius,
            centerAtBottom: centerAtBottom,
          ),
          size: Size.infinite,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final notchColor = Theme.of(context).scaffoldBackgroundColor;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _notchStrip(notchColor, centerAtBottom: false),
        Container(
          width: double.infinity,
          color: AppColors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: PaddingConstants.PADDING_LARGE,
            vertical: PaddingConstants.PADDING_DEFAULT,
          ),
          child: child,
        ),
        _notchStrip(notchColor, centerAtBottom: true),
      ],
    );
  }
}

class ScallopedEdgePainter extends CustomPainter {
  final Color color;
  final double radius;
  final bool centerAtBottom;

  const ScallopedEdgePainter({
    required this.color,
    this.radius = 6,
    this.centerAtBottom = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final centerY = centerAtBottom ? size.height : 0.0;
    final count = (size.width / (radius * 2)).ceil() + 1;
    for (var i = 0; i < count; i++) {
      final cx = radius + i * radius * 2;
      canvas.drawCircle(Offset(cx, centerY), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant ScallopedEdgePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.radius != radius ||
        oldDelegate.centerAtBottom != centerAtBottom;
  }
}
