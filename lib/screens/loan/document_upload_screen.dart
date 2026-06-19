import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/loan_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/step_indicator.dart';

class DocumentUploadScreen extends StatefulWidget {
  const DocumentUploadScreen({super.key});

  @override
  State<DocumentUploadScreen> createState() => _DocumentUploadScreenState();
}

class _DocumentUploadScreenState extends State<DocumentUploadScreen> {
  final Map<String, bool> _uploading = {};

  void _simulateUpload(String type, LoanProvider provider) {
    if (_uploading[type] == true) return;

    setState(() {
      _uploading[type] = true;
    });

    // Simulate upload delay
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) {
        setState(() {
          _uploading[type] = false;
        });
        provider.uploadDocument(type);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${_getDocName(type)} uploaded successfully!'),
            backgroundColor: AppTheme.success,
            duration: const Duration(seconds: 1),
          ),
        );
      }
    });
  }

  String _getDocName(String type) {
    switch (type) {
      case 'aadhaar': return 'Aadhaar Card';
      case 'pan':     return 'PAN Card';
      case 'salary':  return 'Salary Slip';
      case 'bank':    return 'Bank Statement';
      default:        return 'Document';
    }
  }

  @override
  Widget build(BuildContext context) {
    final loanProvider = Provider.of<LoanProvider>(context);
    final app = loanProvider.application;

    final allDocsUploaded = app.aadhaarUploaded &&
        app.panUploaded &&
        app.salarySlipUploaded &&
        app.bankStatementUploaded;

    return Scaffold(
      backgroundColor: AppTheme.primary,
      appBar: AppBar(
        title: const Text('Document Upload'),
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
                          currentStep: 3,
                          stepLabels: ['Details', 'Personal', 'Income', 'Upload', 'Verify'],
                        ),
                        const SizedBox(height: 32),
                        Text(
                          'Upload Documents',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Please upload clear photos or PDF files.',
                          style: GoogleFonts.poppins(
                            color: AppTheme.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 28),

                        _buildUploadSlot(
                          type: 'aadhaar',
                          isUploaded: app.aadhaarUploaded,
                          provider: loanProvider,
                        ),
                        const SizedBox(height: 18),
                        _buildUploadSlot(
                          type: 'pan',
                          isUploaded: app.panUploaded,
                          provider: loanProvider,
                        ),
                        const SizedBox(height: 18),
                        _buildUploadSlot(
                          type: 'salary',
                          isUploaded: app.salarySlipUploaded,
                          provider: loanProvider,
                        ),
                        const SizedBox(height: 18),
                        _buildUploadSlot(
                          type: 'bank',
                          isUploaded: app.bankStatementUploaded,
                          provider: loanProvider,
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: GradientButton(
                    text: 'Continue',
                    onPressed: () {
                      if (!allDocsUploaded) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please upload all required documents.'),
                            backgroundColor: AppTheme.error,
                          ),
                        );
                        return;
                      }
                      Navigator.pushNamed(context, '/loan/review');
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

  Widget _buildUploadSlot({
    required String type,
    required bool isUploaded,
    required LoanProvider provider,
  }) {
    final isUploading = _uploading[type] == true;
    final name = _getDocName(type);

    return DottedBorder(
      color: isUploaded
          ? AppTheme.success
          : isUploading
              ? AppTheme.accent
              : AppTheme.glassBorder,
      strokeWidth: 1.5,
      dashPattern: const [6, 4],
      borderType: BorderType.RRect,
      radius: const Radius.circular(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          height: 80,
          color: AppTheme.cardBg.withOpacity(0.4),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              // Icon Status block
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isUploaded
                      ? AppTheme.success.withOpacity(0.15)
                      : AppTheme.divider,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isUploaded
                      ? Icons.check_circle_outline_rounded
                      : Icons.cloud_upload_outlined,
                  color: isUploaded ? AppTheme.success : AppTheme.textSecondary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),

              // Title and state
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isUploaded
                          ? 'Tap to re-upload'
                          : isUploading
                              ? 'Uploading...'
                              : 'Format: PDF, JPG, PNG (Max 5MB)',
                      style: GoogleFonts.poppins(
                        color: isUploaded
                            ? AppTheme.success
                            : isUploading
                                ? AppTheme.accentLight
                                : AppTheme.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              // Upload Action Button
              if (isUploading)
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(AppTheme.accent),
                  ),
                )
              else
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isUploaded ? AppTheme.cardBg : AppTheme.accent,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(
                        color: isUploaded ? AppTheme.glassBorder : Colors.transparent,
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  ),
                  onPressed: () => _simulateUpload(type, provider),
                  child: Text(
                    isUploaded ? 'Replace' : 'Upload',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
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
