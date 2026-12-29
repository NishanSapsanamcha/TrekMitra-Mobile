import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/view_models/dashboard_view_model.dart';
import 'package:trekmitra/widgets/my_trek_list_widget.dart';

class SavedPage extends StatelessWidget {
  const SavedPage({super.key, required this.viewModel});

  final DashboardViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return MyTrekListWidget(
      treks: viewModel.savedTreks,
      viewModel: viewModel,
      emptyText: "Tap the heart on a trek to save it",
    );
  }
}
