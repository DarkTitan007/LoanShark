import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/loan_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/animated_card.dart';
import '../../widgets/gradient_button.dart';

class ApprovalScreen extends StatefulWidget {
  const ApprovalScreen({super.key});

  @override
  State<ApprovalScreen> createState() => _ApprovalScreenState();
}

class _ApprovalScreenState extends State<ApprovalScreen> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 4));
    _confettiController.play();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loanProvider = Provider.of<LoanProvider>(context);
    final app = loanProvider.application;

    return Scaffold(
      backgroundColor: AppTheme.primary,
      body: Stack(
        alignment: Alignment.center,
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: AppTheme.backgroundGradient,
            ),
          ),

          // Confetti overlay
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            colors: const [
              Colors.green,
              Colors.blue,
              Colors.pink,
              Colors.orange,
              Colors.purple,
              AppTheme.gold
            ],
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Celebration Icon
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: AppTheme.success.withOpacity(0.15),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.success, width: 2),
                    ),
                    child: const Icon(
                      Icons.emoji_events_rounded,
                      color: AppTheme.success,
                      size: 48,
                    ),
                  )
                      .animate()
                      .scale(
                        begin: const Offset(0.3, 0.3),
                        end: const Offset(1, 1),
                        duration: 600.ms,
                        curve: Curves.elasticOut,
                      ),
                  const SizedBox(height: 24),

                  Text(
                    'Congratulations!',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.2, end: 0),
                  const SizedBox(height: 8),

                  Text(
                    'Your loan application is approved.',
                    style: GoogleFonts.poppins(
                      color: AppTheme.textSecondary,
                      fontSize: 14,
                    ),
                  ).animate(delay: 100.ms).fadeIn().slideY(begin: 0.2, end: 0),
                  const SizedBox(height: 32),

                  // Offer Card
                  LoanSummaryCard(
                    amount: app.approvedAmount ?? app.loanAmount,
                    tenure: app.tenureMonths,
                    emi: app.emi ?? app.calculatedEmi,
                    interestRate: app.interestRate ?? 14.0,
                  ).animate(delay: 200.ms).fadeIn().slideY(begin: 0.1, end: 0),
                  const SizedBox(height: 28),

                  // Detail list breakdown
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Payment Details & Fees',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildBreakdownItem('Processing Fee', '₹1,500 (Waived)', isWaived: true),
                        _buildBreakdownItem('Documentation Charges', '₹350 (Waived)', isWaived: true),
                        _buildBreakdownItem('Total Disbursed Amount', '₹${(app.approvedAmount ?? app.loanAmount).toStringAsFixed(0)}'),
                        _buildBreakdownItem('First EMI Date', '5th of next month'),
                      ],
                    ),
                  ).animate(delay: 300.ms).fadeIn().slideY(begin: 0.1, end: 0),

                  const SizedBox(height: 48),

                  GradientButton(
                    text: 'Accept & Sign Agreement',
                    onPressed: () {
                      Navigator.pushNamed(context, '/agreement');
                    },
                  ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.1, end: 0),
                  const SizedBox(height: 16),

                  TextButton(
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
                    },
                    child: Text(
                      'Decline Offer',
                      style: GoogleFonts.poppins(
                        color: AppTheme.error,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ).animate(delay: 500.ms).fadeIn(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownItem(String label, String value, {bool isWaived = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              color: AppTheme.textSecondary,
              fontSize: 12,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: isWaived ? AppTheme.success : Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              decoration: isWaived ? TextDecoration.lineThrough : null,
            ),
          ),
        ],
      ),
    );
  }
}
