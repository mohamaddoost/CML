import 'package:cml/core/routing/app_router.dart';
import 'package:flutter/material.dart';

class SplashViewModel {
  final ValueNotifier<bool> isLoading = ValueNotifier(true);

  Future<void> init(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));

    // TODO: چک کردن توکن از storage
    final bool loggedIn = false;

    if (loggedIn) {
      AppRouter.goHome(context);
    } else {
      AppRouter.goLogin(context);
    }

    isLoading.value = false;
  }

  void dispose() {
    isLoading.dispose();
  }
}
