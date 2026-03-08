import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Features/properties/presentation/screens/property_details/property_details_screen.dart';
import 'package:chamsou/Features/properties/presentation/screens/search_listings/search_listings_screen.dart';
import 'package:chamsou/Features/home/viewmodel/home_vm.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';
import 'package:chamsou/Shared/Components/loading_component.dart';
import 'package:chamsou/Shared/Components/error_component.dart';
import 'package:chamsou/Features/home/presentation/screens/widgets/home_notification_button.dart';
import 'package:chamsou/Features/home/presentation/screens/widgets/home_property_card.dart';
import 'package:chamsou/Features/home/presentation/screens/widgets/home_carousel_card.dart';
import 'package:chamsou/Features/home/presentation/screens/widgets/home_search_bar.dart';
import 'package:chamsou/Features/home/presentation/screens/widgets/home_section_header.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeAsync = ref.watch(homePropertiesProvider);
    final user = ref.watch(currentUserProvider);
    final firstName =
        (user?.userMetadata?['name'] as String?)?.split(' ').first ?? 'there';

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── App Bar ───────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 160,
            floating: false,
            pinned: true,
            backgroundColor: context.primary,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [context.primary, context.secondary],
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.screenMargin,
                      AppSpacing.sm,
                      AppSpacing.screenMargin,
                      AppSpacing.md,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on_rounded,
                                  size: 18,
                                  color: context.onPrimary,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Abidjan, CI',
                                  style: context.titleMedium?.copyWith(
                                    color: context.onPrimary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 18,
                                  color: context.onPrimary,
                                ),
                              ],
                            ),
                            const HomeNotificationButton(),
                          ],
                        ),
                        const Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hello, $firstName!",
                              style: context.titleMedium?.copyWith(
                                color: context.onPrimary.withValues(alpha: 0.9),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Find your next rental",
                              style: context.headlineSmall?.copyWith(
                                color: context.onPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── Search Bar ────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.screenMargin,
                AppSpacing.screenMargin,
                0,
              ),
              child: HomeSearchBar(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SearchListingsScreen(),
                  ),
                ),
              ),
            ),
          ),

          // ── Content: loading / error / data ───────────────────
          ...homeAsync.when(
            loading: () => [
              const SliverFillRemaining(
                child: LoadingComponent(message: 'Loading properties...'),
              ),
            ],
            error: (error, _) => [
              SliverFillRemaining(
                child: ErrorComponent(
                  error: error.toString(),
                  onRetry: () => ref.invalidate(homePropertiesProvider),
                ),
              ),
            ],
            data: (properties) {
              if (properties.isEmpty) {
                return [
                  const SliverFillRemaining(
                    child: ErrorComponent(
                      error: 'No properties available yet.\nCheck back soon!',
                    ),
                  ),
                ];
              }

              final featured = properties
                  .where((p) => p.transactionType == TransactionType.rent)
                  .take(5)
                  .toList();

              final recommended = properties;

              return [
                // ── Featured Rentals carousel ──────────────────
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //      AppSpacing.gapMD,
                      // HomeSectionHeader(
                      //   title: "Featured Rentals",
                      //   onSeeAll: () => Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (_) => const SearchListingsScreen(),
                      //     ),
                      //   ),
                      // ),
                      // AppSpacing.gapSM,
                      // if (featured.isEmpty)
                      //   Padding(
                      //     padding: EdgeInsets.symmetric(
                      //       horizontal: AppSpacing.screenMargin,
                      //     ),
                      //     child: Text(
                      //       'No rentals available right now.',
                      //       style: context.bodyMedium?.copyWith(
                      //         color: context.onSurfaceVariant,
                      //       ),
                      //     ),
                      //   )
                      // else
                      //   SizedBox(
                      //     height: 220,
                      //     child: ListView.separated(
                      //       padding: EdgeInsets.symmetric(
                      //         horizontal: AppSpacing.screenMargin,
                      //       ),
                      //       scrollDirection: Axis.horizontal,
                      //       itemCount: featured.length,
                      //       separatorBuilder: (_, _) =>
                      //           SizedBox(width: AppSpacing.cardGap * 2),
                      //       itemBuilder: (context, index) => HomeCarouselCard(
                      //         property: featured[index],
                      //         onTap: () => Navigator.push(
                      //           context,
                      //           MaterialPageRoute(
                      //             builder: (_) => PropertyDetailsScreen(
                      //               property: featured[index],
                      //             ),
                      //           ),
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                    ],
                  ),
                ),

                // ── Recommended section header ─────────────────
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppSpacing.gapLG,
                      HomeSectionHeader(
                        title: "Recommended for You",
                        onSeeAll: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SearchListingsScreen(),
                          ),
                        ),
                      ),
                      AppSpacing.gapMD,
                    ],
                  ),
                ),

                // ── Recommended list ───────────────────────────
                SliverPadding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenMargin,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, i) {
                      final index = i ~/ 2;
                      if (i.isOdd) {
                        return SizedBox(height: AppSpacing.cardGap * 2);
                      }
                      return HomePropertyCard(property: recommended[index]);
                    }, childCount: recommended.length * 2 - 1),
                  ),
                ),

                SliverToBoxAdapter(child: AppSpacing.gapXXL),
              ];
            },
          ),
        ],
      ),
    );
  }
}
