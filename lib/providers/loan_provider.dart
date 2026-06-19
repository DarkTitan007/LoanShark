import 'package:flutter/foundation.dart';
import '../models/loan_application.dart';

class LoanProvider extends ChangeNotifier {
  LoanApplication _application = LoanApplication();
  int _currentStep = 0;

  LoanApplication get application => _application;
  int get currentStep => _currentStep;

  void setStep(int step) {
    _currentStep = step;
    notifyListeners();
  }

  void updateLoanDetails({
    double? amount,
    int? tenure,
    LoanPurpose? purpose,
  }) {
    if (amount != null) _application.loanAmount = amount;
    if (tenure != null) _application.tenureMonths = tenure;
    if (purpose != null) _application.purpose = purpose;
    notifyListeners();
  }

  void updatePersonalInfo({
    String? fullName,
    String? dob,
    String? pan,
    String? aadhaar,
    String? address,
    String? city,
    String? pincode,
  }) {
    if (fullName != null) _application.fullName = fullName;
    if (dob != null) _application.dob = dob;
    if (pan != null) _application.pan = pan;
    if (aadhaar != null) _application.aadhaar = aadhaar;
    if (address != null) _application.address = address;
    if (city != null) _application.city = city;
    if (pincode != null) _application.pincode = pincode;
    notifyListeners();
  }

  void updateEmployment({
    EmploymentType? type,
    String? employer,
    double? income,
  }) {
    if (type != null) _application.employmentType = type;
    if (employer != null) _application.employerName = employer;
    if (income != null) _application.monthlyIncome = income;
    notifyListeners();
  }

  void uploadDocument(String docType) {
    switch (docType) {
      case 'aadhaar': _application.aadhaarUploaded = true; break;
      case 'pan':     _application.panUploaded = true; break;
      case 'salary':  _application.salarySlipUploaded = true; break;
      case 'bank':    _application.bankStatementUploaded = true; break;
    }
    notifyListeners();
  }

  void submitApplication() {
    _application.status = LoanStatus.submitted;
    _application.applicationId = 'LS${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
    notifyListeners();
  }

  void approveApplication() {
    _application.status = LoanStatus.approved;
    _application.approvedAmount = _application.loanAmount;
    _application.interestRate = 14.0;
    _application.emi = _calculateEmi(
      _application.loanAmount,
      14.0,
      _application.tenureMonths,
    );
    notifyListeners();
  }

  void disburse() {
    _application.status = LoanStatus.disbursed;
    _application.disbursementDate = _formatDate(DateTime.now());
    _application.transactionId = 'TXN${DateTime.now().millisecondsSinceEpoch}';
    notifyListeners();
  }

  void resetApplication() {
    _application = LoanApplication();
    _currentStep = 0;
    notifyListeners();
  }

  double _calculateEmi(double principal, double annualRate, int months) {
    final r = annualRate / 100 / 12;
    final n = months;
    if (r == 0) return principal / n;
    return principal * r * (1 + r) / ((1 + r) - 1) * n / n;
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}
