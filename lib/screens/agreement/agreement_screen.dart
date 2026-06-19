import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import '../../providers/loan_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gradient_button.dart';

class AgreementScreen extends StatefulWidget {
  const AgreementScreen({super.key});

  @override
  State<AgreementScreen> createState() => _AgreementScreenState();
}

class _AgreementScreenState extends State<AgreementScreen> {
  bool _agreeToContract = false;
  bool _authorizeAutoDebit = false;
  bool _isLoading = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _showEsigndialog(LoanProvider provider) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext sheetContext) {
        return _EsignBottomSheet(
          onSuccess: () {
            Navigator.pop(sheetContext); // close bottom sheet
            setState(() {
              _isLoading = true;
            });
            provider.disburse();
            Future.delayed(const Duration(milliseconds: 2000), () {
              if (mounted) {
                setState(() {
                  _isLoading = false;
                });
                Navigator.pushReplacementNamed(context, '/disbursement');
              }
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final loanProvider = Provider.of<LoanProvider>(context);
    final app = loanProvider.application;

    return Scaffold(
      backgroundColor: AppTheme.primary,
      appBar: AppBar(
        title: const Text('Digital Agreement'),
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
                        Text(
                          'Review Agreement',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Read the loan agreement carefully before digitally signing.',
                          style: GoogleFonts.poppins(
                            color: AppTheme.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Scrollable Agreement Text box
                        Container(
                          height: 300,
                          decoration: BoxDecoration(
                            color: AppTheme.cardBg,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppTheme.glassBorder),
                          ),
                          child: RawScrollbar(
                            controller: _scrollController,
                            thumbColor: AppTheme.accent.withOpacity(0.5),
                            radius: const Radius.circular(8),
                            thickness: 4,
                            child: SingleChildScrollView(
                              controller: _scrollController,
                              padding: const EdgeInsets.all(16),
                              child: Text(
                                _getContractText(app.fullName, app.loanAmount, app.tenureMonths),
                                style: GoogleFonts.poppins(
                                  color: AppTheme.textSecondary,
                                  fontSize: 11,
                                  height: 1.6,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Checkboxes
                        _buildCheckboxRow(
                          value: _agreeToContract,
                          onChanged: (val) => setState(() => _agreeToContract = val ?? false),
                          label: 'I accept all the terms and conditions outlined in this digital Loan Agreement contract.',
                        ),
                        const SizedBox(height: 16),
                        _buildCheckboxRow(
                          value: _authorizeAutoDebit,
                          onChanged: (val) => setState(() => _authorizeAutoDebit = val ?? false),
                          label: 'I authorize LoanShark to setup e-NACH auto-debit for monthly EMI payments from my linked bank account.',
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),

                // Action Bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: GradientButton(
                    text: 'e-Sign Agreement',
                    isLoading: _isLoading,
                    onPressed: (_agreeToContract && _authorizeAutoDebit)
                        ? () => _showEsigndialog(loanProvider)
                        : () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please accept both checkboxes to continue.'),
                                backgroundColor: AppTheme.error,
                              ),
                            );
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

  Widget _buildCheckboxRow({
    required bool value,
    required ValueChanged<bool?> onChanged,
    required String label,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
          activeColor: AppTheme.accent,
          checkColor: Colors.white,
          side: const BorderSide(color: AppTheme.glassBorder, width: 1.5),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              label,
              style: GoogleFonts.poppins(
                color: Colors.white.withOpacity(0.85),
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _getContractText(String name, double amount, int tenure) {
    return '''LOAN AGREEMENT & DEED OF HYPOTHECATION

This Loan Agreement ("Agreement") is executed on this day by and between:
1. LoanShark Financial Services Private Limited, a company incorporated under the Companies Act, 2013 and registered as a Non-Banking Financial Company (NBFC) with the Reserve Bank of India, having its registered office at Bengaluru, Karnataka (hereinafter referred to as the "Lender").
AND
2. The individual applying for the loan, whose details are provided in the Application form (hereinafter referred to as the "Borrower", which expression shall include his/her heirs, executors, and administrators).

1. LOAN AMOUNT & INTEREST
1.1 The Lender agrees to disburse a personal loan of INR ${amount.toStringAsFixed(0)} (Indian Rupees Only) to the Borrower.
1.2 The Borrower agrees to repay the loan principal along with an interest of 14.0% per annum over a tenure of $tenure months.
1.3 The loan will be repaid in monthly Installments (EMI) of approximately INR ${(amount * 0.14 * (tenure / 12) + amount) ~/ tenure} per month.

2. REPAYMENT TERMS (e-NACH / Auto-Debit)
2.1 The Borrower agrees to set up an e-NACH auto-debit mandate on his/her primary bank account.
2.2 The EMI will be debited on the 5th day of every calendar month starting from next month.
2.3 Any bounce charges or late fees (estimated at INR 500 per bounce) will be borne by the Borrower.

3. DISBURSEMENT
3.1 The loan proceeds, net of applicable taxes and fees, will be directly transferred to the bank account registered by the Borrower in the application system.
3.2 Disbursement typically occurs within 4-24 hours post successful e-Signing of this Agreement.

4. DEFAULT & TERMINATION
4.1 The Lender reserve the right to declare the entire outstanding loan balance immediately due and payable if the Borrower fails to pay any EMI installment within 30 days of the due date, or if any information provided is found to be false.

Digital Signee:
Name: $name
Date: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}
IP Address: 192.168.1.1 (Simulated)
Secure ID Hash: SHA256/78B95A2C81DF983E
''';
  }
}

class _EsignBottomSheet extends StatefulWidget {
  final VoidCallback onSuccess;
  const _EsignBottomSheet({required this.onSuccess});

  @override
  State<_EsignBottomSheet> createState() => _EsignBottomSheetState();
}

class _EsignBottomSheetState extends State<_EsignBottomSheet> {
  final _pinController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _verifyOtp(String otp) {
    setState(() {
      _isLoading = true;
    });

    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        if (otp == '1234' || otp == '0000' || otp.length == 4) {
          widget.onSuccess();
        } else {
          _pinController.clear();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Invalid Aadhaar OTP. Try 1234.'),
              backgroundColor: AppTheme.error,
            ),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: GoogleFonts.poppins(
        fontSize: 20,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.glassBorder),
      ),
    );

    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 32,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 48,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.glassBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'e-Sign with Aadhaar OTP',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Enter the 4-digit OTP sent to your Aadhaar registered mobile number.',
            style: GoogleFonts.poppins(
              color: AppTheme.textSecondary,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 32),
          Center(
            child: Pinput(
              length: 4,
              controller: _pinController,
              defaultPinTheme: defaultPinTheme,
              focusedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  border: Border.all(color: AppTheme.accent, width: 2),
                ),
              ),
              onCompleted: _verifyOtp,
            ),
          ),
          const SizedBox(height: 32),
          if (_isLoading)
            const Center(child: CircularProgressIndicator(color: AppTheme.accent))
          else
            GradientButton(
              text: 'Confirm e-Sign',
              onPressed: () {
                if (_pinController.text.length == 4) {
                  _verifyOtp(_pinController.text);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter the 4-digit OTP.'),
                      backgroundColor: AppTheme.error,
                    ),
                  );
                }
              },
            ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'Use OTP: 1234 to proceed.',
              style: GoogleFonts.poppins(
                color: AppTheme.textSecondary.withOpacity(0.5),
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
