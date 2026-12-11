import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';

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
    this.fillColor = Colors.white,
    this.suffixIcon,
  });

  final TextEditingController controller;
  final String labelText;
  final IconData prefixIcon;
  final String? hintText;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final bool isObscure;
  final Color fillColor;
  final Widget? suffixIcon; // jastai email ma green tick

  @override
  State<MyTextFormFieldWidget> createState() => _MyTextFormFieldWidgetState();
}

class _MyTextFormFieldWidgetState extends State<MyTextFormFieldWidget> {
  // Password lukaune ki dekhaune
  late bool hideText = widget.isObscure;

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
        // Field mathi ko label
        Padding(
          padding: EdgeInsets.only(left: 4),
          child: Text(
            widget.labelText,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textGrey,
            ),
          ),
        ),
        SizedBox(height: 4),
        TextFormField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          obscureText: hideText,
          validator: widget.validator,
          style: TextStyle(fontSize: 14, color: AppColors.textDark),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: TextStyle(fontSize: 14, color: AppColors.textLight),
            filled: true,
            fillColor: widget.fillColor,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(vertical: 14),
            prefixIcon: Icon(
              widget.prefixIcon,
              size: 20,
              color: AppColors.textGrey,
            ),
            // Password ma eye button, natra pathayeko suffixIcon
            suffixIcon: widget.isObscure
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        hideText = !hideText;
                      });
                    },
                    icon: Icon(
                      hideText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 20,
                      color: AppColors.textGrey,
                    ),
                  ) // IconButton
                : widget.suffixIcon,
            border: myBorder(Colors.transparent),
            enabledBorder: myBorder(Colors.black.withValues(alpha: 0.05)),
            focusedBorder: myBorder(AppColors.primary),
            errorBorder: myBorder(Colors.red),
            focusedErrorBorder: myBorder(Colors.red),
          ), // InputDecoration
        ), // TextFormField
      ],
    ); // Column
  }
}
