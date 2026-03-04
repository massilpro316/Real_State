import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_formatting.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';
import 'package:chamsou/Features/reservations/presentation/screens/widgets/reservation_header.dart';
import 'package:chamsou/Features/reservations/presentation/screens/widgets/reservation_detail_row.dart';

class ReservationDetailsScreen extends StatefulWidget {
  final ReservationWithDetails reservation;

  const ReservationDetailsScreen({super.key, required this.reservation});

  @override
  State<ReservationDetailsScreen> createState() =>
      _ReservationDetailsScreenState();
}

class _ReservationDetailsScreenState extends State<ReservationDetailsScreen> {
  late ReservationWithDetails _r;

  @override
  void initState() {
    super.initState();
    _r = widget.reservation;
  }

  bool get _isActive =>
      _r.reservation.status == ReservationStatus.pending ||
      _r.reservation.status == ReservationStatus.confirmed;

  void _cancelReservation() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        icon: Icon(Icons.warning_amber_rounded, color: context.error, size: 32),
        title: const Text('Cancel Reservation'),
        content: Text(
          'Are you sure you want to cancel your reservation for "${_r.propertyTitle}"?',
        ),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Keep it'),
          ),
          SizedBox(height: 12.h),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: context.error,
              foregroundColor: context.onError,
            ),
            onPressed: () {
              setState(() => _r.reservation.status = ReservationStatus.cancelled);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Reservation cancelled'),
                  backgroundColor: context.inverseSurface,
                ),
              );
            },
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );
  }

  // No local formatting methods needed - using context extension

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.surface,
      body: CustomScrollView(
        slivers: [
          // ── Hero SliverAppBar ─────────────────────────────────
          SliverAppBar(
            expandedHeight: 280.h,
            pinned: true,
            backgroundColor: context.surfaceContainerHigh,
            foregroundColor: context.onSurface,
            surfaceTintColor: context.surfaceTint,
            leading: Padding(
              padding: EdgeInsets.all(AppSpacing.sm),
              child: CircleAvatar(
                backgroundColor: context.surface.withValues(alpha: 0.9),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.parallax,
              background: ReservationHeader(
                propertyImage: _r.propertyImage,
                status: _r.reservation.status,
              ),
            ),
          ),

          // ── Page content ──────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.screenMargin),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Property title + price ────────────────────
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          _r.propertyTitle,
                          style: context.headlineSmall,
                        ),
                      ),
                      SizedBox(width: AppSpacing.sm),
                      Text(
                        context.formatPrice(_r.propertyPrice),
                        style: context.titleMedium?.copyWith(
                          color: context.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  AppSpacing.gapXS,

                  // ── Address ───────────────────────────────────
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: context.onSurfaceVariant,
                      ),
                      SizedBox(width: AppSpacing.xs),
                      Text(
                        _r.propertyCity,
                        style: context.bodyMedium?.copyWith(
                          color: context.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),

                  AppSpacing.gapLG,

                  // ── Appointment section label ─────────────────
                  Text(
                    'APPOINTMENT DETAILS',
                    style: context.labelSmall?.copyWith(
                      color: context.onSurfaceVariant,
                      letterSpacing: 1.2,
                    ),
                  ),

                  AppSpacing.gapSM,

                  // ── Detail rows ───────────────────────────────
                  Container(
                    decoration: BoxDecoration(
                      color: context.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
                    ),
                    child: Column(
                      children: [
                        ReservationDetailRow(
                          icon: Icons.calendar_today_rounded,
                          label: 'Date requested',
                          value: context.formatDate(_r.reservation.requestedDate),
                        ),
                        Divider(
                          height: 1,
                          color: context.outlineVariant,
                          indent: AppSpacing.md + 40.r,
                        ),
                        ReservationDetailRow(
                          icon: Icons.access_time_rounded,
                          label: 'Time requested',
                          value: context.formatTime(_r.reservation.requestedTime),
                        ),
                        Divider(
                          height: 1,
                          color: context.outlineVariant,
                          indent: AppSpacing.md + 40.r,
                        ),

                        Divider(
                          height: 1,
                          color: context.outlineVariant,
                          indent: AppSpacing.md + 40.r,
                        ),
                        ReservationDetailRow(
                          icon: Icons.tag_rounded,
                          label: 'Reference',
                          value: '#REF-${_r.reservation.id.substring(0, 8).toUpperCase()}',
                        ),
                      ],
                    ),
                  ),

                  AppSpacing.gapXXL,

                  // ── Cancel button (Active only) ───────────────
                  if (_isActive) ...[
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _cancelReservation,
                        icon: Icon(
                          Icons.cancel_outlined,
                          color: context.error,
                          size: 20,
                        ),
                        label: Text(
                          'Cancel Reservation',
                          style: context.labelLarge?.copyWith(
                            color: context.error,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: context.error),
                          padding: EdgeInsets.symmetric(
                            vertical: AppSpacing.md12,
                          ),
                          minimumSize: Size(
                            double.infinity,
                            AppSpacing.touchTarget,
                          ),
                        ),
                      ),
                    ),
                    AppSpacing.gapMD,
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
