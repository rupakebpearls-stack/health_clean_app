import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class StepRing extends StatelessWidget {
  final double steps;

  const StepRing({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    const goal = 10000.0;
    final percent = (steps / goal).clamp(0.0, 1.0);

    return CircularPercentIndicator(
      radius: 120,
      lineWidth: 15,
      percent: percent,
      center: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            steps.toInt().toString(),
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const Text("Steps"),
        ],
      ),
      progressColor: Colors.blue,
      backgroundColor: Colors.grey.shade300,
      circularStrokeCap: CircularStrokeCap.round,
    );
  }
}
