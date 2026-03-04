import 'package:flutter/material.dart';

/// A reusable form text field for auth screens.
///
/// Set [isPassword] to `true` to automatically add a visibility toggle suffix.
class AuthTextField extends StatefulWidget {
  const AuthTextField({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.prefixIcon,
    this.controller,
    this.keyboardType,
    this.validator,
    this.textCapitalization = TextCapitalization.none,
    this.isPassword = false,
  });

  final String labelText;
  final String hintText;
  final Widget prefixIcon;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;
  final TextCapitalization textCapitalization;

  /// When `true`, the field hides its text and shows a visibility toggle icon.
  final bool isPassword;

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      textCapitalization: widget.textCapitalization,
      obscureText: widget.isPassword && _obscure,
      validator: widget.validator,
      decoration: InputDecoration(
        labelText: widget.labelText,
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
                onPressed: () => setState(() => _obscure = !_obscure),
              )
            : null,
      ),
    );
  }
}
