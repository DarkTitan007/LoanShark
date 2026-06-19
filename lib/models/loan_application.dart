enum LoanPurpose { personal, medical, education, travel, wedding, business, other }

extension LoanPurposeExt on LoanPurpose {
  String get label {
    switch (this) {
      case LoanPurpose.personal: return 'Personal Use';
      case LoanPurpose.medical:  return 'Medical Emergency';
      case LoanPurpose.education: return 'Education';
      case LoanPurpose.travel:   return 'Travel';
      case LoanPurpose.wedding:  return 'Wedding';
      case LoanPurpose.business: return 'Business';
      case LoanPurpose.other:    return 'Other';
    }
  }

  String get emoji {
    switch (this) {
      case LoanPurpose.personal: return '👤';
      case LoanPurpose.medical:  return '🏥';
      case LoanPurpose.education: return '🎓';
      case LoanPurpose.travel:   return '✈️';
      case LoanPurpose.wedding:  return '💍';
      case LoanPurpose.business: return '💼';
      case LoanPurpose.other:    return '📦';
    }
  }
}

enum EmploymentType { salaried, selfEmployed, business, freelance }

extension EmploymentTypeExt on EmploymentType {
  String get label {
    switch (this) {
      case EmploymentType.salaried:     return 'Salaried';
      case EmploymentType.selfEmployed: return 'Self Employed';
      case EmploymentType.business:     return 'Business Owner';
      case EmploymentType.freelance:    return 'Freelancer';
    }
  }
}

enum LoanStatus { draft, submitted, processing, approved, disbursed, active, closed }

class LoanApplication {
  // Step 1 – Loan Details
  double loanAmount;
  int tenureMonths;
  LoanPurpose? purpose;

  // Step 2 – Personal Info
  String fullName;
  String dob;
  String pan;
  String aadhaar;
  String address;
  String city;
  String pincode;

  // Step 3 – Employment
  EmploymentType? employmentType;
  String employerName;
  double monthlyIncome;

  // Step 4 – Docs
  bool aadhaarUploaded;
  bool panUploaded;
  bool salarySlipUploaded;
  bool bankStatementUploaded;

  // Outcome
  LoanStatus status;
  String? applicationId;
  double? approvedAmount;
  double? interestRate;
  double? emi;
  String? disbursementDate;
  String? transactionId;

  LoanApplication({
    this.loanAmount = 300000,
    this.tenureMonths = 24,
    this.purpose,
    this.fullName = '',
    this.dob = '',
    this.pan = '',
    this.aadhaar = '',
    this.address = '',
    this.city = '',
    this.pincode = '',
    this.employmentType,
    this.employerName = '',
    this.monthlyIncome = 0,
    this.aadhaarUploaded = false,
    this.panUploaded = false,
    this.salarySlipUploaded = false,
    this.bankStatementUploaded = false,
    this.status = LoanStatus.draft,
    this.applicationId,
    this.approvedAmount,
    this.interestRate,
    this.emi,
    this.disbursementDate,
    this.transactionId,
  });

  double get calculatedEmi {
    if (loanAmount <= 0 || tenureMonths <= 0) return 0;
    final totalPayable = loanAmount + (loanAmount * 0.14 * (tenureMonths / 12));
    return totalPayable / tenureMonths;
  }

  double get totalPayable => calculatedEmi * tenureMonths;
  double get totalInterest => totalPayable - loanAmount;
}
