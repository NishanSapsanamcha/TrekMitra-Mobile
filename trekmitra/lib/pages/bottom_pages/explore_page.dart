import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/view_models/dashboard_view_model.dart';
import 'package:trekmitra/widgets/my_input_decoration.dart';
import 'package:trekmitra/widgets/my_trek_list_widget.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key, required this.viewModel});

  final DashboardViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final treks = viewModel.filteredTreks;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            onChanged: viewModel.search,
            decoration: myInputDecoration(
              hintText: "Search by trek or region",
              prefixIcon: Icons.search,
            ),
          ),
        ),
        const SizedBox(height: 8),
        // Difficulty filter
        Wrap(
          spacing: 8,
          children: [
            for (final level in DashboardViewModel.difficulties)
              ChoiceChip(
                label: Text(level),
                selected: viewModel.difficulty == level,
                onSelected: (_) => viewModel.setDifficulty(level),
              ),
          ],
        ),
        Expanded(
          child: MyTrekListWidget(treks: treks, viewModel: viewModel),
        ),
      ],
    );
  }
}
