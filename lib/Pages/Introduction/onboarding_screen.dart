import 'package:chamsou/Pages/Introduction/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Pages/Introduction/widgets/onboarding_page.dart';
import 'package:chamsou/Pages/Introduction/widgets/onboarding_dots_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  static const _pages = [
    OnboardingPageData(
      imageSeed: 'algiers_luxury_1',
      headline: 'Find Your Dream\nProperty in Algeria',
      subtext:
          'Browse thousands of verified listings from trusted local agencies.',
      useImage: true,
    ),
    OnboardingPageData(
      imageSeed: 'agent_team',
      headline: 'Expert Agents at\nYour Fingertips',
      subtext: 'Get personalized help from our certified real estate team.',
      useImage: false,
      icon: Icons.handshake_rounded,
      isSecondary: true,
    ),
    OnboardingPageData(
      imageSeed: '',
      headline: 'Stay Updated\nin Real Time',
      subtext: 'Receive instant alerts on new listings and price drops.',
      useImage: false,
      icon: Icons.notifications_active_rounded,
      isTertiary: true,
    ),
  ];

  void _next() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _goToWelcome();
    }
  }

  void _goToWelcome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => WelcomeScreen()),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.surface,
      body: Column(
        children: [
          // ── Pages ───────────────────────────────────────────
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (i) => setState(() => _currentPage = i),
              itemCount: _pages.length,
              itemBuilder: (context, index) =>
                  OnboardingPage(data: _pages[index]),
            ),
          ),

          // ── Bottom navigation area ───────────────────────────
          SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.md,
                AppSpacing.screenMargin,
                AppSpacing.lg,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Dots indicator
                  OnboardingDotsIndicator(current: _currentPage, total: _pages.length),
                  AppSpacing.gapLG,
                  // Navigation buttons
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: _currentPage < _pages.length - 1
                        ? Row(
                            key: const ValueKey('nav_normal'),
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: _goToWelcome,
                                  child: const Text("Skip"),
                                ),
                              ),
                              SizedBox(width: AppSpacing.md),
                              Expanded(
                                flex: 2,
                                child: FilledButton(
                                  onPressed: _next,
                                  child: const Text("Next"),
                                ),
                              ),
                            ],
                          )
                        : FilledButton(
                            key: const ValueKey('nav_last'),
                            onPressed: _next,
                            style: FilledButton.styleFrom(
                              minimumSize: Size(double.infinity, 52),
                            ),
                            child: const Text("Get Started"),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
