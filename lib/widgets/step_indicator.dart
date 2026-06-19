import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class StepIndicator extends StatelessWidget {
  final int totalSteps;
  final int currentStep;
  final List<String> stepLabels;

  const StepIndicator({
    super.key,
    required this.totalSteps,
    required this.currentStep,
    required this.stepLabels,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: List.generate(totalSteps * 2 - 1, (index) {
            if (index.isOdd) {
              // Connector line
              final stepIndex = index ~/ 2;
              final isCompleted = stepIndex < currentStep;
              return Expanded(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  height: 2,
                  decoration: BoxDecoration(
                    gradient: isCompleted
                        ? AppTheme.primaryGradient
                        : const LinearGradient(
                            colors: [AppTheme.divider, AppTheme.divider],
                          ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            } else {
              // Step circle
              final stepIndex = index ~/ 2;
              final isCompleted = stepIndex < currentStep;
              final isActive = stepIndex == currentStep;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: isActive ? 36 : 28,
                height: isActive ? 36 : 28,
                decoration: BoxDecoration(
                  gradient: isCompleted || isActive
                      ? AppTheme.primaryGradient
                      : null,
                  color: isCompleted || isActive ? null : AppTheme.cardBg,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isActive ? AppTheme.accent : AppTheme.divider,
                    width: isActive ? 2 : 1,
                  ),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: AppTheme.accent.withOpacity(0.4),
                            blurRadius: 12,
                            spreadRadius: 2,
                          )
                        ]
                      : null,
                ),
                child: Center(
                  child: isCompleted
                      ? const Icon(Icons.check, color: Colors.white, size: 14)
                      : Text(
                          '${stepIndex + 1}',
                          style: GoogleFonts.poppins(
                            color: isActive
                                ? Colors.white
                                : AppTheme.textSecondary,
                            fontSize: isActive ? 14 : 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              );
            }
          }),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(totalSteps, (i) {
            final isActive = i == currentStep;
            return Expanded(
              child: Text(
                stepLabels[i],
                textAlign: i == 0
                    ? TextAlign.left
                    : i == totalSteps - 1
                        ? TextAlign.right
                        : TextAlign.center,
                style: GoogleFonts.poppins(
                  color: isActive ? AppTheme.accent : AppTheme.textSecondary,
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
