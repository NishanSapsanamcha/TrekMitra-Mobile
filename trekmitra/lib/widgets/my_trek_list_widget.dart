import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/models/trek_model.dart';
import 'package:trekmitra/view_models/dashboard_view_model.dart';
import 'package:trekmitra/widgets/my_trek_card_widget.dart';

// Trek card ko list (Home, Explore, Saved ma use huncha)
class MyTrekListWidget extends StatelessWidget {
  const MyTrekListWidget({
    super.key,
    required this.treks,
    required this.viewModel,
    this.header,
    this.emptyText = "No treks found",
  });

  final List<TrekModel> treks;
  final DashboardViewModel viewModel;
  final Widget? header; // list mathi ko widget
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    if (treks.isEmpty && header == null) {
      return Center(child: Text(emptyText));
    }
    final offset = header == null ? 0 : 1;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: treks.length + offset,
      itemBuilder: (context, index) {
        if (index < offset) return header!;
        final trek = treks[index - offset];
        return MyTrekCardWidget(
          trek: trek,
          isSaved: viewModel.isSaved(trek),
          onToggleSaved: () => viewModel.toggleSaved(trek),
        );
      },
    );
  }
}
