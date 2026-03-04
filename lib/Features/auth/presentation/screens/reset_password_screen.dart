import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'login_screen.dart';
import '../widgets/auth_text_field.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppSpacing.gapXL,

                // ── Icon ──────────────────────────────────────
                Center(
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: context.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.lock_open_rounded,
                      size: 40,
                      color: context.onPrimaryContainer,
                    ),
                  ),
                ),

                AppSpacing.gapXL,

                // ── Headline ──────────────────────────────────
                Text(
                  "Reset Password",
                  style: context.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                AppSpacing.gapSM,
                Text(
                  "Create a strong new password for your account.",
                  style: context.bodyMedium?.copyWith(
                    color: context.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),

                AppSpacing.gapXXL,

                // ── New password ──────────────────────────────
                AuthTextField(
                  controller: _passwordController,
                  labelText: "New Password",
                  hintText: "Enter new password",
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter a new password";
                    }
                    if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                ),

                SizedBox(height: AppSpacing.md20),

                // ── Confirm new password ──────────────────────
                AuthTextField(
                  labelText: "Confirm New Password",
                  hintText: "Repeat new password",
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please confirm your new password";
                    }
                    if (value != _passwordController.text) {
                      return "Passwords do not match";
                    }
                    return null;
                  },
                ),

                AppSpacing.gapXL,

                // ── Reset Password button ─────────────────────
                FilledButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LoginScreen(),
                        ),
                        (_) => false,
                      );
                    }
                  },
                  child: const Text("Reset Password"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
