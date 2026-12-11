import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';

class MyDropdownWidget extends StatelessWidget {
  const MyDropdownWidget({
    super.key,
    required this.labelText,
    required this.items,
    required this.value,
    required this.onChanged,
    required this.prefixIcon,
    this.hintText,
    this.validator,
    this.fillColor = Colors.white,
  });

  final String labelText;
  final List<String> items;
  final String? value;
  final ValueChanged<String?> onChanged;
  final IconData prefixIcon;
  final String? hintText;
  final String? Function(String?)? validator;
  final Color fillColor;

  OutlineInputBorder myBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color, width: 1.5),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Padding(
          padding: EdgeInsets.only(left: 4),
          child: Text(
            labelText,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textGrey,
            ),
          ),
        ),
        SizedBox(height: 4),
        DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true, // lamo question ma overflow nahos
          validator: validator,
          onChanged: onChanged,
          hint: Text(
            hintText ?? "",
            style: TextStyle(fontSize: 14, color: AppColors.textLight),
          ),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 14, color: AppColors.textDark),
              ),
            );
          }).toList(),
          decoration: InputDecoration(
            filled: true,
            fillColor: fillColor,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 8),
            prefixIcon: Icon(prefixIcon, size: 20, color: AppColors.textGrey),
            border: myBorder(Colors.transparent),
            enabledBorder: myBorder(Colors.black.withValues(alpha: 0.05)),
            focusedBorder: myBorder(AppColors.primary),
            errorBorder: myBorder(Colors.red),
            focusedErrorBorder: myBorder(Colors.red),
          ), // InputDecoration
        ), // DropdownButtonFormField
      ],
    ); // Column
  }
}
