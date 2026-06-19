import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../models/loan_application.dart';
import '../../providers/loan_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/step_indicator.dart';

class EmploymentScreen extends StatefulWidget {
  const EmploymentScreen({super.key});

  @override
  State<EmploymentScreen> createState() => _EmploymentScreenState();
}

class _EmploymentScreenState extends State<EmploymentScreen> {
  final _formKey = GlobalKey<FormState>();
  EmploymentType? _employmentType;
  final _employerController = TextEditingController();
  final _incomeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final app = Provider.of<LoanProvider>(context, listen: false).application;
      setState(() {
        _employmentType = app.employmentType;
        _employerController.text = app.employerName;
        _incomeController.text = app.monthlyIncome > 0 ? app.monthlyIncome.toStringAsFixed(0) : '';
      });
    });
  }

  @override
  void dispose() {
    _employerController.dispose();
    _incomeController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_employmentType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select your employment type.'),
          backgroundColor: AppTheme.error,
        ),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      Provider.of<LoanProvider>(context, listen: false).updateEmployment(
        type: _employmentType,
        employer: _employerController.text.trim(),
        income: double.tryParse(_incomeController.text.trim()) ?? 0.0,
      );
      Navigator.pushNamed(context, '/loan/documents');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primary,
      appBar: AppBar(
        title: const Text('Income & Career'),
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
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const StepIndicator(
                            totalSteps: 5,
                            currentStep: 2,
                            stepLabels: ['Details', 'Personal', 'Income', 'Upload', 'Verify'],
                          ),
                          const SizedBox(height: 32),
                          Text(
                            'Employment Status',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Grid/list of employment types
                          Row(
                            children: EmploymentType.values.map((type) {
                              final isSelected = _employmentType == type;
                              return Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _employmentType = type;
                                    });
                                  },
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    margin: const EdgeInsets.symmetric(horizontal: 4),
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    decoration: BoxDecoration(
                                      color: isSelected ? AppTheme.accent.withOpacity(0.2) : AppTheme.cardBg,
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                        color: isSelected ? AppTheme.accent : AppTheme.glassBorder,
                                        width: isSelected ? 1.5 : 1,
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        Icon(
                                          _getIconForType(type),
                                          color: isSelected ? Colors.white : AppTheme.textSecondary,
                                          size: 24,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          type.label,
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.poppins(
                                            color: isSelected ? Colors.white : AppTheme.textSecondary,
                                            fontSize: 10,
                                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),

                          const SizedBox(height: 32),

                          Text(
                            'Income Details',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 18),
                          CustomTextField(
                            label: _employmentType == EmploymentType.salaried ? 'Company Name' : 'Business Name',
                            hint: _employmentType == EmploymentType.salaried ? 'Google Inc.' : 'Acme Enterprises',
                            controller: _employerController,
                            textCapitalization: TextCapitalization.words,
                            prefixIcon: const Icon(Icons.business_center_rounded, color: AppTheme.accent),
                            validator: (v) => v == null || v.isEmpty ? 'Please enter employer/business name' : null,
                          ),
                          const SizedBox(height: 18),
                          CustomTextField(
                            label: 'Net Monthly Income',
                            hint: '₹75,000',
                            controller: _incomeController,
                            keyboardType: TextInputType.number,
                            prefixIcon: const Icon(Icons.account_balance_wallet_rounded, color: AppTheme.accent),
                            validator: (v) {
                              if (v == null || v.isEmpty) return 'Enter monthly income';
                              final double? val = double.tryParse(v);
                              if (val == null || val <= 0) return 'Enter a valid positive number';
                              if (val < 15000) return 'Minimum income criteria is ₹15,000';
                              return null;
                            },
                          ),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: GradientButton(
                    text: 'Continue',
                    onPressed: _submit,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForType(EmploymentType type) {
    switch (type) {
      case EmploymentType.salaried:     return Icons.badge_rounded;
      case EmploymentType.selfEmployed: return Icons.person_pin_rounded;
      case EmploymentType.business:     return Icons.store_rounded;
      case EmploymentType.freelance:    return Icons.laptop_mac_rounded;
    }
  }
}
