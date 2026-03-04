import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.surface,
      appBar: AppBar(
        title: const Text('About Us'),
        backgroundColor: context.surface,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenMargin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            AppSpacing.gapLG,
            _buildStorySection(context),
            AppSpacing.gapLG,
            _buildMissionVisionSection(context),
            AppSpacing.gapLG,
            _buildAchievementsSection(context),
            AppSpacing.gapLG,
            _buildContactSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 100.w,
          height: 100.w,
          decoration: BoxDecoration(
            color: context.primaryContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLG.r),
          ),
          child: Icon(
            Icons.home_work,
            size: 50,
            color: context.onPrimaryContainer,
          ),
        ),
        AppSpacing.gapMD,
        Text(
          'Chamsou',
          style: context.headlineMedium,
        ),
        Text(
          'Your Trusted Real Estate Partner',
          style: context.bodyMedium?.copyWith(color: context.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildStorySection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Our Story', style: context.titleLarge),
        AppSpacing.gapSM,
        Text(
          'Founded in 2015, Chamsou has grown to become one of the leading real estate platforms in Ivory Coast. Our journey began with a simple mission: to make finding the perfect home as easy and transparent as possible.',
          style: context.bodyMedium?.copyWith(color: context.onSurfaceVariant),
        ),
        AppSpacing.gapSM,
        Text(
          'Today, we connect thousands of buyers, sellers, and renters with their dream properties every year. Our team of dedicated professionals works tirelessly to ensure every client receives personalized service and expert guidance throughout their real estate journey.',
          style: context.bodyMedium?.copyWith(color: context.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildMissionVisionSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: _buildCard(
                context,
                icon: Icons.flag,
                title: 'Mission',
                description: 'To revolutionize real estate in Africa by providing transparent, efficient, and customer-centric solutions.',
              ),
            ),
            AppSpacing.hGapMD,
            Expanded(
              child: _buildCard(
                context,
                icon: Icons.visibility,
                title: 'Vision',
                description: 'To be the most trusted real estate platform in Africa, empowering people to find their perfect space.',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMD.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: context.primaryContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSM.r),
            ),
            child: Icon(icon, color: context.onPrimaryContainer, size: 20),
          ),
          AppSpacing.gapSM,
          Text(title, style: context.titleMedium),
          AppSpacing.gapXS,
          Text(
            description,
            style: context.bodySmall?.copyWith(color: context.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Key Achievements', style: context.titleLarge),
        AppSpacing.gapSM,
        Container(
          padding: EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: context.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMD.r),
          ),
          child: Column(
            children: [
              _buildAchievementItem(
                context,
                years: '10+',
                title: 'Years in Business',
                icon: Icons.calendar_today,
              ),
              AppSpacing.gapMD,
              const Divider(),
              AppSpacing.gapMD,
              _buildAchievementItem(
                context,
                years: '5000+',
                title: 'Properties Sold',
                icon: Icons.home,
              ),
              AppSpacing.gapMD,
              const Divider(),
              AppSpacing.gapMD,
              _buildAchievementItem(
                context,
                years: '2000+',
                title: 'Happy Clients',
                icon: Icons.emoji_emotions,
              ),
              AppSpacing.gapMD,
              const Divider(),
              AppSpacing.gapMD,
              _buildAchievementItem(
                context,
                years: '50+',
                title: 'Expert Agents',
                icon: Icons.people,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementItem(
    BuildContext context, {
    required String years,
    required String title,
    required IconData icon,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: context.primaryContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSM.r),
          ),
          child: Icon(icon, color: context.onPrimaryContainer, size: 20),
        ),
        AppSpacing.hGapMD,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.bodyMedium),
              Text(
                years,
                style: context.titleLarge?.copyWith(
                  color: context.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContactSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Contact Us', style: context.titleLarge),
        AppSpacing.gapSM,
        Container(
          padding: EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: context.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMD.r),
          ),
          child: Column(
            children: [
              _buildContactItem(context, Icons.location_on, 'Abidjan, Ivory Coast'),
              AppSpacing.gapMD,
              _buildContactItem(context, Icons.phone, '+225 01 23 45 67 89'),
              AppSpacing.gapMD,
              _buildContactItem(context, Icons.email, 'contact@chamsou.ci'),
              AppSpacing.gapMD,
              _buildContactItem(context, Icons.language, 'www.chamsou.ci'),
            ],
          ),
        ),
        AppSpacing.gapLG,
        Center(
          child: Text(
            'License: RE/2024/001',
            style: context.bodySmall?.copyWith(color: context.onSurfaceVariant),
          ),
        ),
      ],
    );
  }

  Widget _buildContactItem(BuildContext context, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20, color: context.primary),
        AppSpacing.hGapMD,
        Text(text, style: context.bodyMedium),
      ],
    );
  }
}
