import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../models/loan_application.dart';
import '../../providers/loan_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/animated_card.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/step_indicator.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loanProvider = Provider.of<LoanProvider>(context);
    final app = loanProvider.application;

    return Scaffold(
      backgroundColor: AppTheme.primary,
      appBar: AppBar(
        title: const Text('Review Application'),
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
                          currentStep: 4,
                          stepLabels: ['Details', 'Personal', 'Income', 'Upload', 'Verify'],
                        ),
                        const SizedBox(height: 32),

                        // Summary Card
                        LoanSummaryCard(
                          amount: app.loanAmount,
                          tenure: app.tenureMonths,
                          emi: app.calculatedEmi,
                          interestRate: 14.0,
                        ),
                        const SizedBox(height: 28),

                        // Section 1: Loan details
                        _buildSectionHeader('Loan Details', () => Navigator.popUntil(context, ModalRoute.withName('/loan/amount'))),
                        _buildReviewItem('Loan Purpose', app.purpose?.label ?? '-'),
                        _buildReviewItem('Tenure Option', '${app.tenureMonths} Months'),
                        const SizedBox(height: 20),

                        // Section 2: Personal details
                        _buildSectionHeader('Personal Information', () => Navigator.popUntil(context, ModalRoute.withName('/loan/personal'))),
                        _buildReviewItem('Full Name', app.fullName),
                        _buildReviewItem('Date of Birth', app.dob),
                        _buildReviewItem('PAN Card Number', app.pan),
                        _buildReviewItem('Aadhaar Number', app.aadhaar),
                        _buildReviewItem('Address', '${app.address}, ${app.city} - ${app.pincode}'),
                        const SizedBox(height: 20),

                        // Section 3: Professional details
                        _buildSectionHeader('Employment details', () => Navigator.popUntil(context, ModalRoute.withName('/loan/employment'))),
                        _buildReviewItem('Employment Type', app.employmentType?.label ?? '-'),
                        _buildReviewItem('Employer Name', app.employerName),
                        _buildReviewItem('Net Monthly Income', '₹${app.monthlyIncome.toStringAsFixed(0)}'),
                        const SizedBox(height: 20),

                        // Section 4: Document Upload statuses
                        _buildSectionHeader('Uploaded Documents', () => Navigator.popUntil(context, ModalRoute.withName('/loan/documents'))),
                        _buildDocStatusItem('Aadhaar Card Copy', app.aadhaarUploaded),
                        _buildDocStatusItem('PAN Card Copy', app.panUploaded),
                        _buildDocStatusItem('Last Salary Slip', app.salarySlipUploaded),
                        _buildDocStatusItem('3-Month Bank Statement', app.bankStatementUploaded),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.verified_user_outlined,
                            color: AppTheme.accentLight,
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'I verify that the above information is accurate.',
                              style: GoogleFonts.poppins(
                                color: AppTheme.textSecondary,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      GradientButton(
                        text: 'Submit Application',
                        onPressed: () {
                          loanProvider.submitApplication();
                          Navigator.pushNamed(context, '/processing');
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onEdit) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            GestureDetector(
              onTap: onEdit,
              child: Text(
                'Edit',
                style: GoogleFonts.poppins(
                  color: AppTheme.accentLight,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Divider(color: AppTheme.divider, height: 1),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildReviewItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: GoogleFonts.poppins(
                color: AppTheme.textSecondary,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocStatusItem(String label, bool isUploaded) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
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
          Row(
            children: [
              Text(
                isUploaded ? 'Verified' : 'Missing',
                style: GoogleFonts.poppins(
                  color: isUploaded ? AppTheme.success : AppTheme.error,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                isUploaded ? Icons.check_circle_rounded : Icons.cancel_rounded,
                color: isUploaded ? AppTheme.success : AppTheme.error,
                size: 16,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
