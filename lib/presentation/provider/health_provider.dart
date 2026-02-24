import 'package:flutter/material.dart';
import '../../domain/entities/health_entity.dart';
import '../../domain/repositories/health_repository.dart';

class HealthProvider extends ChangeNotifier {
  final HealthRepository repository;

  HealthProvider(this.repository);

  bool loading = false;
  bool authorized = false;
  List<HealthEntity> todayData = [];
  List<double> weeklySteps = [];

  Future<void> loadData() async {
    loading = true;
    notifyListeners();
    await repository.init();
    authorized = await repository.requestPermissions();
    if (authorized) {
      todayData = await repository.fetchTodayData();
      weeklySteps = await repository.fetchWeeklySteps();
    }
    loading = false;
    notifyListeners();
  }

  Map<String, HealthEntity> getAggregatedData() {
    final Map<String, HealthEntity> aggregated = {};
    for (var e in todayData) {
      if (e.numericValue != null) {
        if (aggregated.containsKey(e.type)) {
          final current = aggregated[e.type]!;
          double newValue;
          if (e.type.contains("HEART") || e.type.contains("HRV")) {
            newValue = (current.numericValue! + e.numericValue!) / 2;
          } else {
            newValue = current.numericValue! + e.numericValue!;
          }
          aggregated[e.type] = HealthEntity(
            type: e.type,
            numericValue: newValue,
            unit: e.unit,
          );
        } else {
          aggregated[e.type] = e;
        }
      } else if (e.categoryValue != null) {
        aggregated[e.type] = e;
      }
    }
    return aggregated;
  }
}
