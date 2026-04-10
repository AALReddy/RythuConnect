/// Listing model representing a crop offering posted by a farmer.
class Listing {
  Listing({
    required this.cropType,
    this.variety,
    required this.quantityKg,
    required this.expectedPricePerKg,
    this.harvestDateIso,
    this.qualityGrade,
  });

  final String cropType;
  final String? variety;
  final double quantityKg;
  final double expectedPricePerKg;
  final String? harvestDateIso; // ISO-8601 date string
  final String? qualityGrade;
}

