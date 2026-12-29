import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/app_colors.dart';

// Logo + title + subtitle (splash, login, signup ma use huncha)
class MyHeaderWidget extends StatelessWidget {
  const MyHeaderWidget({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 36,
          backgroundColor: AppColors.card,
          child: Icon(
            Icons.landscape,
            size: 40,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium,
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(color: AppColors.textGrey),
        ),
      ],
    );
  }
}
