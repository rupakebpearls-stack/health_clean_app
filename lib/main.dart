import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'data/repositories/health_repository_impl.dart';
import 'presentation/provider/health_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => HealthProvider(HealthRepositoryImpl()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
