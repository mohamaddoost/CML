import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/page_title.dart';
import '../../../../core/widgets/custom_textfield.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/app_loader.dart';
import '../viewmodel/login_viewmodel.dart';
import '../widgets/login_header.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginProvider);
    final vm = ref.read(loginProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            textDirection: TextDirection.rtl,

            children: [
              const SizedBox(height: 20),

              const LoginHeader(),

              const SizedBox(height: 20),

              const PageTitle(title: "ورود به حساب"),

              const SizedBox(height: 20),

              CustomTextField(
                controller: vm.phoneCtrl,
                label: "شماره موبایل",
                // keyboardType: TextInputType.phone,
                // prefixIcon: Icons.phone,
              ),

              const SizedBox(height: 16),

              CustomTextField(
                controller: vm.passCtrl,
                label: "رمز عبور",
                obscureText: state.obscurePassword,
                // prefixIcon: Icons.lock_outline,
                // suffixIcon: IconButton(
                //   icon: Icon(state.obscurePassword
                //       ? Icons.visibility_off
                //       : Icons.visibility),
                //   onPressed: vm.togglePassword,
                // ),
              ),

              const SizedBox(height: 28),

              state.isLoading
                  ? const Center(child: AppLoader(size: 32))
                  : PrimaryButton(
                      text: "ورود",
                      onPressed: () => vm.login(context),
                    ),

              const Spacer(),

              Center(
                child: TextButton(
                  onPressed: () {},
                  child: const Text("فراموشی رمز عبور؟"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
