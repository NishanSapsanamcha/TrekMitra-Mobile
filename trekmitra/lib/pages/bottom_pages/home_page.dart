import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/models/user_model.dart';
import 'package:trekmitra/view_models/dashboard_view_model.dart';
import 'package:trekmitra/widgets/my_trek_list_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.viewModel, required this.user});

  final DashboardViewModel viewModel;
  final UserModel user;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return MyTrekListWidget(
      treks: viewModel.treks,
      viewModel: viewModel,
      header: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Namaste, ${user.fullName.split(" ").first}",
              style: textTheme.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text("Popular treks in Nepal", style: textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}
