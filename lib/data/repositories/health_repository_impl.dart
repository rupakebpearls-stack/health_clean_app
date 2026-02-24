import 'package:health/health.dart';
import '../../domain/entities/health_entity.dart';
import '../../domain/repositories/health_repository.dart';

class HealthRepositoryImpl implements HealthRepository {
  final Health _health = Health();

  final List<HealthDataType> types = [
    HealthDataType.ATRIAL_FIBRILLATION_BURDEN,
    HealthDataType.BASAL_ENERGY_BURNED,
    HealthDataType.STEPS,
    HealthDataType.DISTANCE_WALKING_RUNNING,
    HealthDataType.DISTANCE_CYCLING,
    HealthDataType.ACTIVE_ENERGY_BURNED,
    HealthDataType.BASAL_ENERGY_BURNED,
    HealthDataType.MINDFULNESS,
    HealthDataType.EXERCISE_TIME,
    HealthDataType.HEART_RATE,
    HealthDataType.RESTING_HEART_RATE,
    HealthDataType.HEART_RATE_VARIABILITY_SDNN,
    HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
    HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
    HealthDataType.RESPIRATORY_RATE,
    HealthDataType.HEIGHT,
    HealthDataType.LEAN_BODY_MASS,
    HealthDataType.SLEEP_ASLEEP,
    HealthDataType.SLEEP_IN_BED,
    HealthDataType.SLEEP_AWAKE,
    HealthDataType.DIETARY_ENERGY_CONSUMED,
    HealthDataType.DIETARY_SUGAR,
    HealthDataType.DIETARY_SODIUM,
    HealthDataType.DIETARY_FIBER,
    HealthDataType.BLOOD_GLUCOSE,
    HealthDataType.MINDFULNESS,
    HealthDataType.MENSTRUATION_FLOW,
  ];

  @override
  Future<void> init() async => await _health.configure();

  @override
  Future<bool> requestPermissions() async =>
      await _health.requestAuthorization(types);

  @override
  Future<List<HealthEntity>> fetchTodayData() async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final data = await _health.getHealthDataFromTypes(
      types: types,
      startTime: start,
      endTime: now,
    );

    Map<String, double> numericAggregate = {};
    Map<String, String> categoryAggregate = {};

    for (var point in data) {
      if (point.value is NumericHealthValue) {
        final value = (point.value as NumericHealthValue).numericValue
            .toDouble();
        numericAggregate.update(point.type.name, (v) {
          if (point.type.name.contains("HEART") ||
              point.type.name.contains("HRV")) {
            return (v + value) / 2; // avg heart
          } else {
            return v + value; // sum others
          }
        }, ifAbsent: () => value);
      } else if (point.value is String) {
        categoryAggregate[point.type.name] = point.value.toString();
      }
    }

    List<HealthEntity> result = [];
    numericAggregate.forEach((key, value) {
      result.add(HealthEntity(type: key, numericValue: value, unit: ""));
    });
    categoryAggregate.forEach((key, value) {
      result.add(HealthEntity(type: key, categoryValue: value, unit: ""));
    });

    return result;
  }

  @override
  Future<List<double>> fetchWeeklySteps() async {
    final now = DateTime.now();
    List<double> weekly = [];
    for (int i = 6; i >= 0; i--) {
      final day = now.subtract(Duration(days: i));
      final start = DateTime(day.year, day.month, day.day);
      final end = start.add(const Duration(days: 1));
      final data = await _health.getHealthDataFromTypes(
        types: [HealthDataType.STEPS],
        startTime: start,
        endTime: end,
      );

      double total = 0;
      for (var point in data) {
        if (point.value is NumericHealthValue) {
          total += (point.value as NumericHealthValue).numericValue.toDouble();
        }
      }
      weekly.add(total);
    }
    return weekly;
  }
}
