import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/health_utils.dart';
import '../provider/health_provider.dart';
import '../widgets/summary_card.dart';
import '../widgets/step_ring.dart';
import '../widgets/weekly_chart.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HealthProvider>();

    // Loading state
    if (provider.loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Not authorized
    if (!provider.authorized) {
      return Scaffold(
        body: Center(
          child: ElevatedButton(
            onPressed: () => provider.loadData(),
            child: const Text("Connect Health"),
          ),
        ),
      );
    }

    // Aggregated data (one value per type)
    final aggregated = provider.getAggregatedData();

    return Scaffold(
      appBar: AppBar(title: const Text("Health Dashboard")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Step ring
            if (aggregated.containsKey("STEPS"))
              StepRing(steps: aggregated["STEPS"]!.numericValue!),
            const SizedBox(height: 20),

            // Weekly chart
            if (provider.weeklySteps.isNotEmpty)
              WeeklyChart(data: provider.weeklySteps),
            if (provider.weeklySteps.isNotEmpty) const SizedBox(height: 20),

            // Summary cards in a wrap
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: aggregated.values.map((e) {
                final displayTitle = HealthUtils.friendlyTitle(e.type);
                final displayUnit = HealthUtils.friendlyUnit(e.type);
                final displayValue = e.numericValue ?? 0;

                return SummaryCard(
                  title: displayTitle,
                  value: displayValue,
                  unit: displayUnit,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
