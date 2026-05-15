enum DishStatus { pending, approved, needsEdit }

class Dish {
  const Dish({
    required this.id,
    required this.code,
    required this.name,
    required this.category,
    required this.cuisine,
    required this.pronunciation,
    required this.hindi,
    required this.ingredients,
    required this.allergens,
    required this.pairing,
    required this.origin,
    required this.guestExplain,
    required this.hindiExplain,
    required this.spice,
    required this.vegetarian,
    required this.confidence,
    required this.status,
    required this.image,
    this.prep = '',
    this.jain = false,
    this.vegan = false,
    this.glutenFree = false,
    this.serviceTips = const [],
    this.scenario = '',
  });

  final String id;
  final String code;
  final String name;
  final String category;
  final String cuisine;
  final String pronunciation;
  final String hindi;
  final List<String> ingredients;
  final List<String> allergens;
  final String pairing;
  final String origin;
  final String guestExplain;
  final String hindiExplain;
  final int spice;
  final bool vegetarian;
  final double confidence;
  final DishStatus status;
  final String image;
  final String prep;
  final bool jain;
  final bool vegan;
  final bool glutenFree;
  final List<String> serviceTips;
  final String scenario;
}

class OutletScore {
  const OutletScore(this.name, this.ready, this.delta);
  final String name;
  final int ready;
  final String delta;
}
