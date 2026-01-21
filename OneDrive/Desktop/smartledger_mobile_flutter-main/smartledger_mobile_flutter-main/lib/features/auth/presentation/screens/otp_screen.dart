import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartledger_ai_flutter/core/theme/app_colors.dart';
import 'package:smartledger_ai_flutter/core/theme/app_text_styles.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';

import 'package:smartledger_ai_flutter/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:smartledger_ai_flutter/features/auth/presentation/bloc/auth_event.dart';
import 'package:smartledger_ai_flutter/features/auth/presentation/bloc/auth_state.dart';
import 'package:smartledger_ai_flutter/features/company/presentation/screens/company_selection_screen.dart';

class OtpScreen extends StatefulWidget {
  final String email;

  const OtpScreen({super.key, required this.email});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController _otpController = TextEditingController();
  
  // Timer related
  Timer? _timer;
  int _start = 60; // 60 seconds countdown
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
    super.dispose();
  }

  void startTimer() {
    // Check mounted because timer continues asynchronously
     if (!mounted) return;
     
    setState(() {
      _start = 60;
      _canResend = false;
    });
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (!mounted) {
           timer.cancel();
           return;
        }
        if (_start == 0) {
          setState(() {
            timer.cancel();
            _canResend = true;
          });
        } else {
          setState(() {
            _start--;
          });
        }
      },
    );
  }

  void _verifyOtp() {
    if (_otpController.length != 6) return;
    context.read<AuthBloc>().add(VerifyOtpEvent(email: widget.email, otp: _otpController.text.trim()));
  }

  @override
  Widget build(BuildContext context) {
    const Color darkBlue = AppColors.darkBlue;
    const Color successGreen = AppColors.successGreen;
    const Color orangeColor = AppColors.orange;

    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: AppTextStyles.h4.copyWith(
        fontSize: 20,
        color: Theme.of(context).colorScheme.primary,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(234, 239, 243, 1)),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: Theme.of(context).colorScheme.onSurface),
      borderRadius: BorderRadius.circular(8),
    );

    final submittedPinTheme = defaultPinTheme.copyDecorationWith(
      color: Theme.of(context).colorScheme.surface,
    );

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Theme.of(context).iconTheme.color),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
             Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const CompanySelectionScreen()),
            );
          } else if (state is AuthError) {
             ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(content: Text(state.message)),
             );
          } else if (state is AuthOtpSent) {
             // If we resent code
             startTimer();
             ScaffoldMessenger.of(context).showSnackBar(
               const SnackBar(content: Text("OTP Resent")),
             );
          }
        },
        child: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                color: Theme.of(context).colorScheme.surface,
                child: Row(
                  children: [
                     Icon(Icons.check_circle_outline, color: Theme.of(context).colorScheme.secondary, size: 24),
                     const SizedBox(width: 12),
                     Expanded(
                       child: Text(
                         'Please check your inbox, OTP has been sent to your registered email',
                         style: GoogleFonts.inter(
                           color: Theme.of(context).colorScheme.onSurface,
                           fontSize: 13,
                           fontWeight: FontWeight.w500,
                         ),
                       ),
                     ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 40),
                      Text(
                        'Enter OTP To Continue',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                      RichText(
                        text: TextSpan(
                          text: 'Please Enter One Time Passcode (OTP) Sent To Your Email ',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: Theme.of(context).textTheme.bodyMedium?.color,
                            height: 1.5,
                          ),
                          children: [
                            TextSpan(
                              text: '(${widget.email})',
                              style: AppTextStyles.bodyMedium.copyWith(
                                fontWeight: FontWeight.w600,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            const TextSpan(
                              text: ' To Verify Your Account',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: Pinput(
                          controller: _otpController,
                          length: 6,
                          defaultPinTheme: defaultPinTheme,
                          focusedPinTheme: focusedPinTheme,
                          submittedPinTheme: submittedPinTheme,
                          onCompleted: (pin) => _verifyOtp(),
                          pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                          showCursor: true,
                        ),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: BlocBuilder<AuthBloc, AuthState>(
                          builder: (context, state) {
                            final isLoading = state is AuthLoading;
                            return ElevatedButton(
                              onPressed: isLoading ? null : _verifyOtp,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _otpController.text.length == 6 ? Theme.of(context).colorScheme.primary : Theme.of(context).disabledColor,
                                foregroundColor: _otpController.text.length == 6 ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).disabledColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 0,
                              ),
                              child: isLoading
                                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                : Text(
                                    'Verify & Sign In',
                                    style: AppTextStyles.button,
                                  ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Didn't receive code? ",
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: Theme.of(context).colorScheme.onSurface,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              GestureDetector(
                                onTap: _canResend ? () {
                                  context.read<AuthBloc>().add(RequestOtpEvent(widget.email));
                                } : null,
                                child: Text(
                                  "Resend Code",
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: _canResend ? Theme.of(context).colorScheme.onSurface : Theme.of(context).disabledColor,
                                    decoration: TextDecoration.underline,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (!_canResend) ...[
                            const SizedBox(height: 8),
                            Text(
                              "You can resend OTP in $_start seconds...",
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: Theme.of(context).colorScheme.secondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
