import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';
import 'signup_screen.dart';
import 'forgot_password_screen.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/social_auth_button.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;
  bool _loading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await ref.read(authNotifierProvider.notifier).signIn(
            email: _emailController.text.trim(),
            password: _passwordController.text,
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screenPadding,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppSpacing.gapXXL,

                // ── Logo ──────────────────────────────────────
                Center(
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: context.primaryContainer,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLG),
                    ),
                    child: Icon(
                      Icons.home_work_rounded,
                      size: 40,
                      color: context.onPrimaryContainer,
                    ),
                  ),
                ),

                AppSpacing.gapXL,

                Text(
                  "Welcome Back",
                  style: context.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                AppSpacing.gapSM,
                Text(
                  "Sign in to continue your property search",
                  style: context.bodyMedium
                      ?.copyWith(color: context.onSurfaceVariant),
                  textAlign: TextAlign.center,
                ),

                AppSpacing.gapXXL,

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
                    if (!value.contains('@')) return "Enter a valid email";
                    return null;
                  },
                ),

                SizedBox(height: AppSpacing.md20),

                // ── Password ──────────────────────────────────
                AuthTextField(
                  controller: _passwordController,
                  labelText: "Password",
                  hintText: "Enter your password",
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your password";
                    }
                    if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                ),

                AppSpacing.gapSM,

                // ── Remember me + Forgot password ─────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          height: AppSpacing.touchTarget,
                          width: AppSpacing.touchTarget,
                          child: Checkbox(
                            value: _rememberMe,
                            onChanged: (v) =>
                                setState(() => _rememberMe = v ?? false),
                          ),
                        ),
                        Text("Remember me", style: context.bodyMedium),
                      ],
                    ),
                    TextButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const ForgotPasswordScreen()),
                      ),
                      child: const Text("Forgot Password?"),
                    ),
                  ],
                ),

                AppSpacing.gapMD,

                // ── Sign In ───────────────────────────────────
                FilledButton(
                  onPressed: _loading ? null : _signIn,
                  child: _loading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child:
                              CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text("Sign In"),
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

                AppSpacing.gapXL,

                // ── Sign up link ──────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("New here?", style: context.bodyMedium),
                    TextButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const SignupScreen()),
                      ),
                      child: const Text("Create Account"),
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
