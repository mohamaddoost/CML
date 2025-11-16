import 'package:flutter/material.dart';

class AppLoader extends StatelessWidget {
  final bool isFullscreen;
  final String? message;
  final double size;

  const AppLoader({
    super.key,
    this.isFullscreen = false,
    this.message,
    this.size = 40,
  });

  @override
  Widget build(BuildContext context) {
    final loader = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: size,
          width: size,
          child: const CircularProgressIndicator(),
        ),
        if (message != null) ...[
          const SizedBox(height: 12),
          Text(
            message!,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ]
      ],
    );

    if (isFullscreen) {
      return Center(child: loader);
    }

    return loader;
  }
}
