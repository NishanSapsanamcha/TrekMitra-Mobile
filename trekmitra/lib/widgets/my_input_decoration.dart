import 'package:material_ui/material_ui.dart';

// TextField ko common design (baki style theme bata aaucha)
InputDecoration myInputDecoration({
  required IconData prefixIcon,
  String? labelText,
  String? hintText,
  Widget? suffixIcon,
}) {
  return InputDecoration(
    labelText: labelText,
    hintText: hintText,
    prefixIcon: Icon(prefixIcon),
    suffixIcon: suffixIcon,
  );
}
