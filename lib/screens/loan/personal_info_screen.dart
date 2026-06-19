import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/loan_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/step_indicator.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _dobController = TextEditingController();
  final _panController = TextEditingController();
  final _aadhaarController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _pincodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final app = Provider.of<LoanProvider>(context, listen: false).application;
      setState(() {
        _nameController.text = app.fullName;
        _dobController.text = app.dob;
        _panController.text = app.pan;
        _aadhaarController.text = app.aadhaar;
        _addressController.text = app.address;
        _cityController.text = app.city;
        _pincodeController.text = app.pincode;
      });
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    _panController.dispose();
    _aadhaarController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Provider.of<LoanProvider>(context, listen: false).updatePersonalInfo(
        fullName: _nameController.text.trim(),
        dob: _dobController.text.trim(),
        pan: _panController.text.trim().toUpperCase(),
        aadhaar: _aadhaarController.text.trim(),
        address: _addressController.text.trim(),
        city: _cityController.text.trim(),
        pincode: _pincodeController.text.trim(),
      );
      Navigator.pushNamed(context, '/loan/employment');
    }
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1995, 1, 1),
      firstDate: DateTime(1960),
      lastDate: DateTime(2008), // Age >= 18
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppTheme.accent,
              onPrimary: Colors.white,
              surface: AppTheme.cardBg,
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.day} ${_getMonthName(picked.month)} ${picked.year}";
      });
    }
  }

  String _getMonthName(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primary,
      appBar: AppBar(
        title: const Text('Personal Details'),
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
                            currentStep: 1,
                            stepLabels: ['Details', 'Personal', 'Income', 'Upload', 'Verify'],
                          ),
                          const SizedBox(height: 32),
                          Text(
                            'Personal Information',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Please enter details as per your PAN card.',
                            style: GoogleFonts.poppins(
                              color: AppTheme.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 24),
                          CustomTextField(
                            label: 'Full Name',
                            hint: 'Abhishek Nair',
                            controller: _nameController,
                            textCapitalization: TextCapitalization.words,
                            prefixIcon: const Icon(Icons.person_rounded, color: AppTheme.accent),
                            validator: (v) => v == null || v.isEmpty ? 'Enter full name' : null,
                          ),
                          const SizedBox(height: 18),
                          CustomTextField(
                            label: 'Date of Birth',
                            hint: 'DD-MM-YYYY',
                            controller: _dobController,
                            readOnly: true,
                            onTap: _selectDate,
                            prefixIcon: const Icon(Icons.calendar_today_rounded, color: AppTheme.accent),
                            validator: (v) => v == null || v.isEmpty ? 'Select birth date' : null,
                          ),
                          const SizedBox(height: 18),
                          CustomTextField(
                            label: 'PAN Card Number',
                            hint: 'ABCDE1234F',
                            controller: _panController,
                            textCapitalization: TextCapitalization.characters,
                            prefixIcon: const Icon(Icons.credit_card_rounded, color: AppTheme.accent),
                            validator: (v) {
                              if (v == null || v.isEmpty) return 'Enter PAN number';
                              if (v.length != 10) return 'PAN must be exactly 10 characters';
                              return null;
                            },
                          ),
                          const SizedBox(height: 18),
                          CustomTextField(
                            label: 'Aadhaar Number',
                            hint: '1234 5678 9012',
                            controller: _aadhaarController,
                            keyboardType: TextInputType.number,
                            prefixIcon: const Icon(Icons.fingerprint_rounded, color: AppTheme.accent),
                            validator: (v) {
                              if (v == null || v.isEmpty) return 'Enter Aadhaar number';
                              if (v.replaceAll(' ', '').length != 12) return 'Aadhaar must be 12 digits';
                              return null;
                            },
                          ),
                          const SizedBox(height: 18),
                          CustomTextField(
                            label: 'Current Address',
                            hint: 'Flat, Building, Street name',
                            controller: _addressController,
                            maxLines: 2,
                            prefixIcon: const Icon(Icons.home_rounded, color: AppTheme.accent),
                            validator: (v) => v == null || v.isEmpty ? 'Enter current address' : null,
                          ),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: CustomTextField(
                                  label: 'City',
                                  hint: 'Bengaluru',
                                  controller: _cityController,
                                  validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                flex: 2,
                                child: CustomTextField(
                                  label: 'Pincode',
                                  hint: '560001',
                                  controller: _pincodeController,
                                  keyboardType: TextInputType.number,
                                  validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 32),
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
}
