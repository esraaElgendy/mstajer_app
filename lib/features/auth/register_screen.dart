import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../shared/widgets/primary_button.dart';
import '../main_shell/main_shell.dart'; // ← Navigate here after registration
import 'widgets/auth_text_field.dart';
import 'widgets/social_auth_button.dart';

/// Register screen — "إنشاء حساب جديد"
/// Matches screenshot 5: full-name, email, phone, password, confirm-password
/// fields inside a white card, terms checkbox, social sign-up, and login link.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _agreedToTerms = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _handleRegister() async {
    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'يرجى الموافقة على الشروط والأحكام',
            style: GoogleFonts.cairo(),
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      // TODO: Replace with real registration API call
      await Future.delayed(const Duration(milliseconds: 800));

      // Guard against widget being disposed while awaiting
      if (!mounted) return;

      setState(() => _isLoading = false);

      // Navigate to Home and clear the entire navigation stack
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
        child: Column(
          children: [
            // --- Top bar ---
            _buildTopBar(context),

            // --- Scrollable content ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 24),

                    // Title & subtitle
                    Text('إنشاء حساب جديد', style: AppTextStyles.headingLG),
                    const SizedBox(height: 8),
                    Text(
                      'انضم إلى مجتمع مستأجر وابدأ رحلتك في البحث عن منزلك المثالي',
                      style: AppTextStyles.bodyMD,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 28),

                    // --- White form card ---
                    _buildFormCard(),

                    const SizedBox(height: 28),

                    // Or divider
                    const OrDivider(label: 'أو التسجيل عبر'),

                    const SizedBox(height: 16),

                    // Social buttons
                    Row(
                      children: [
                        SocialAuthButton(
                          label: 'جوجل',
                          iconWidget: Text(
                            'G',
                            style: GoogleFonts.roboto(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF4285F4),
                            ),
                          ),
                          onPressed: () {
                            // TODO: Google sign-up
                          },
                        ),
                        const SizedBox(width: 12),
                        SocialAuthButton(
                          label: 'أبل',
                          iconWidget: const Icon(
                            Icons.apple_rounded,
                            size: 20,
                            color: AppColors.textDark,
                          ),
                          onPressed: () {
                            // TODO: Apple sign-up
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Login link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Text(
                            'سجل دخولك هنا  ‹',
                            style: AppTextStyles.link,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'لديك حساب بالفعل؟',
                          style: AppTextStyles.bodyMD
                              .copyWith(color: AppColors.textBody),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Top bar: مستأجر link on left + back arrow on right.
  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back arrow
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: AppColors.textDark,
              ),
            ),
          ),
          // App name link
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Text('مستأجر', style: AppTextStyles.logoTextSM),
          ),
        ],
      ),
    );
  }

  /// White rounded card containing all form fields + terms checkbox + CTA.
  Widget _buildFormCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowBlue,
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // Full name
            AuthTextField(
              label: 'الاسم الكامل',
              hint: 'أدخل اسمك الكامل',
              prefixIcon: Icons.person_outline_rounded,
              controller: _nameController,
              validator: (v) =>
                  (v == null || v.isEmpty) ? 'يرجى إدخال الاسم' : null,
            ),
            const SizedBox(height: 16),

            // Email
            AuthTextField(
              label: 'البريد الإلكتروني',
              hint: 'example@domain.com',
              prefixIcon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              controller: _emailController,
              validator: (v) =>
                  (v == null || !v.contains('@')) ? 'بريد إلكتروني غير صالح' : null,
            ),
            const SizedBox(height: 16),

            // Phone
            AuthTextField(
              label: 'رقم الهاتف',
              hint: '05XXXXXXXX',
              prefixIcon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              controller: _phoneController,
              validator: (v) =>
                  (v == null || v.length < 10) ? 'رقم الهاتف غير صالح' : null,
            ),
            const SizedBox(height: 16),

            // Password
            AuthTextField(
              label: 'كلمة المرور',
              hint: '••••••••',
              prefixIcon: Icons.lock_outline_rounded,
              isPassword: true,
              controller: _passwordController,
              validator: (v) =>
                  (v == null || v.length < 6) ? 'كلمة المرور قصيرة جداً' : null,
            ),
            const SizedBox(height: 16),

            // Confirm password
            AuthTextField(
              label: 'تأكيد كلمة المرور',
              hint: '••••••••',
              prefixIcon: Icons.lock_outline_rounded,
              isPassword: true,
              controller: _confirmController,
              validator: (v) => (v != _passwordController.text)
                  ? 'كلمتا المرور غير متطابقتين'
                  : null,
            ),
            const SizedBox(height: 20),

            // Terms checkbox
            _buildTermsRow(),

            const SizedBox(height: 20),

            // Register button
            PrimaryButton(
              label: 'تسجيل',
              onPressed: _handleRegister,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }

  /// Checkbox row with terms & privacy links.
  Widget _buildTermsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Terms text (RTL: text first, checkbox at the end)
        Expanded(
          child: Wrap(
            alignment: WrapAlignment.end,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'أوافق على ',
                style: AppTextStyles.bodyMD.copyWith(color: AppColors.textBody),
              ),
              GestureDetector(
                onTap: () {/* TODO: Show terms */},
                child: Text(
                  'الشروط والأحكام',
                  style: AppTextStyles.link.copyWith(fontSize: 13),
                ),
              ),
              Text(
                ' و ',
                style: AppTextStyles.bodyMD.copyWith(color: AppColors.textBody),
              ),
              GestureDetector(
                onTap: () {/* TODO: Show privacy policy */},
                child: Text(
                  'سياسة الخصوصية',
                  style: AppTextStyles.link.copyWith(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 22,
          height: 22,
          child: Checkbox(
            value: _agreedToTerms,
            onChanged: (v) => setState(() => _agreedToTerms = v ?? false),
            activeColor: AppColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            side: const BorderSide(color: AppColors.border, width: 1.5),
          ),
        ),
      ],
    );
  }
}
