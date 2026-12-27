import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';

// TextField ra dropdown ko common design
InputDecoration myInputDecoration({
  required IconData prefixIcon,
  String? labelText,
  String? hintText,
  Widget? suffixIcon,
}) {
  return InputDecoration(
    labelText: labelText,
    hintText: hintText,
    filled: true,
    fillColor: AppColors.card,
    prefixIcon: Icon(prefixIcon),
    suffixIcon: suffixIcon,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );
}
