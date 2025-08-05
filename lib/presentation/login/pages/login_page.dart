import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:rasa_app/core/helpers/widgets/buttons.dart';
import 'package:rasa_app/core/helpers/widgets/custom_text_field.dart';
import 'package:rasa_app/core/main/controllers/main/authentication_provider.dart';
import 'package:rasa_app/core/routers/router_name.dart';
import 'package:rasa_app/core/utils/constant/app_colors.dart';
import 'package:rasa_app/core/utils/extensions/build_context_ext.dart';

final passwordVisibleProvider = StateProvider<bool>((ref) => false);

class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final passwordController = useTextEditingController();
    final emailController = useTextEditingController();
    final isPasswordVisible = ref.watch(passwordVisibleProvider);
    final auth = ref.watch(authenticationProvider);
    // ⬇️ Trigger rebuild when input changes
    useListenable(emailController);
    useListenable(passwordController);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColor.primaryWhite,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    color: AppColor.textColor,
                    size: 20,
                  ),
                  onPressed: () => context.pop(),
                ),
              ),
              const Gap(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Login your',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 40,
                        ),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Account',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 40,
                        ),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
              const Gap(40),
              CustomTextField(
                controller: emailController,
                hintText: 'Enter Your Email',
                prefixIcon: const Icon(
                  Icons.email_outlined,
                  color: AppColor.prefixColor,
                ),
              ),
              const Gap(20),
              CustomTextField(
                controller: passwordController,
                hintText: 'Password',
                prefixIcon: const Icon(
                  Icons.lock_outline,
                  color: AppColor.prefixColor,
                ),
                obscureText: !isPasswordVisible,
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    color: AppColor.prefixColor,
                  ),
                  onPressed: () {
                    // Toggle password visibility state
                    ref.read(passwordVisibleProvider.notifier).state =
                        !isPasswordVisible;
                  },
                ),
              ),
              const Gap(40),
              Button.filled(
                borderRadius: 10,
                disabled: auth.isLoading ||
                    emailController.text.isEmpty ||
                    passwordController.text.isEmpty,
                onPressed: () {
                  ref.read(authenticationProvider.notifier).login(
                        email: emailController.text,
                        password: passwordController.text,
                        onError: (message) {
                          context.showErrorSnackbar(context, message);
                        },
                        onSuccess: (message) {
                          context.showSuccessDialog(context, message);
                          context.goNamed(RouteName.konsulen);
                        },
                      );
                },
                label: auth.isLoading ? 'Loading...' : 'Login',
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => context.pushNamed(RouteName.forgotPassword),
                  child: Text(
                    'Forgot Password?',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColor.textSecondaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
              ),
              const Gap(20),
              Align(
                alignment: Alignment.center,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Create New Account? ',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColor.textSecondaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    GestureDetector(
                      onTap: () => context.pushNamed(RouteName.register),
                      child: Text(
                        'Sign up',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColor.buttonColor,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
