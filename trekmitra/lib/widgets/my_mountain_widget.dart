import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';

// Code le draw gareko mountain picture
class MyMountainWidget extends StatelessWidget {
  const MyMountainWidget({super.key, this.height = 260});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE2ECE0), AppColors.card],
          ),
        ),
        // Scroll garda feri feri paint nahos
        child: RepaintBoundary(child: CustomPaint(painter: _MountainPainter())),
      ),
    );
  }
}

// Pahad draw garne painter (w = width, h = height)
class _MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Surya (sun)
    canvas.drawCircle(
      Offset(0.85 * w, 0.22 * h),
      0.09 * h,
      Paint()..color = AppColors.sun,
    );

    // Pachadi ko halka pahad
    final back = Path()
      ..moveTo(0.15 * w, h)
      ..lineTo(0.37 * w, 0.33 * h)
      ..lineTo(0.50 * w, 0.55 * h)
      ..lineTo(0.62 * w, h)
      ..close();
    canvas.drawPath(back, Paint()..color = Color(0xFFD3DDD0));
    drawSnow(canvas, 0.37 * w, 0.33 * h, w, h);

    // Sabai bhanda aglo pahad
    final big = Path()
      ..moveTo(0.45 * w, h)
      ..lineTo(0.67 * w, 0.25 * h)
      ..lineTo(0.90 * w, h)
      ..close();
    canvas.drawPath(big, Paint()..color = Color(0xFFA9BBA4));
    drawSnow(canvas, 0.67 * w, 0.25 * h, w, h);

    // Baya ko pahad
    final left = Path()
      ..moveTo(0, h)
      ..lineTo(0, 0.75 * h)
      ..lineTo(0.20 * w, 0.53 * h)
      ..lineTo(0.48 * w, h)
      ..close();
    canvas.drawPath(left, Paint()..color = Color(0xFF8DA387));

    // Daya ko gadha pahad
    final right = Path()
      ..moveTo(0.55 * w, h)
      ..lineTo(0.84 * w, 0.47 * h)
      ..lineTo(w, 0.70 * h)
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(right, Paint()..color = Color(0xFF5D7E56));

    // Tala ko hariyo dada
    final ground = Path()
      ..moveTo(0, h)
      ..lineTo(0, 0.92 * h)
      ..quadraticBezierTo(0.35 * w, 0.80 * h, 0.65 * w, 0.88 * h)
      ..quadraticBezierTo(0.85 * w, 0.93 * h, w, 0.90 * h)
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(ground, Paint()..color = Color(0xFF2E5B28));
  }

  // Pahad ko tuppo ma hiun (snow)
  void drawSnow(Canvas canvas, double px, double py, double w, double h) {
    final snow = Path()
      ..moveTo(px, py)
      ..lineTo(px + 0.03 * w, py + 0.10 * h)
      ..lineTo(px + 0.012 * w, py + 0.075 * h)
      ..lineTo(px, py + 0.095 * h)
      ..lineTo(px - 0.012 * w, py + 0.075 * h)
      ..lineTo(px - 0.03 * w, py + 0.10 * h)
      ..close();
    canvas.drawPath(snow, Paint()..color = Color(0xFFF4F7F2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
