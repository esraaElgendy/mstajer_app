import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../shared/widgets/primary_button.dart';
import '../auth/register_screen.dart';
import '../main_shell/main_shell.dart';
import 'widgets/auth_text_field.dart';
import 'widgets/social_auth_button.dart';

/// Login screen — "تسجيل الدخول"
/// Matches screenshot 4: email/password fields, social login buttons,
/// sign-up link at the bottom.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      // TODO: Replace with real authentication
      await Future.delayed(const Duration(milliseconds: 800));
      if (!mounted) return;
      setState(() => _isLoading = false);
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const MainShell()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 32),

                // --- App logo/name ---
                Text('مستأجر', style: AppTextStyles.logoText),

                const SizedBox(height: 40),

                // --- Screen title & subtitle ---
                Text('تسجيل الدخول', style: AppTextStyles.headingLG),
                const SizedBox(height: 8),
                Text(
                  'مرحباً بك مجدداً! يرجى إدخال بياناتك',
                  style: AppTextStyles.bodyMD,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 36),

                // --- Email field ---
                AuthTextField(
                  label: 'البريد الإلكتروني أو رقم الهاتف',
                  hint: 'example@mail.com',
                  prefixIcon: Icons.mail_outline_rounded,
                  keyboardType: TextInputType.emailAddress,
                  controller: _emailController,
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'يرجى إدخال البريد الإلكتروني' : null,
                ),

                const SizedBox(height: 20),

                // --- Password field ---
                AuthTextField(
                  label: 'كلمة المرور',
                  hint: '••••••••',
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  controller: _passwordController,
                  suffixAction: 'نسيت كلمة المرور؟',
                  validator: (v) =>
                      (v == null || v.length < 6) ? 'كلمة المرور قصيرة جداً' : null,
                ),

                const SizedBox(height: 32),

                // --- Login button ---
                PrimaryButton(
                  label: 'تسجيل الدخول',
                  onPressed: _handleLogin,
                  isLoading: _isLoading,
                ),

                const SizedBox(height: 28),

                // --- Or divider ---
                const OrDivider(label: 'أو عبر'),

                const SizedBox(height: 20),

                // --- Social buttons ---
                Row(
                  children: [
                    SocialAuthButton(
                      label: 'جوجل',
                      iconWidget: _GoogleIcon(),
                      onPressed: () {
                        // TODO: Google sign-in
                      },
                    ),
                    const SizedBox(width: 12),
                    SocialAuthButton(
                      label: 'أبل  iOS',
                      iconWidget: const Icon(
                        Icons.apple_rounded,
                        size: 20,
                        color: AppColors.textDark,
                      ),
                      onPressed: () {
                        // TODO: Apple sign-in
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                // --- Sign up link ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const RegisterScreen()),
                      ),
                      child: Text(
                        'سجل الآن',
                        style: AppTextStyles.link,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'ليس لديك حساب؟',
                      style: AppTextStyles.bodyMD
                          .copyWith(color: AppColors.textBody),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Simple Google "G" icon placeholder using a colored text widget.
class _GoogleIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
      ),
      child: Text(
        'G',
        textAlign: TextAlign.center,
        style: GoogleFonts.roboto(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF4285F4),
        ),
      ),
    );
  }
}
