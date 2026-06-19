import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/loan_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/animated_card.dart';
import '../../models/loan_application.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final loanProvider = Provider.of<LoanProvider>(context);
    final user = authProvider.user;
    final loanApp = loanProvider.application;

    return Scaffold(
      backgroundColor: AppTheme.primary,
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
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row
                  _buildHeader(user.name),
                  const SizedBox(height: 32),

                  // Pre-Approved Offer Banner or Active Loan Card
                  if (loanApp.status == LoanStatus.disbursed)
                    _buildActiveLoanCard(context, loanApp)
                  else
                    _buildPreApprovedOfferCard(context, loanProvider),

                  const SizedBox(height: 28),

                  // Credit Score & Details Row
                  _buildStatsRow(user.creditScore),

                  const SizedBox(height: 28),

                  // Quick Action Grid
                  Text(
                    'Financial Services',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildServicesGrid(context, loanApp.status),

                  const SizedBox(height: 32),

                  // Support Banner
                  _buildSupportBanner(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(String userName) {
    final hour = DateTime.now().hour;
    String greeting = 'Good Morning';
    if (hour >= 12 && hour < 17) {
      greeting = 'Good Afternoon';
    } else if (hour >= 17 || hour < 4) {
      greeting = 'Good Evening';
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              greeting,
              style: GoogleFonts.poppins(
                color: AppTheme.textSecondary,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              userName,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppTheme.primaryGradient,
          ),
          child: const CircleAvatar(
            radius: 24,
            backgroundColor: AppTheme.cardBg,
            child: Text(
              'AN',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildPreApprovedOfferCard(BuildContext context, LoanProvider loanProvider) {
    return GlassCard(
      gradient: LinearGradient(
        colors: [
          AppTheme.accent.withOpacity(0.15),
          AppTheme.cardBg,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  gradient: AppTheme.goldGradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'PRE-APPROVED LIMIT',
                  style: GoogleFonts.poppins(
                    color: AppTheme.primary,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const Icon(
                Icons.workspace_premium_rounded,
                color: AppTheme.gold,
                size: 24,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            '₹5,00,000',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Interest rates starting from 11.99% p.a.',
            style: GoogleFonts.poppins(
              color: AppTheme.textSecondary,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    // Start Loan Application Flow
                    loanProvider.resetApplication();
                    Navigator.pushNamed(context, '/loan/amount');
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Apply Now',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded, size: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildActiveLoanCard(BuildContext context, LoanApplication loanApp) {
    return GlassCard(
      gradient: const LinearGradient(
        colors: [
          Color(0xFF1E293B),
          Color(0xFF0F172A),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'ACTIVE LOAN',
                style: GoogleFonts.poppins(
                  color: AppTheme.success,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/my-loans');
                },
                child: Row(
                  children: [
                    Text(
                      'Details',
                      style: GoogleFonts.poppins(
                        color: AppTheme.accentLight,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_right_rounded, color: AppTheme.accentLight, size: 16),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            '₹${loanApp.loanAmount.toStringAsFixed(0)}',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Next EMI: ₹${loanApp.calculatedEmi.toStringAsFixed(0)}',
                style: GoogleFonts.poppins(
                  color: AppTheme.textSecondary,
                  fontSize: 13,
                ),
              ),
              Text(
                'Due in 15 days',
                style: GoogleFonts.poppins(
                  color: AppTheme.gold,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: 0.08, // first payment due
            backgroundColor: AppTheme.divider,
            valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.success),
            minHeight: 6,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms);
  }

  Widget _buildStatsRow(int creditScore) {
    return Row(
      children: [
        // Credit Score Card
        Expanded(
          flex: 4,
          child: GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Row(
              children: [
                CircularPercentIndicator(
                  radius: 36.0,
                  lineWidth: 6.0,
                  percent: creditScore / 900,
                  center: Text(
                    creditScore.toString(),
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  progressColor: AppTheme.success,
                  backgroundColor: AppTheme.divider,
                  circularStrokeCap: CircularStrokeCap.round,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Credit Score',
                        style: GoogleFonts.poppins(
                          color: AppTheme.textSecondary,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'EXCELLENT',
                        style: GoogleFonts.poppins(
                          color: AppTheme.success,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        // Smart Tip Card
        Expanded(
          flex: 3,
          child: GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.lightbulb_rounded,
                  color: AppTheme.gold,
                  size: 20,
                ),
                const SizedBox(height: 8),
                Text(
                  'Score Tip',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Keep EMI payments timely to boost score.',
                  style: GoogleFonts.poppins(
                    color: AppTheme.textSecondary,
                    fontSize: 10,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ],
    ).animate(delay: 200.ms).fadeIn();
  }

  Widget _buildServicesGrid(BuildContext context, LoanStatus status) {
    final services = [
      _ServiceItem(
        icon: Icons.account_balance_wallet_rounded,
        label: 'My Loans',
        color: AppTheme.accent,
        onTap: () {
          if (status == LoanStatus.disbursed) {
            Navigator.pushNamed(context, '/my-loans');
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('No active loans found. Apply for a loan to get started.'),
                backgroundColor: AppTheme.accent,
              ),
            );
          }
        },
      ),
      _ServiceItem(
        icon: Icons.calculate_rounded,
        label: 'EMI Calculator',
        color: AppTheme.gold,
        onTap: () {
          // Just open the amount selection screen as it features sliders and calculators
          Navigator.pushNamed(context, '/loan/amount');
        },
      ),
      _ServiceItem(
        icon: Icons.history_rounded,
        label: 'Transactions',
        color: Colors.purpleAccent,
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Feature coming soon in updates!')),
          );
        },
      ),
      _ServiceItem(
        icon: Icons.shield_rounded,
        label: 'Credit Report',
        color: AppTheme.success,
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Report generated successfully!')),
          );
        },
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: services.length,
      itemBuilder: (_, i) {
        final item = services[i];
        return GestureDetector(
          onTap: item.onTap,
          child: Column(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.glassBorder.withOpacity(0.3)),
                ),
                child: Icon(item.icon, color: item.color, size: 24),
              ),
              const SizedBox(height: 8),
              Text(
                item.label,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: AppTheme.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      },
    ).animate(delay: 300.ms).fadeIn();
  }

  Widget _buildSupportBanner() {
    return GlassCard(
      gradient: LinearGradient(
        colors: [
          Colors.teal.withOpacity(0.1),
          AppTheme.cardBg,
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.support_agent_rounded,
              color: Colors.tealAccent,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Need Help?',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Talk to our credit advisor live.',
                  style: GoogleFonts.poppins(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.keyboard_arrow_right_rounded,
            color: AppTheme.textSecondary,
          ),
        ],
      ),
    ).animate(delay: 400.ms).fadeIn();
  }
}

class _ServiceItem {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  _ServiceItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}
