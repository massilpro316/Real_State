import 'package:chamsou/Pages/bottom_navigation/bottom_navigation_page.dart';
import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(flex: 2),

              // ── Logo ─────────────────────────────────────────
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        color: context.primaryContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXL,
                        ),
                      ),
                      child: Icon(
                        Icons.home_work_rounded,
                        size: 48,
                        color: context.onPrimaryContainer,
                      ),
                    ),
                    AppSpacing.gapLG,
                    Text(
                      "Chamsou Immo",
                      style: context.headlineLarge,
                      textAlign: TextAlign.center,
                    ),
                    AppSpacing.gapSM,
                    Text(
                      "Your trusted partner in Algerian real estate",
                      style: context.bodyLarge?.copyWith(
                        color: context.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const Spacer(flex: 3),

              // ── Sign In button ────────────────────────────────
              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
                child: const Text("Sign In"),
              ),

              AppSpacing.gapMD,

              // ── Create Account button ─────────────────────────
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignupScreen()),
                  );
                },
                child: const Text("Create Account"),
              ),

              AppSpacing.gapSM,

              // ── Continue as Guest ─────────────────────────────
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const MainShell()),
                  );
                },
                child: Text(
                  "Continue as Guest",
                  style: context.labelLarge?.copyWith(
                    color: context.onSurfaceVariant,
                  ),
                ),
              ),

              AppSpacing.gapLG,
            ],
          ),
        ),
      ),
    );
  }
}
