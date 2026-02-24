class HealthEntity {
  final String type;
  final double? numericValue; // for numeric data
  final String? categoryValue; // for category data
  final String unit;

  HealthEntity({
    required this.type,
    this.numericValue,
    this.categoryValue,
    required this.unit,
  });
}
