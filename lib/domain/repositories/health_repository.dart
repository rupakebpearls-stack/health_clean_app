import '../entities/health_entity.dart';

abstract class HealthRepository {
  Future<void> init();
  Future<bool> requestPermissions();
  Future<List<HealthEntity>> fetchTodayData();
  Future<List<double>> fetchWeeklySteps();
}
