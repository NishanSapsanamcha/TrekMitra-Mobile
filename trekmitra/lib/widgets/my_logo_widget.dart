import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';

// TrekMitra ko logo: hariyo box ma pahad + naam
class MyLogoWidget extends StatelessWidget {
  const MyLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.terrain,
            color: AppColors.onPrimary,
            size: 22,
          ),
        ),
        const SizedBox(width: 10),
        const Text.rich(
          TextSpan(
            text: "Trek",
            children: [
              TextSpan(
                text: "Mitra",
                style: TextStyle(color: AppColors.primary),
              ),
            ],
          ),
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
