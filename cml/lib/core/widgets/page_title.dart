import 'package:flutter/material.dart';
import '../theme/app_typography.dart';

class PageTitle extends StatelessWidget {
  final String title;

  const PageTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(title, style: AppTypography.textTheme.headlineLarge);
  }
}
