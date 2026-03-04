import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

/// Immutable data describing one onboarding page.
class OnboardingPageData {
  final String imageSeed;
  final String headline;
  final String subtext;
  final bool useImage;
  final IconData? icon;
  final bool isSecondary;
  final bool isTertiary;

  const OnboardingPageData({
    required this.imageSeed,
    required this.headline,
    required this.subtext,
    required this.useImage,
    this.icon,
    this.isSecondary = false,
    this.isTertiary = false,
  });
}

/// Single onboarding slide: hero area (58%) + text content (42%).
class OnboardingPage extends StatelessWidget {
  final OnboardingPageData data;
  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(flex: 58, child: OnboardingHeroArea(data: data)),
        Expanded(
          flex: 42,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(data.headline, style: context.headlineLarge),
                AppSpacing.gapMD,
                Text(
                  data.subtext,
                  style: context.bodyLarge?.copyWith(
                    color: context.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Hero image or icon area at the top of each onboarding page.
class OnboardingHeroArea extends StatelessWidget {
  final OnboardingPageData data;
  const OnboardingHeroArea({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.useImage) {
      return Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://picsum.photos/seed/${data.imageSeed}/600/800',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              color: context.primaryContainer,
              child: Icon(
                Icons.home_work_rounded,
                size: 80,
                color: context.onPrimaryContainer,
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, context.surface],
                stops: const [0.55, 1.0],
              ),
            ),
          ),
        ],
      );
    }

    final bgColor = data.isTertiary
        ? context.tertiaryContainer
        : data.isSecondary
            ? context.secondaryContainer
            : context.primaryContainer;
    final fgColor = data.isTertiary
        ? context.onTertiaryContainer
        : data.isSecondary
            ? context.onSecondaryContainer
            : context.onPrimaryContainer;

    return Container(
      color: bgColor,
      child: data.isTertiary
          ? Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OnboardingIconCircle(
                    icon: Icons.notifications_active_rounded,
                    fg: fgColor,
                    bg: context.tertiary.withValues(alpha: 0.15),
                  ),
                  SizedBox(width: AppSpacing.xl),
                  OnboardingIconCircle(
                    icon: Icons.calendar_month_rounded,
                    fg: fgColor,
                    bg: context.tertiary.withValues(alpha: 0.15),
                  ),
                ],
              ),
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OnboardingIconCircle(
                  icon: data.icon!,
                  fg: fgColor,
                  bg: context.secondary.withValues(alpha: 0.15),
                  size: 80,
                  padding: AppSpacing.xl,
                ),
                AppSpacing.gapXL,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (i) {
                    return Container(
                      margin:
                          EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: context.surface, width: 2),
                        image: DecorationImage(
                          image: NetworkImage(
                            'https://picsum.photos/seed/agent_${i + 1}/100/100',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
    );
  }
}

/// Circular icon container used inside [OnboardingHeroArea].
class OnboardingIconCircle extends StatelessWidget {
  final IconData icon;
  final Color fg;
  final Color bg;
  final double size;
  final double padding;

  const OnboardingIconCircle({
    super.key,
    required this.icon,
    required this.fg,
    required this.bg,
    this.size = 64,
    this.padding = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: Icon(icon, size: size, color: fg),
    );
  }
}
