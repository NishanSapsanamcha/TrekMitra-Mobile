import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';

class MyPillWidget extends StatelessWidget {
  const MyPillWidget({
    super.key,
    required this.text,
    this.icon,
    this.backgroundColor = AppColors.pill,
    this.textColor = AppColors.textGrey,
  });

  final String text;
  final IconData? icon;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: textColor),
            SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
          ),
        ],
      ), // Row
    ); // Container
  }
}
