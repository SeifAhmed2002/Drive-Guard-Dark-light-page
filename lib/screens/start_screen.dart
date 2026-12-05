import '../dashboard/dashboard_login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import 'onboarding_and_login_flow.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  void _openApp(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const OnboardingFlowScreen()),
    );
  }

  void _soon(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsDark.bgCanvas,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/login_road_background@3x.png',
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, c) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: c.maxHeight),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceLg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: AppSpacing.spaceLg),
                            SvgPicture.asset('assets/logo/logo_lockup.svg', height: 32),
                            const SizedBox(height: AppSpacing.space2xl),
                            const Text('Drive Guard AI — Prototype', style: AppTextStyles.headingH1),
                            const SizedBox(height: AppSpacing.spaceXs),
                            const Text(
                              'An AI that spots drowsiness and phone use in real time, and a dashboard for the fleet manager.',
                              style: AppTextStyles.bodySmall,
                            ),
                            const SizedBox(height: AppSpacing.spaceSm),
                            const Text('Choose what to open:', style: AppTextStyles.bodySmall),
                            const Spacer(),
                            _ChoiceCard(
                              icon: Icons.smartphone_outlined,
                              title: 'Driver app',
                              description:
                                  'Onboarding, sign-up, camera check, a full trip with drowsiness and phone alerts, and the manager’s message.',
                              cta: 'Open the app',
                              onTap: () => _openApp(context),
                            ),
                            const SizedBox(height: AppSpacing.spaceSm),
                            _ChoiceCard(
                              icon: Icons.grid_view_outlined,
                              title: 'Fleet dashboard',
                              description:
                                  'Web dashboard: live alerts, drivers, trip details, coaching, reports and settings.',
                              cta: 'Open the dashboard',
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(builder: (_) => const DashboardRoot()),
                              ), 
                            ),
                            const SizedBox(height: AppSpacing.spaceMd),
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 6,
                              children: [
                                const Text('Short on time?', style: AppTextStyles.bodySmall),
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => _soon(context, 'The trip demo comes with the next tasks.'),
                                  child: const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 8),
                                    child: Text('Jump straight to a trip', style: AppTextStyles.labelDefault),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.spaceMd),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ChoiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String cta;
  final VoidCallback onTap;
  const _ChoiceCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.cta,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xE61F1F1F),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Color(0x29FFFFFF)),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.spaceMd),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColorsDark.textPrimary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 24, color: AppColorsDark.bgCanvas),
              ),
              const SizedBox(width: AppSpacing.spaceSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.headingH3),
                    const SizedBox(height: 4),
                    Text(description, style: AppTextStyles.bodySmall),
                    const SizedBox(height: AppSpacing.spaceXs),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(cta, style: AppTextStyles.labelDefault),
                        const SizedBox(width: 4),
                        const Icon(Icons.chevron_right, size: 18, color: AppColorsDark.textPrimary),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}