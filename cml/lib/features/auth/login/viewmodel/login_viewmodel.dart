import 'package:cml/core/routing/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class LoginViewModel extends Notifier<LoginState> {
  @override
  LoginState build() => LoginState();

  // کنترلرها
  final phoneCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  void togglePassword() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  Future<void> login(BuildContext context) async {
    if (phoneCtrl.text.isEmpty || passCtrl.text.isEmpty) return;

    state = state.copyWith(isLoading: true);

    await Future.delayed(const Duration(seconds: 2));

    state = state.copyWith(isLoading: false);

    // AppRouter.goHome(context);
  }
}

class LoginState {
  final bool isLoading;
  final bool obscurePassword;

  LoginState({
    this.isLoading = false,
    this.obscurePassword = true,
  });

  LoginState copyWith({
    bool? isLoading,
    bool? obscurePassword,
  }) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      obscurePassword: obscurePassword ?? this.obscurePassword,
    );
    }
}

// provider
final loginProvider =
    NotifierProvider<LoginViewModel, LoginState>(() => LoginViewModel());
