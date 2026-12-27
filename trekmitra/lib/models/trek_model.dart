// Trek ko data
class TrekModel {
  final String id;
  final String name;
  final String region;
  final String difficulty; // Easy, Moderate, Hard
  final int days;
  final int maxAltitude; // meter ma
  final String bestSeason;

  const TrekModel({
    required this.id,
    required this.name,
    required this.region,
    required this.difficulty,
    required this.days,
    required this.maxAltitude,
    required this.bestSeason,
  });

  // Search garda naam wa region milyo ki
  bool matches(String query) {
    final text = query.trim().toLowerCase();
    return name.toLowerCase().contains(text) ||
        region.toLowerCase().contains(text);
  }
}
