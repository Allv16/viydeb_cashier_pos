// lib/features/transaction/presentation/components/receipt/receipt_dashed_divider.dart
import 'package:flutter/material.dart';

class ReceiptDashedDivider extends StatelessWidget {
  final Color? color;

  const ReceiptDashedDivider({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    final dashColor = color ?? Theme.of(context).colorScheme.outlineVariant;
    return SizedBox(
      height: 1,
      width: double.infinity,
      child: CustomPaint(
        painter: DashedLinePainter(color: dashColor),
      ),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final Color color;
  final double dashWidth;
  final double dashGap;

  const DashedLinePainter({
    required this.color,
    this.dashWidth = 5,
    this.dashGap = 4,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashGap;
    }
  }

  @override
  bool shouldRepaint(covariant DashedLinePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.dashWidth != dashWidth ||
        oldDelegate.dashGap != dashGap;
  }
}
