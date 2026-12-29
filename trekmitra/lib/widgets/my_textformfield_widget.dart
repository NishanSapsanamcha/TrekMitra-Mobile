import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/widgets/my_input_decoration.dart';

class MyTextFormFieldWidget extends StatefulWidget {
  const MyTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.labelText,
    required this.prefixIcon,
    this.hintText,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.isObscure = false,
  });

  final TextEditingController controller;
  final String labelText;
  final IconData prefixIcon;
  final String? hintText;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final bool isObscure;

  @override
  State<MyTextFormFieldWidget> createState() => _MyTextFormFieldWidgetState();
}

class _MyTextFormFieldWidgetState extends State<MyTextFormFieldWidget> {
  // Password lukaune ki dekhaune
  late bool hideText = widget.isObscure;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      obscureText: hideText,
      validator: widget.validator,
      decoration: myInputDecoration(
        labelText: widget.labelText,
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon,
        // Password ma eye button
        suffixIcon: widget.isObscure
            ? IconButton(
                onPressed: () => setState(() => hideText = !hideText),
                icon: Icon(
                  hideText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
              )
            : null,
      ),
    );
  }
}
