import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartledger_ai_flutter/core/theme/app_colors.dart';
import 'package:smartledger_ai_flutter/core/theme/app_text_styles.dart';

import 'package:smartledger_ai_flutter/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:smartledger_ai_flutter/features/auth/presentation/bloc/auth_event.dart';
import 'package:smartledger_ai_flutter/features/auth/presentation/bloc/auth_state.dart';
import 'package:smartledger_ai_flutter/features/auth/presentation/screens/otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _serverError;

  Future<void> _handleLogin(BuildContext context) async {
    setState(() => _serverError = null); // Clear previous errors
    // Validate the form
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final email = _emailController.text.trim();
    context.read<AuthBloc>().add(RequestOtpEvent(email));
  }

  @override
  Widget build(BuildContext context) {
    const Color darkBlue = AppColors.darkBlue;
    const Color accentRed = AppColors.red;
    const Color inputBorderColor = AppColors.inputBorderColor;
    const Color inputFillColor = AppColors.surfaceDark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthOtpSent) {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => OtpScreen(email: state.email)),
            );
          } else if (state is AuthError) {
             setState(() {
               _serverError = state.message;
             });
          }
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            return CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          'img/Logo.png',
                          height: 50,
                          fit: BoxFit.contain,
                        ),
                        const Spacer(),
                        Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 400),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Sign In',
                                    style: AppTextStyles.h1,
                                  ),
                                  const SizedBox(height: 32),
                                  Text(
                                    'Email',
                                    style: Theme.of(context).textTheme.titleSmall,
                                  ),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: _emailController,
                                    onChanged: (_) {
                                      if (_serverError != null) {
                                        setState(() => _serverError = null);
                                      }
                                    },
                                    validator: (value) {
                                      // If server returned an error, show it here? 
                                      // Actually, usually server errors are separate from format validation.
                                      // But user wants it explicit. We will show a separate error Text widget below.
                                      
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter your email';
                                      }
                                      
                                      // 1. Basic Format Validation
                                      final emailRegex = RegExp(r'^[a-zA-Z0-9._]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                                      if (!emailRegex.hasMatch(value)) {
                                        return 'Please enter a valid email format';
                                      }
                                      
                                      // 2. Strict Username Validation (Min 3 chars, must start with letter)
                                      final parts = value.split('@');
                                      final username = parts[0];
                                      final domain = parts[1];

                                      if (username.length < 3) {
                                        return 'Username is too short';
                                      }
                                      // Ensure starts with letter
                                      if (!RegExp(r'^[a-zA-Z]').hasMatch(username)) {
                                        return 'Email must start with a letter';
                                      }

                                      // 3. Block Public Domains (Enforce Work Email)
                                      final publicDomains = [
                                        'gmail.com', 'yahoo.com', 'hotmail.com', 'outlook.com', 
                                        'live.com', 'icloud.com', 'aol.com', 'protonmail.com'
                                      ];
                                      
                                      if (publicDomains.any((d) => domain.toLowerCase().contains(d))) {
                                        return 'Please use a work email address';
                                      }

                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      hintText: 'name@example.com',
                                      filled: true,
                                      hintStyle: Theme.of(context).inputDecorationTheme.hintStyle,
                                      // Show error border if server error acts as validation
                                      errorText: _serverError, 
                                    ),
                                  ),
                                  // Removed SizedBox(height: 24) to keep it tighter if error shows
                                  const SizedBox(height: 24),
                                  SizedBox(
                                    width: double.infinity,
                                    height: 52,
                                    child: BlocBuilder<AuthBloc, AuthState>(
                                      builder: (context, state) {
                                        final isLoading = state is AuthLoading;
                                        return ElevatedButton(
                                          onPressed: isLoading ? null : () => _handleLogin(context),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Theme.of(context).colorScheme.primary,
                                            foregroundColor: Theme.of(context).colorScheme.onPrimary,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            elevation: 0,
                                          ),

                                        child: isLoading
                                            ? const SizedBox(
                                                width: 20,
                                                height: 20,
                                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                            : Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    'Sign in with OTP',
                                                    style: AppTextStyles.button,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  const Icon(Icons.arrow_forward, size: 20),
                                                ],
                                              ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Center(
                                  child: RichText(
                                    text: TextSpan(
                                      text: "Don't have an account yet? ",
                                      style: Theme.of(context).textTheme.bodyMedium,
                                      children: [
                                        TextSpan(
                                          text: 'Sign Up',
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            color: Theme.of(context).colorScheme.tertiary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ),
                        ),
                        const Spacer(flex: 2),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
