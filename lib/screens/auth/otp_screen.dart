import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gradient_button.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _pinController = TextEditingController();
  final _focusNode = FocusNode();
  bool _isLoading = false;
  bool _hasError = false;

  @override
  void dispose() {
    _pinController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _verifyOtp(String otp) {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    // Simulate OTP verification: hardcoded valid otp: '1234' or any 4 digit for dummy
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        if (otp == '1234' || otp == '0000' || otp.length == 4) {
          final authProvider = Provider.of<AuthProvider>(context, listen: false);
          authProvider.login();
          Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
        } else {
          setState(() {
            _hasError = true;
          });
          _pinController.clear();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Invalid OTP. Use 1234 or any 4-digit code.'),
              backgroundColor: AppTheme.error,
            ),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final phoneNumber = authProvider.phone.isEmpty ? '+91 98765 43210' : authProvider.phone;

    final defaultPinTheme = PinTheme(
      width: 60,
      height: 60,
      textStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.glassBorder),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: AppTheme.accent, width: 2),
      ),
    );

    final errorPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: AppTheme.error),
      ),
    );

    return Scaffold(
      backgroundColor: AppTheme.primary,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: AppTheme.backgroundGradient,
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    'Verify Phone',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                    ),
                  ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.2, end: 0),
                  const SizedBox(height: 8),
                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.poppins(
                        color: AppTheme.textSecondary,
                        fontSize: 14,
                        height: 1.5,
                      ),
                      children: [
                        const TextSpan(text: 'We sent a 4-digit verification code to\n'),
                        TextSpan(
                          text: phoneNumber,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ).animate(delay: 100.ms).fadeIn().slideY(begin: 0.2, end: 0),
                  const SizedBox(height: 48),
                  Center(
                    child: Pinput(
                      length: 4,
                      controller: _pinController,
                      focusNode: _focusNode,
                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: focusedPinTheme,
                      errorPinTheme: errorPinTheme,
                      forceErrorState: _hasError,
                      onCompleted: _verifyOtp,
                      hapticFeedbackType: HapticFeedbackType.lightImpact,
                    ).animate(delay: 200.ms).fadeIn().scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1)),
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: _isLoading
                        ? const CircularProgressIndicator(
                            color: AppTheme.accent,
                          )
                        : TextButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('OTP Resent! Use 1234 to log in.'),
                                  backgroundColor: AppTheme.success,
                                ),
                              );
                            },
                            child: Text(
                              'Resend Code',
                              style: GoogleFonts.poppins(
                                color: AppTheme.accentLight,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
                  ).animate(delay: 300.ms).fadeIn(),
                  const SizedBox(height: 48),
                  GradientButton(
                    text: 'Verify & Proceed',
                    isLoading: _isLoading,
                    onPressed: () {
                      if (_pinController.text.length == 4) {
                        _verifyOtp(_pinController.text);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please enter a 4-digit code.'),
                            backgroundColor: AppTheme.error,
                          ),
                        );
                      }
                    },
                  ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.1, end: 0),
                  const SizedBox(height: 20),
                  Center(
                    child: Text(
                      'Hint: Enter 1234 or any 4 digits to proceed.',
                      style: GoogleFonts.poppins(
                        color: AppTheme.textSecondary.withOpacity(0.6),
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
