import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';

class MyMountainWidget extends StatelessWidget {
  const MyMountainWidget({
    super.key,
    required this.badgeText,
    required this.badgeIcon,
    this.height = 260,
  });

  final String badgeText;
  final IconData badgeIcon;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          children: [
            // Aakash (sky) gradient
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFE2ECE0),
                      Color(0xFFEDF4EC),
                      AppColors.card,
                    ],
                  ),
                ),
              ),
            ),

            // Surya (sun)
            Positioned(
              right: 32,
              top: 24,
              child: Container(
                width: 64,
                height: 64,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Color(0xFFFFDDB5).withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                ),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.sun.withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),

            // Pahad (mountains) code le draw gareko
            Positioned.fill(child: CustomPaint(painter: _MountainPainter())),

            // Mathi baya ko "Offline engine ready" pill
            Positioned(
              left: 12,
              top: 12,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.darkGreen,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 6),
                    Text(
                      "OFFLINE ENGINE READY",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.55,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Tala daya ko badge
            Positioned(
              right: 12,
              bottom: 12,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.background.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(badgeIcon, size: 13, color: AppColors.darkGreen),
                    SizedBox(width: 4),
                    Text(
                      badgeText,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ), // Stack
      ),
    ); // ClipRRect
  }
}

// Pahad draw garne painter (w = width, h = height)
class _MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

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
