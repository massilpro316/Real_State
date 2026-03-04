import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'otp_verification_screen.dart';
import '../widgets/auth_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _inputController = TextEditingController();

  @override
  void dispose() {
    _inputController.dispose();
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
                      Icons.lock_reset_rounded,
                      size: 40,
                      color: context.onPrimaryContainer,
                    ),
                  ),
                ),

                AppSpacing.gapXL,

                // ── Headline ──────────────────────────────────
                Text(
                  "Forgot Password?",
                  style: context.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                AppSpacing.gapSM,
                Text(
                  "Enter your email or phone number and we'll send you a reset code.",
                  style: context.bodyMedium?.copyWith(
                    color: context.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),

                AppSpacing.gapXXL,

                // ── Email / Phone input ───────────────────────
                AuthTextField(
                  controller: _inputController,
                  labelText: "Email or Phone",
                  hintText: "Enter your email or phone number",
                  prefixIcon: const Icon(Icons.person_outline_rounded),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email or phone";
                    }
                    return null;
                  },
                ),

                AppSpacing.gapXL,

                // ── Send Reset Code ───────────────────────────
                FilledButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => OtpVerificationScreen(
                            contact: _inputController.text,
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text("Send Reset Code"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
