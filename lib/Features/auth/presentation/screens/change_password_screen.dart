import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import '../widgets/auth_text_field.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _newPasswordController = TextEditingController();

  @override
  void dispose() {
    _newPasswordController.dispose();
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
        title: Text("Change Password", style: context.titleLarge),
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

                // ── Current password ──────────────────────────
                AuthTextField(
                  labelText: "Current Password",
                  hintText: "Enter your current password",
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your current password";
                    }
                    return null;
                  },
                ),

                SizedBox(height: AppSpacing.md20),

                // ── New password ──────────────────────────────
                AuthTextField(
                  controller: _newPasswordController,
                  labelText: "New Password",
                  hintText: "Enter a new password",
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
                  hintText: "Repeat your new password",
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please confirm your new password";
                    }
                    if (value != _newPasswordController.text) {
                      return "Passwords do not match";
                    }
                    return null;
                  },
                ),

                AppSpacing.gapXL,

                // ── Update Password button ────────────────────
                FilledButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Password updated successfully"),
                        ),
                      );
                    }
                  },
                  child: const Text("Update Password"),
                ),

                AppSpacing.gapMD,

                // ── Cancel ────────────────────────────────────
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
