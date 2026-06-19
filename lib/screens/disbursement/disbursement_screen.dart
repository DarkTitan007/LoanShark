import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/loan_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/animated_card.dart';
import '../../widgets/gradient_button.dart';

class DisbursementScreen extends StatefulWidget {
  const DisbursementScreen({super.key});

  @override
  State<DisbursementScreen> createState() => _DisbursementScreenState();
}

class _DisbursementScreenState extends State<DisbursementScreen> {
  int _state = 0; // 0: Transferring, 1: Disbursed / Success

  @override
  void initState() {
    super.initState();
    _startDisbursementSimulation();
  }

  void _startDisbursementSimulation() {
    Future.delayed(const Duration(milliseconds: 3200), () {
      if (mounted) {
        setState(() {
          _state = 1;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final loanProvider = Provider.of<LoanProvider>(context);
    final app = loanProvider.application;

    return Scaffold(
      backgroundColor: AppTheme.primary,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: AppTheme.backgroundGradient,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: _state == 0
                  ? _buildTransferringState(app.loanAmount)
                  : _buildSuccessState(context, app.loanAmount, app.transactionId ?? 'TXN982348234'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransferringState(double amount) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        // Animated connection: Phone -> Bank
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppTheme.cardBg,
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.glassBorder),
              ),
              child: const Icon(Icons.bolt_rounded, color: AppTheme.accent, size: 32),
            ).animate().scale(duration: 500.ms, curve: Curves.bounceOut),
            const SizedBox(width: 16),
            // Floating dot animation
            Row(
              children: List.generate(4, (index) {
                return Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: const BoxDecoration(
                    color: AppTheme.accentLight,
                    shape: BoxShape.circle,
                  ),
                )
                    .animate(onPlay: (controller) => controller.repeat())
                    .fadeIn(delay: (index * 200).ms, duration: 400.ms)
                    .fadeOut(delay: (index * 200 + 400).ms, duration: 400.ms);
              }),
            ),
            const SizedBox(width: 16),
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppTheme.cardBg,
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.glassBorder),
              ),
              child: const Icon(Icons.account_balance_rounded, color: AppTheme.gold, size: 32),
            ).animate().scale(duration: 500.ms, curve: Curves.bounceOut),
          ],
        ),
        const SizedBox(height: 48),

        Text(
          'Transferring Funds',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '₹${amount.toStringAsFixed(0)} is being securely sent to your linked bank account.',
          style: GoogleFonts.poppins(
            color: AppTheme.textSecondary,
            fontSize: 13,
          ),
          textAlign: TextAlign.center,
        ),
        const Spacer(),
        Text(
          'Please do not close or minimize the application.',
          style: GoogleFonts.poppins(
            color: AppTheme.textSecondary.withOpacity(0.5),
            fontSize: 12,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildSuccessState(BuildContext context, double amount, String txnId) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        // Check circle anim
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            color: AppTheme.success.withOpacity(0.15),
            shape: BoxShape.circle,
            border: Border.all(color: AppTheme.success, width: 2),
          ),
          child: const Icon(
            Icons.check_circle_rounded,
            color: AppTheme.success,
            size: 54,
          ),
        ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
        const SizedBox(height: 32),

        Text(
          'Funds Disbursed!',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.w700,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.2, end: 0),
        const SizedBox(height: 8),
        Text(
          'The loan amount has been credited to your bank account.',
          style: GoogleFonts.poppins(
            color: AppTheme.textSecondary,
            fontSize: 14,
          ),
          textAlign: TextAlign.center,
        ).animate(delay: 100.ms).fadeIn().slideY(begin: 0.2, end: 0),
        const SizedBox(height: 36),

        // Transaction Summary Card
        GlassCard(
          child: Column(
            children: [
              _buildTxnDetailRow('Disbursed Amount', '₹${amount.toStringAsFixed(0)}', isHighlight: true),
              const Divider(color: AppTheme.divider, height: 24),
              _buildTxnDetailRow('Bank Name', 'HDFC Bank Ltd.'),
              _buildTxnDetailRow('Account Ending', '•••• 4820'),
              _buildTxnDetailRow('Transaction ID', txnId),
              _buildTxnDetailRow('Status', 'SUCCESS', isSuccess: true),
            ],
          ),
        ).animate(delay: 200.ms).fadeIn().slideY(begin: 0.1, end: 0),

        const Spacer(),

        GradientButton(
          text: 'Go to Dashboard',
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
          },
        ).animate(delay: 350.ms).fadeIn().slideY(begin: 0.1, end: 0),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildTxnDetailRow(String label, String value, {bool isHighlight = false, bool isSuccess = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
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
              color: isHighlight
                  ? Colors.white
                  : isSuccess
                      ? AppTheme.success
                      : Colors.white70,
              fontSize: isHighlight ? 16 : 13,
              fontWeight: isHighlight || isSuccess ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
