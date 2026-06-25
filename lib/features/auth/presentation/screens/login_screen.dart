import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gctl_apps/app/router/routes/route_paths.dart';
import 'package:gctl_apps/core/extensions/context/context_extensions.dart';
import 'package:gctl_apps/core/validators/form_validators.dart';
import 'package:gctl_apps/features/auth/presentation/providers/notifier/auth_notifier.dart';
import 'package:gctl_apps/shared/components/inputs/app_password_field/app_password_field.dart';
import 'package:gctl_apps/shared/components/inputs/app_text_field/app_text_field.dart';
import 'package:gctl_apps/shared/forms/app_form/app_form.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController(text: 'admin@gctl.app');
  final _passwordController = TextEditingController(text: 'admin123');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final notifier = ref.read(authNotifierProvider.notifier);
    final success = await notifier.login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) return;

    if (success) {
      context.go(RoutePaths.dashboard);
    } else {
      final error = ref.read(authNotifierProvider).errorMessage;
      context.showAppSnackBar(error ?? 'Login failed');
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.business,
                    size: 64,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'GCTL Apps',
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Enterprise Application Foundation',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  AppForm(
                    isLoading: authState.isLoading,
                    submitLabel: 'Login',
                    onSubmit: _login,
                    fields: [
                      AppFormField(
                        key: 'email',
                        builder: (_) => AppTextField(
                          controller: _emailController,
                          label: 'Email',
                          hint: 'Enter email',
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: const Icon(Icons.email_outlined),
                          validator: (v) => FormValidators.combine(v, [
                            FormValidators.required,
                            FormValidators.email,
                          ]),
                        ),
                      ),
                      AppFormField(
                        key: 'password',
                        builder: (_) => AppPasswordField(
                          controller: _passwordController,
                          validator: (v) => FormValidators.combine(v, [
                            FormValidators.required,
                            (value) => FormValidators.minLength(value, min: 6),
                          ]),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Dev login: admin@gctl.app / admin123',
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
