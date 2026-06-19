import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'providers/loan_provider.dart';
import 'providers/auth_provider.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/otp_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/loan/loan_amount_screen.dart';
import 'screens/loan/personal_info_screen.dart';
import 'screens/loan/employment_screen.dart';
import 'screens/loan/document_upload_screen.dart';
import 'screens/loan/review_screen.dart';
import 'screens/processing/processing_screen.dart';
import 'screens/approval/approval_screen.dart';
import 'screens/agreement/agreement_screen.dart';
import 'screens/disbursement/disbursement_screen.dart';
import 'screens/my_loans/my_loans_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const LoanSharkApp());
}

class LoanSharkApp extends StatelessWidget {
  const LoanSharkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => LoanProvider()),
      ],
      child: MaterialApp(
        title: 'LoanShark',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        initialRoute: '/',
        routes: {
          '/': (ctx) => const SplashScreen(),
          '/onboarding': (ctx) => const OnboardingScreen(),
          '/login': (ctx) => const LoginScreen(),
          '/otp': (ctx) => const OtpScreen(),
          '/home': (ctx) => const HomeScreen(),
          '/loan/amount': (ctx) => const LoanAmountScreen(),
          '/loan/personal': (ctx) => const PersonalInfoScreen(),
          '/loan/employment': (ctx) => const EmploymentScreen(),
          '/loan/documents': (ctx) => const DocumentUploadScreen(),
          '/loan/review': (ctx) => const ReviewScreen(),
          '/processing': (ctx) => const ProcessingScreen(),
          '/approval': (ctx) => const ApprovalScreen(),
          '/agreement': (ctx) => const AgreementScreen(),
          '/disbursement': (ctx) => const DisbursementScreen(),
          '/my-loans': (ctx) => const MyLoansScreen(),
        },
      ),
    );
  }
}
