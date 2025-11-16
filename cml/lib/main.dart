import 'package:cml/core/routing/app_router.dart';
import 'package:cml/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: CmlCareApp()));
}

class CmlCareApp extends StatelessWidget {
  const CmlCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    

    return MaterialApp.router(
      title: 'CML Care',
      debugShowCheckedModeBanner: false,
      routerConfig: AppRouter.router,
      theme: AppTheme.lightTheme,   // ← تم واقعی پروژه
      darkTheme: AppTheme.darkTheme, // ← در صورت تعریف نسخه تاریک
    );
  }
}

