import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';

class MyButtonWidget extends StatelessWidget {
  const MyButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.showArrow = false,
  });

  final String text;
  final VoidCallback onPressed;
  final IconData? icon; // text agadi ko icon
  final bool showArrow; // text pachi ko → arrow

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[Icon(icon, size: 18), SizedBox(width: 8)],
            Text(
              text,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            if (showArrow) ...[
              SizedBox(width: 8),
              Icon(Icons.arrow_forward, size: 18),
            ],
          ],
        ), // Row
      ), // ElevatedButton
    ); // SizedBox
  }
}
