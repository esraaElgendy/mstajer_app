import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_text_styles.dart';

/// Reusable input field for auth forms.
/// Supports leading icon, trailing action (e.g. eye toggle), label, and hint.
class AuthTextField extends StatefulWidget {
  const AuthTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.prefixIcon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.controller,
    this.suffixAction,
    this.suffixActionLabel,
    this.onSuffixTap,
    this.validator,
  });

  final String label;
  final String hint;
  final IconData prefixIcon;
  final bool isPassword;
  final TextInputType keyboardType;
  final TextEditingController? controller;

  /// Optional trailing action widget (e.g. "نسيت كلمة المرور؟" link)
  final String? suffixAction;
  final String? suffixActionLabel;
  final VoidCallback? onSuffixTap;
  final String? Function(String?)? validator;

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end, // RTL: label on right
      children: [
        // --- Label row (label + optional link) ---
        // Flexible wrappers prevent horizontal overflow on narrow screens
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Optional left-side link (e.g. forgot password) — constrained width
            if (widget.suffixAction != null)
              Flexible(
                child: GestureDetector(
                  onTap: widget.onSuffixTap,
                  child: Text(
                    widget.suffixAction!,
                    style: AppTextStyles.link.copyWith(fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
            else
              const SizedBox.shrink(),

            const SizedBox(width: 8),

            // Field label (right-aligned in RTL) — constrained to avoid overflow
            Flexible(
              child: Text(
                widget.label,
                style: AppTextStyles.labelMD,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // --- Input field ---
        TextFormField(
          controller: widget.controller,
          obscureText: widget.isPassword && _obscured,
          keyboardType: widget.keyboardType,
          textDirection: TextDirection.rtl,
          validator: widget.validator,
          style: GoogleFonts.cairo(
            fontSize: 14,
            color: AppColors.textDark,
          ),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintTextDirection: TextDirection.rtl,
            // Trailing icon (prefix in LTR = left side)
            prefixIcon: Icon(
              widget.prefixIcon,
              color: AppColors.textGrey,
              size: 20,
            ),
            // Eye toggle for password fields
            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      _obscured
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: AppColors.textGrey,
                      size: 20,
                    ),
                    onPressed: () => setState(() => _obscured = !_obscured),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
