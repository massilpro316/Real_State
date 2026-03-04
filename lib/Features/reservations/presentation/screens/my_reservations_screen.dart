import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';
import 'package:chamsou/Features/reservations/viewmodel/reservations_vm.dart';
import 'package:chamsou/Features/reservations/presentation/screens/reservation_details_screen.dart';
import 'package:chamsou/Features/reservations/presentation/widgets/reservation_card.dart';
import 'package:chamsou/Shared/Components/loading_component.dart';
import 'package:chamsou/Shared/Components/error_component.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyReservationsScreen extends ConsumerStatefulWidget {
  const MyReservationsScreen({super.key});

  @override
  ConsumerState<MyReservationsScreen> createState() =>
      _MyReservationsScreenState();
}

class _MyReservationsScreenState extends ConsumerState<MyReservationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<ReservationWithDetails> _getActive(List<ReservationWithDetails> all) =>
      all
          .where(
            (r) =>
                r.reservation.status == ReservationStatus.pending ||
                r.reservation.status == ReservationStatus.confirmed,
          )
          .toList();

  List<ReservationWithDetails> _getCompleted(
          List<ReservationWithDetails> all) =>
      all
          .where((r) => r.reservation.status == ReservationStatus.completed)
          .toList();

  List<ReservationWithDetails> _getCancelled(
          List<ReservationWithDetails> all) =>
      all
          .where((r) => r.reservation.status == ReservationStatus.cancelled)
          .toList();

  @override
  Widget build(BuildContext context) {
    final reservationsAsync = ref.watch(reservationsProvider);

    return Scaffold(
      backgroundColor: context.surface,
      appBar: AppBar(
        title: const Text('My Reservations'),
        backgroundColor: context.surface,
        automaticallyImplyLeading: false,
        bottom: reservationsAsync.maybeWhen(
          data: (all) => TabBar(
            controller: _tabController,
            tabs: [
              _buildTab('Active', _getActive(all).length),
              _buildTab('Completed', _getCompleted(all).length),
              _buildTab('Cancelled', _getCancelled(all).length),
            ],
          ),
          orElse: () => TabBar(
            controller: _tabController,
            tabs: [
              _buildTab('Active', 0),
              _buildTab('Completed', 0),
              _buildTab('Cancelled', 0),
            ],
          ),
        ),
      ),
      body: reservationsAsync.when(
        loading: () =>
            const LoadingComponent(message: 'Loading reservations...'),
        error: (error, _) => ErrorComponent(
          error: error.toString(),
          onRetry: () => ref.invalidate(reservationsProvider),
        ),
        data: (all) => TabBarView(
          controller: _tabController,
          children: [
            _buildList(_getActive(all)),
            _buildList(_getCompleted(all)),
            _buildList(_getCancelled(all)),
          ],
        ),
      ),
    );
  }

  Tab _buildTab(String label, int count) {
    return Tab(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: context.labelMedium!.copyWith(fontSize: 12.5.sp)),
          if (count > 0) ...[
            SizedBox(width: AppSpacing.xs),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.xs,
                vertical: 1,
              ),
              decoration: BoxDecoration(
                color: context.primaryContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              ),
              child: Text(
                '$count',
                style: context.labelSmall?.copyWith(
                  color: context.onPrimaryContainer,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildList(List<ReservationWithDetails> items) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.event_busy_rounded,
              size: 72,
              color: context.onSurfaceVariant,
            ),
            AppSpacing.gapMD,
            Text(
              'No reservations here',
              style: context.titleMedium
                  ?.copyWith(color: context.onSurfaceVariant),
            ),
            AppSpacing.gapSM,
            Text(
              'Your reservations will appear here',
              style: context.bodyMedium
                  ?.copyWith(color: context.onSurfaceVariant),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.all(AppSpacing.screenMargin),
      itemCount: items.length,
      separatorBuilder: (_, _) => AppSpacing.gapMD,
      itemBuilder: (context, index) => ReservationCard(
        reservation: items[index],
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  ReservationDetailsScreen(reservation: items[index]),
            ),
          );
          ref.invalidate(reservationsProvider);
        },
      ),
    );
  }
}
