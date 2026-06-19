# LoanShark – Premium Personal Loan Flow Demo

A stunning, interview-ready Flutter application demonstrating an end-to-end personal loan customer journey. The app features a premium dark glassmorphism visual layout, smooth micro-animations, and structured business logic.

---

## 📱 App Highlights

- **Visual Excellence**: Built with HSL-tailored colors, deep navy background gradients, gold accents, and subtle glass borders.
- **Micro-Animations**: Clean fade-ins, scaling cards, custom particle canvas effects, and confetti celebrations powered by `flutter_animate` and `confetti`.
- **Dynamic Calculator**: Real-time monthly EMI, total interest, and total payable updates dynamically as sliders move and tenure packages change.
- **End-to-End Flow**: Covers the complete journey from splash screens, onboarding slides, phone login with OTP entry, home dashboards, multi-step loan wizard application, automated KYC/credit processing evaluation steps, agreement contracts with e-sign verification, disbursement transfers, and an active loan payment calendar.

---

## 🛠 Tech Stack

- **Framework**: [Flutter](https://flutter.dev) (latest stable)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Key Packages**:
  - `google_fonts` (Poppins typography)
  - `flutter_animate` (Smooth card/page transitions)
  - `pinput` (Frictionless OTP input fields)
  - `smooth_page_indicator` (Onboarding page indicators)
  - `percent_indicator` (Credit score gauges)
  - `dotted_border` (Clean document upload slots)
  - `confetti` (Loan approval celebration)

---

## 📂 File Architecture

The codebase follows a production-ready folder structure:

```
lib/
  ├── main.dart                 # App initialization & global router mapping
  ├── theme/
  │   └── app_theme.dart        # Global colors, typography, & Dark Theme system
  ├── models/
  │   ├── user_model.dart       # Model representing default user & credit states
  │   └── loan_application.dart # Model encapsulating EMI calculation & loan status
  ├── providers/
  │   ├── auth_provider.dart    # Login, registration, & user session management
  │   └── loan_provider.dart    # Loan application state machine & update actions
  ├── widgets/
  │   ├── custom_text_field.dart# Reusable text fields with validator/read-only hooks
  │   ├── gradient_button.dart  # Custom action buttons with loading indicators
  │   ├── step_indicator.dart   # Visual step progress bar for loan application
  │   └── animated_card.dart    # GlassCard & LoanSummaryCard wrappers
  └── screens/
      ├── splash/               # Particle-laden welcome screen
      ├── onboarding/           # Feature description sliders
      ├── auth/                 # Form input and OTP verification screens
      ├── home/                 # Main user landing dashboard
      ├── loan/                 # Multi-step loan wizard screens
      ├── processing/           # Simulated verification checks loader
      ├── approval/             # Approved loan offer details & celebration
      ├── agreement/            # Digital agreement and contract e-sign
      ├── disbursement/         # Transfer success receipts & logs
      └── my_loans/             # Installment repayments dashboard
```

---

## ⚡ Getting Started

### Prerequisites

Ensure you have Flutter SDK installed:
```bash
flutter --version
```

### Installation

1. Clone the repository and navigate to the project directory:
   ```bash
   cd loan_shark
   ```
2. Fetch dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application:
   ```bash
   flutter run
   ```

---

## 🔑 Demo Account Info

For testing convenience, the authentication modules use simulated validation rules:
- **Login Phone Number**: Any 10-digit number.
- **Login OTP Code**: `1234` (or any 4 digits).
- **e-Sign Contract OTP**: `1234` (or any 4 digits).
