import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/models/trek_model.dart';
import 'package:trekmitra/widgets/my_mountain_widget.dart';

class MyTrekCardWidget extends StatelessWidget {
  const MyTrekCardWidget({
    super.key,
    required this.trek,
    required this.isSaved,
    required this.onToggleSaved,
  });

  final TrekModel trek;
  final bool isSaved;
  final VoidCallback onToggleSaved;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const MyMountainWidget(height: 120),
          ListTile(
            title: Text(trek.name, style: textTheme.titleMedium),
            subtitle: Text("${trek.region} • ${trek.difficulty}"),
            trailing: IconButton(
              tooltip: isSaved ? "Remove from saved" : "Save trek",
              onPressed: onToggleSaved,
              icon: Icon(isSaved ? Icons.favorite : Icons.favorite_border),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Text(
              "${trek.days} days • ${trek.maxAltitude} m • ${trek.bestSeason}",
              style: textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
