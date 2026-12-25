import 'package:flutter/material.dart';

import '../app_theme.dart';

class CatalogBanner extends StatelessWidget {
  const CatalogBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Palette.forest,
        borderRadius: BorderRadius.circular(24),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            const Positioned(
              right: -26,
              bottom: -20,
              width: 190,
              height: 188,
              child: CustomPaint(painter: _LeafPattern()),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'DAPUR SEHARI-HARI',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Palette.lime,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 9),
                  const Text(
                    'Pasar pilihan\nuntuk dapurmu.',
                    style: TextStyle(
                      fontFamily: 'Fraunces',
                      color: Palette.white,
                      fontSize: 32,
                      height: 1.02,
                      letterSpacing: -0.7,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LeafPattern extends CustomPainter {
  const _LeafPattern();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 190, size.height / 188);
    final fill = Paint()..color = const Color(0xFF244E3B);
    final stroke = Paint()
      ..color = const Color(0xFF53856A)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final outerLeaf = Path()
      ..moveTo(33, 192)
      ..cubicTo(21, 108, 71, 33, 156, 12)
      ..cubicTo(170, 88, 110, 158, 33, 192)
      ..close();
    final lowerLeaf = Path()
      ..moveTo(33, 192)
      ..cubicTo(90, 96, 141, 93, 197, 109)
      ..cubicTo(166, 173, 101, 195, 33, 192)
      ..close();
    canvas.drawPath(outerLeaf, fill);
    canvas.drawPath(outerLeaf, stroke);
    canvas.drawPath(lowerLeaf, fill);
    canvas.drawPath(lowerLeaf, stroke);
    canvas.drawPath(
      Path()
        ..moveTo(33, 192)
        ..quadraticBezierTo(91, 132, 139, 38)
        ..moveTo(33, 192)
        ..quadraticBezierTo(84, 161, 165, 125),
      stroke,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LeafPattern oldDelegate) => false;
}
