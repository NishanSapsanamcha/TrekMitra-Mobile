import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/widgets/my_input_decoration.dart';

class MyDropdownWidget extends StatelessWidget {
  const MyDropdownWidget({
    super.key,
    required this.labelText,
    required this.items,
    required this.value,
    required this.onChanged,
    required this.prefixIcon,
    this.validator,
  });

  final String labelText;
  final List<String> items;
  final String? value;
  final ValueChanged<String?> onChanged;
  final IconData prefixIcon;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true, // lamo question ma overflow nahos
      validator: validator,
      onChanged: onChanged,
      items: [
        for (final item in items)
          DropdownMenuItem(
            value: item,
            child: Text(item, overflow: TextOverflow.ellipsis),
          ),
      ],
      decoration: myInputDecoration(
        labelText: labelText,
        prefixIcon: prefixIcon,
      ),
    );
  }
}
