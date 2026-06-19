import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../models/loan_application.dart';
import '../../providers/loan_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/step_indicator.dart';

class LoanAmountScreen extends StatefulWidget {
  const LoanAmountScreen({super.key});

  @override
  State<LoanAmountScreen> createState() => _LoanAmountScreenState();
}

class _LoanAmountScreenState extends State<LoanAmountScreen> {
  double _amount = 300000;
  int _tenure = 24;
  LoanPurpose? _purpose;

  final List<int> _tenureOptions = [12, 18, 24, 36, 48, 60];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final app = Provider.of<LoanProvider>(context, listen: false).application;
      setState(() {
        _amount = app.loanAmount;
        _tenure = app.tenureMonths;
        _purpose = app.purpose;
      });
    });
  }

  double _calculateEmi(double principal, int months) {
    if (principal <= 0 || months <= 0) return 0;
    final totalPayable = principal + (principal * 0.14 * (months / 12));
    return totalPayable / months;
  }

  @override
  Widget build(BuildContext context) {
    final loanProvider = Provider.of<LoanProvider>(context);
    final emi = _calculateEmi(_amount, _tenure);

    return Scaffold(
      backgroundColor: AppTheme.primary,
      appBar: AppBar(
        title: const Text('Apply for Loan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: AppTheme.backgroundGradient,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const StepIndicator(
                          totalSteps: 5,
                          currentStep: 0,
                          stepLabels: ['Details', 'Personal', 'Income', 'Upload', 'Verify'],
                        ),
                        const SizedBox(height: 36),

                        // Card for EMI Preview
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: AppTheme.primaryGradient,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.accent.withOpacity(0.3),
                                blurRadius: 25,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Estimated Monthly EMI',
                                style: GoogleFonts.poppins(
                                  color: Colors.white70,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '₹${emi.toStringAsFixed(0)}',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 36,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Divider(color: Colors.white24, height: 1),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildSummaryItem('Total Amount', '₹${_amount.toStringAsFixed(0)}'),
                                  _buildSummaryItem('Tenure', '$_tenure Months'),
                                  _buildSummaryItem('Interest', '14.0% p.a.'),
                                ],
                              ),
                            ],
                          ),
                        ).animate().scale(duration: 400.ms),

                        const SizedBox(height: 32),

                        // Amount Slider
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Loan Amount',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '₹${_amount.toStringAsFixed(0)}',
                              style: GoogleFonts.poppins(
                                color: AppTheme.accentLight,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SliderTheme(
                          data: SliderThemeData(
                            activeTrackColor: AppTheme.accent,
                            inactiveTrackColor: AppTheme.divider,
                            thumbColor: Colors.white,
                            overlayColor: AppTheme.accent.withOpacity(0.2),
                            trackHeight: 6,
                          ),
                          child: Slider(
                            min: 50000,
                            max: 1000000,
                            divisions: 19,
                            value: _amount,
                            onChanged: (val) {
                              setState(() {
                                _amount = val;
                              });
                            },
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('₹50K', style: GoogleFonts.poppins(color: AppTheme.textSecondary, fontSize: 12)),
                            Text('₹10L', style: GoogleFonts.poppins(color: AppTheme.textSecondary, fontSize: 12)),
                          ],
                        ),

                        const SizedBox(height: 32),

                        // Tenure options
                        Text(
                          'Tenure (Months)',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 48,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _tenureOptions.length,
                            itemBuilder: (context, index) {
                              final option = _tenureOptions[index];
                              final isSelected = _tenure == option;
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _tenure = option;
                                  });
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  margin: const EdgeInsets.only(right: 12),
                                  padding: const EdgeInsets.symmetric(horizontal: 20),
                                  decoration: BoxDecoration(
                                    color: isSelected ? AppTheme.accent : AppTheme.cardBg,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: isSelected ? Colors.transparent : AppTheme.glassBorder,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '$option mo',
                                      style: GoogleFonts.poppins(
                                        color: isSelected ? Colors.white : AppTheme.textSecondary,
                                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Purpose
                        Text(
                          'Purpose of Loan',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: LoanPurpose.values.map((purpose) {
                            final isSelected = _purpose == purpose;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _purpose = purpose;
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: isSelected ? AppTheme.accent.withOpacity(0.2) : AppTheme.cardBg,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: isSelected ? AppTheme.accent : AppTheme.glassBorder,
                                    width: isSelected ? 1.5 : 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(purpose.emoji, style: const TextStyle(fontSize: 16)),
                                    const SizedBox(width: 8),
                                    Text(
                                      purpose.label,
                                      style: GoogleFonts.poppins(
                                        color: isSelected ? Colors.white : AppTheme.textSecondary,
                                        fontSize: 13,
                                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),

                // Sticky Bottom Action Button
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: GradientButton(
                    text: 'Continue',
                    onPressed: () {
                      if (_purpose == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please select a loan purpose.'),
                            backgroundColor: AppTheme.error,
                          ),
                        );
                        return;
                      }
                      loanProvider.updateLoanDetails(
                        amount: _amount,
                        tenure: _tenure,
                        purpose: _purpose,
                      );
                      Navigator.pushNamed(context, '/loan/personal');
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.white60,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
