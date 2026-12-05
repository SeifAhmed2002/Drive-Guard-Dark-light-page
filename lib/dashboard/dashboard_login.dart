import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

// Change this to 'assets/logo/logo_lockup.svg' if you did not export the light logo yet.
const String kLightLogo = 'assets/logo/logo_lockup_light.svg';

/// Entry point of the Fleet dashboard. Everything opened inside it follows
/// the dark / light mode chosen with the theme switch.
class DashboardRoot extends StatelessWidget {
  const DashboardRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: dashboardThemeMode,
      builder: (context, mode, _) {
        final brightness = mode == ThemeMode.light ? Brightness.light : Brightness.dark;
        return Theme(
          data: buildAppTheme(brightness),
          child: Navigator(
            onGenerateRoute: (_) =>
                MaterialPageRoute(builder: (_) => const DashboardLoginScreen()),
          ),
        );
      },
    );
  }
}

/// Sun / moon switch (82 x 44 in Figma).
class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final isLight = Theme.of(context).brightness == Brightness.light;

    Widget option(IconData icon, bool selected, ThemeMode mode, String tip) {
      return Tooltip(
        message: tip,
        child: GestureDetector(
          onTap: () => dashboardThemeMode.value = mode,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: selected ? p.bgRaised : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(icon, size: 18, color: selected ? p.textPrimary : p.textSecondary),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: p.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.md + 4),
        border: Border.all(color: p.borderDefault),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          option(Icons.wb_sunny_outlined, isLight, ThemeMode.light, 'Light'),
          const SizedBox(width: 2),
          option(Icons.dark_mode_outlined, !isLight, ThemeMode.dark, 'Dark'),
        ],
      ),
    );
  }
}

class DashboardLoginScreen extends StatefulWidget {
  const DashboardLoginScreen({super.key});

  @override
  State<DashboardLoginScreen> createState() => _DashboardLoginScreenState();
}

class _DashboardLoginScreenState extends State<DashboardLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _remember = true;
  bool _loading = false;
  String? _loginError;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  String? _validateEmail(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return 'Please enter your work email';
    if (!RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$').hasMatch(s)) return 'Enter a valid email address';
    return null;
  }

  String? _validatePassword(String? v) =>
      (v ?? '').isEmpty ? 'Please enter your password' : null;

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    setState(() => _loginError = null);
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 900)); // mock
    if (!mounted) return;
    if (_password.text.length < 6) {
      setState(() {
        _loading = false;
        _loginError = 'Incorrect email or password.';
      });
      return;
    }
    setState(() => _loading = false);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const _OverviewPlaceholder()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final brand = SvgPicture.asset(isDark ? 'assets/logo/logo_lockup.svg' : kLightLogo, height: 40);

    return Scaffold(
      backgroundColor: p.bgCanvas,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              isDark ? 'assets/images/dash_road_dark.png' : 'assets/images/dash_road_light.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, c) {
                final wide = c.maxWidth >= 1200;
                final hero = _hero(p, wide);
                final card = _card(p, isDark, wide ? 41 : AppSpacing.spaceLg);
                final chip = _statusChip(p);

                if (wide) {
                  return Stack(
                    children: [
                      Positioned(
                        left: 64,
                        top: 56,
                        width: 600,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [brand, const SizedBox(height: 92), hero],
                        ),
                      ),
                      const Positioned(right: 64, top: 54, child: ThemeSwitch()),
                      Positioned(
                        right: 118,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: SingleChildScrollView(
                            child: SizedBox(width: 482, child: card),
                          ),
                        ),
                      ),
                      Positioned(left: 450, bottom: 54, child: chip),
                    ],
                  );
                }

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.spaceLg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [brand, const Spacer(), const ThemeSwitch()]),
                      const SizedBox(height: AppSpacing.spaceXl),
                      hero,
                      const SizedBox(height: AppSpacing.spaceLg),
                      card,
                      const SizedBox(height: AppSpacing.spaceLg),
                      chip,
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _hero(AppPalette p, bool wide) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'See risk before it becomes an accident.',
          style: AppTextStyles.headingH1.copyWith(
            color: p.textPrimary,
            fontSize: wide ? 44 : 32,
            height: wide ? 52 / 44 : 1.25,
            letterSpacing: wide ? -0.44 : -0.32,
          ),
        ),
        SizedBox(height: wide ? 20 : 12),
        Text(
          'Live drowsiness and phone-use alerts for your whole fleet.',
          style: AppTextStyles.bodyLarge.copyWith(color: p.textSecondary),
        ),
      ],
    );
  }

  Widget _statusChip(AppPalette p) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
      decoration: BoxDecoration(
        color: p.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.full),
        border: Border.all(color: p.borderDefault),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: p.safeDefault, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text('Driver awake · Safe', style: AppTextStyles.caption.copyWith(color: p.textPrimary)),
        ],
      ),
    );
  }

  Widget _card(AppPalette p, bool isDark, double pad) {
    final cardColor = isDark ? p.bgSurface : p.bgRaised;
    final fieldColor = isDark ? p.bgRaised : p.bgSurface;

    return Container(
      padding: EdgeInsets.all(pad),
      decoration: BoxDecoration(
        color: cardColor.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: p.borderDefault),
        boxShadow: isDark
            ? null
            : const [BoxShadow(color: Color(0x14000000), blurRadius: 40, offset: Offset(0, 16))],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sign in to your fleet dashboard',
              style: AppTextStyles.headingH1.copyWith(color: p.textPrimary),
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            Text('Use your company email.',
                style: AppTextStyles.bodyDefault.copyWith(color: p.textSecondary)),
            const SizedBox(height: AppSpacing.spaceMd),
            _DashField(
              p: p,
              fill: fieldColor,
              label: 'Work email',
              controller: _email,
              icon: Icons.mail_outline,
              hint: 'name@company.com',
              helper: 'Your account is set up when your company joins Drive Guard.',
              keyboardType: TextInputType.emailAddress,
              action: TextInputAction.next,
              validator: _validateEmail,
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            _DashField(
              p: p,
              fill: fieldColor,
              label: 'Password',
              controller: _password,
              icon: Icons.lock_outline,
              hint: '••••••••',
              obscure: true,
              action: TextInputAction.done,
              validator: _validatePassword,
              errorText: _loginError,
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: AppSpacing.spaceLg),
            Row(
              children: [
                _PillToggle(
                  p: p,
                  value: _remember,
                  onChanged: (v) => setState(() => _remember = v),
                ),
                const SizedBox(width: AppSpacing.spaceSm),
                Text('Keep me signed in',
                    style: AppTextStyles.bodySmall.copyWith(color: p.textPrimary)),
                const Spacer(),
                GestureDetector(
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Password reset comes next.')),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text('Forgot password?',
                        style: AppTextStyles.labelDefault.copyWith(color: p.textPrimary)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.spaceMd),
            SizedBox(
              width: double.infinity,
              height: AppSizes.tapLarge,
              child: ElevatedButton(
                onPressed: _loading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: p.accentDefault,
                  foregroundColor: p.textOnAccent,
                  disabledBackgroundColor: p.accentDefault.withValues(alpha: 0.6),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
                ),
                child: _loading
                    ? SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2.5, color: p.textOnAccent),
                      )
                    : Text('Sign in',
                        style: AppTextStyles.labelLarge.copyWith(color: p.textOnAccent)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashField extends StatelessWidget {
  final AppPalette p;
  final Color fill;
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final String? hint;
  final String? helper;
  final bool obscure;
  final TextInputType? keyboardType;
  final TextInputAction? action;
  final String? Function(String?)? validator;
  final String? errorText;
  final ValueChanged<String>? onSubmitted;

  const _DashField({
    required this.p,
    required this.fill,
    required this.label,
    required this.controller,
    required this.icon,
    this.hint,
    this.helper,
    this.obscure = false,
    this.keyboardType,
    this.action,
    this.validator,
    this.errorText,
    this.onSubmitted,
  });

  OutlineInputBorder _border(Color c, [double w = 1]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        borderSide: BorderSide(color: c, width: w),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.labelDefault.copyWith(color: p.textPrimary)),
        const SizedBox(height: AppSpacing.spaceXs),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          textInputAction: action,
          validator: validator,
          onFieldSubmitted: onSubmitted,
          cursorColor: p.textPrimary,
          style: AppTextStyles.bodyDefault.copyWith(color: p.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.bodyDefault.copyWith(color: p.textSecondary),
            filled: true,
            fillColor: fill,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMd, vertical: 14),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: AppSpacing.spaceMd, right: AppSpacing.spaceSm),
              child: Icon(icon, size: 20, color: p.textSecondary),
            ),
            prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
            errorText: errorText,
            errorStyle: AppTextStyles.caption.copyWith(color: p.dangerDefault),
            enabledBorder: _border(p.borderStrong),
            focusedBorder: _border(p.focusRing, 2),
            errorBorder: _border(p.dangerDefault),
            focusedErrorBorder: _border(p.dangerDefault, 2),
          ),
        ),
        if (helper != null) ...[
          const SizedBox(height: 6),
          Text(helper!, style: AppTextStyles.caption.copyWith(color: p.textSecondary)),
        ],
      ],
    );
  }
}

/// 52 x 32 toggle from the design system.
class _PillToggle extends StatelessWidget {
  final AppPalette p;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _PillToggle({required this.p, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 52,
        height: 32,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: value ? p.accentDefault : p.borderStrong,
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 150),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(color: p.bgCanvas, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }
}

/// Temporary screen until the Overview is built.
class _OverviewPlaceholder extends StatelessWidget {
  const _OverviewPlaceholder();

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Scaffold(
      backgroundColor: p.bgCanvas,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Text('Overview — next step',
                  style: AppTextStyles.headingH2.copyWith(color: p.textPrimary)),
            ),
            const Positioned(right: 24, top: 24, child: ThemeSwitch()),
          ],
        ),
      ),
    );
  }
}