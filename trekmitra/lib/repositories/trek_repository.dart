import 'package:trekmitra/models/trek_model.dart';

// Trek data ko contract. Pachi Express API bata lyauda yo implement garne
// (tyo bela Future return garnu parcha)
abstract class TrekRepository {
  List<TrekModel> getTreks();
}

// Ahile ko lagi dummy data
class DummyTrekRepository implements TrekRepository {
  @override
  List<TrekModel> getTreks() => const [
    TrekModel(
      id: "ebc",
      name: "Everest Base Camp",
      region: "Khumbu",
      difficulty: "Hard",
      days: 14,
      maxAltitude: 5364,
      bestSeason: "Mar–May, Sep–Nov",
    ),
    TrekModel(
      id: "abc",
      name: "Annapurna Base Camp",
      region: "Annapurna",
      difficulty: "Moderate",
      days: 10,
      maxAltitude: 4130,
      bestSeason: "Mar–May, Sep–Nov",
    ),
    TrekModel(
      id: "circuit",
      name: "Annapurna Circuit",
      region: "Annapurna",
      difficulty: "Hard",
      days: 15,
      maxAltitude: 5416,
      bestSeason: "Mar–Apr, Oct–Nov",
    ),
    TrekModel(
      id: "langtang",
      name: "Langtang Valley",
      region: "Langtang",
      difficulty: "Moderate",
      days: 8,
      maxAltitude: 3870,
      bestSeason: "Mar–May, Oct–Dec",
    ),
    TrekModel(
      id: "poonhill",
      name: "Ghorepani Poon Hill",
      region: "Annapurna",
      difficulty: "Easy",
      days: 5,
      maxAltitude: 3210,
      bestSeason: "Oct–Apr",
    ),
  ];
}
