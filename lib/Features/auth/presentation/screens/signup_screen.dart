import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';
import 'login_screen.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/social_auth_button.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String _selectedRole = 'client';
  bool _loading = false;

  static const _roles = [
    {'label': 'Client', 'value': 'client'},
    {'label': 'Agency', 'value': 'agency'},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await ref.read(authNotifierProvider.notifier).signUp(
            name: _nameController.text.trim(),
            email: _emailController.text.trim(),
            password: _passwordController.text,
            role: _selectedRole,
            phone: _phoneController.text.trim(),
          );
      // Auth gate in main.dart handles navigation automatically
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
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
        title: Text("Create Account", style: context.titleLarge),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screenPadding,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppSpacing.gapMD,
                Center(
                  child: Text(
                    "Fill in the form below to create an account",
                    style: context.titleSmall,
                  ),
                ),
                AppSpacing.gapMD,

                // ── Full name ─────────────────────────────────
                AuthTextField(
                  controller: _nameController,
                  labelText: "Full Name",
                  hintText: "Enter your full name",
                  prefixIcon: const Icon(Icons.person_outline_rounded),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                ),

                SizedBox(height: AppSpacing.md20),

                // ── Email ─────────────────────────────────────
                AuthTextField(
                  controller: _emailController,
                  labelText: "Email",
                  hintText: "Enter your email",
                  prefixIcon: const Icon(Icons.email_outlined),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    }
                    if (!value.contains('@')) {
                      return "Please enter a valid email";
                    }
                    return null;
                  },
                ),

                SizedBox(height: AppSpacing.md20),

                // ── Phone ─────────────────────────────────────
                AuthTextField(
                  controller: _phoneController,
                  labelText: "Phone Number",
                  hintText: "e.g. +225 07 00 00 00",
                  prefixIcon: const Icon(Icons.phone_outlined),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your phone number";
                    }
                    return null;
                  },
                ),

                SizedBox(height: AppSpacing.md20),

                // ── Password ──────────────────────────────────
                AuthTextField(
                  controller: _passwordController,
                  labelText: "Password",
                  hintText: "Create a password",
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter a password";
                    }
                    if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                ),

                SizedBox(height: AppSpacing.md20),

                // ── Confirm password ──────────────────────────
                AuthTextField(
                  controller: _confirmPasswordController,
                  labelText: "Confirm Password",
                  hintText: "Repeat your password",
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please confirm your password";
                    }
                    if (value != _passwordController.text) {
                      return "Passwords do not match";
                    }
                    return null;
                  },
                ),

                AppSpacing.gapXL,

                // ── Role — Client or Agency ───────────────────
                Text("I am a...", style: context.titleSmall),
                AppSpacing.gapSM,
                Container(
                  decoration: BoxDecoration(
                    color: context.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
                  ),
                  child: DropdownButtonFormField<String>(
                    initialValue: _selectedRole,
                    items: _roles.map((role) {
                      return DropdownMenuItem<String>(
                        value: role['value'],
                        child: Text(role['label']!, style: context.bodyLarge),
                      );
                    }).toList(),
                    onChanged: (v) => setState(() => _selectedRole = v!),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                    ),
                    dropdownColor: context.surfaceContainerHighest,
                    icon: Icon(Icons.arrow_drop_down, color: context.primary),
                    style: context.bodyLarge,
                    isExpanded: true,
                  ),
                ),

                AppSpacing.gapXL,

                // ── Create Account ────────────────────────────
                FilledButton(
                  onPressed: _loading ? null : _signUp,
                  child: _loading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text("Create Account"),
                ),

                AppSpacing.gapLG,

                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: AppSpacing.md),
                      child: Text("or",
                          style: context.bodySmall
                              ?.copyWith(color: context.onSurfaceVariant)),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),

                AppSpacing.gapLG,

                ContinueWithGoogleButton(onPressed: () {}),
                SizedBox(height: AppSpacing.md20),
                ContinueWithAppleButton(onPressed: () {}),

                AppSpacing.gapMD,

                // ── Login link ────────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account?", style: context.bodyMedium),
                    TextButton(
                      onPressed: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const LoginScreen()),
                      ),
                      child: const Text("Sign In"),
                    ),
                  ],
                ),

                AppSpacing.gapMD,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
