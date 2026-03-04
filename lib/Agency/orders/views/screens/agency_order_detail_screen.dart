import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';
import 'package:chamsou/Agency/orders/view_models/agency_orders_vm.dart';
import 'package:chamsou/Agency/orders/views/widgets/order_image_placeholder.dart';
import 'package:chamsou/Agency/orders/views/widgets/order_status_badge.dart';
import 'package:chamsou/Agency/orders/views/widgets/order_info_section.dart';

class AgencyOrderDetailScreen extends ConsumerStatefulWidget {
  const AgencyOrderDetailScreen({super.key, required this.detail});

  final ReservationWithDetails detail;

  @override
  ConsumerState<AgencyOrderDetailScreen> createState() =>
      _AgencyOrderDetailScreenState();
}

class _AgencyOrderDetailScreenState
    extends ConsumerState<AgencyOrderDetailScreen> {
  late ReservationWithDetails _detail;

  @override
  void initState() {
    super.initState();
    _detail = widget.detail;
  }

  Future<void> _updateStatus(ReservationStatus newStatus) async {
    await ref
        .read(agencyOrdersProvider.notifier)
        .updateStatus(_detail.reservation.id, newStatus);
    // Reflect optimistically in local state
    setState(() {
      _detail.reservation.status = newStatus;
    });
  }

  String get _priceLabel {
    final p = _detail.propertyPrice;
    return p >= 1000000
        ? '${(p / 1000000).toStringAsFixed(0)}M CFA'
        : '$p CFA';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.surface,
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screenMargin,
          0,
          AppSpacing.screenMargin,
          AppSpacing.screenMargin,
        ),
        child: _buildActions(context),
      ),
      body: CustomScrollView(
        slivers: [
          // ── Hero image app bar ─────────────────────────────
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: context.surface,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: _detail.propertyImage.isNotEmpty
                  ? Image.network(
                      _detail.propertyImage,
                      fit: BoxFit.cover,
                      errorBuilder: (_, err, _) => const OrderImagePlaceholder(),
                    )
                  : const OrderImagePlaceholder(),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.screenMargin),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Property title + status ──────────────
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          _detail.propertyTitle,
                          style: context.titleLarge,
                        ),
                      ),
                      SizedBox(width: AppSpacing.sm),
                      OrderStatusBadge(status: _detail.reservation.status),
                    ],
                  ),

                  AppSpacing.gapLG,

                  // ── Reservation info ─────────────────────
                  OrderInfoSection(
                    title: 'Reservation Info',
                    children: [
                      OrderInfoRow(
                        icon: Icons.location_on_outlined,
                        label: 'City',
                        value: _detail.propertyCity,
                      ),
                      OrderInfoRow(
                        icon: Icons.calendar_today_outlined,
                        label: 'Date',
                        value: _formatDate(_detail.reservation.requestedDate),
                      ),
                      OrderInfoRow(
                        icon: Icons.access_time_outlined,
                        label: 'Time',
                        value:
                            '${_detail.reservation.requestedTime.hour.toString().padLeft(2, '0')}:${_detail.reservation.requestedTime.minute.toString().padLeft(2, '0')}',
                      ),
                      OrderInfoRow(
                        icon: Icons.payments_outlined,
                        label: 'Price',
                        value: _priceLabel,
                        valueColor: context.primary,
                      ),
                    ],
                  ),

                  AppSpacing.gapMD,

                  // ── Client info ──────────────────────────
                  OrderInfoSection(
                    title: 'Client',
                    children: [
                      Padding(
                        padding: EdgeInsets.all(AppSpacing.md),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundImage: _detail.clientAvatar != null
                                  ? NetworkImage(_detail.clientAvatar!)
                                  : null,
                              backgroundColor: context.primaryContainer,
                              child: _detail.clientAvatar == null
                                  ? Icon(Icons.person,
                                      color: context.onPrimaryContainer)
                                  : null,
                            ),
                            SizedBox(width: AppSpacing.md),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(_detail.clientName,
                                    style: context.titleSmall),
                                AppSpacing.gapXS,
                                Text(
                                  _detail.clientPhone,
                                  style: context.bodySmall?.copyWith(
                                    color: context.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  if (_detail.reservation.clientMessage != null &&
                      _detail.reservation.clientMessage!.isNotEmpty) ...[
                    AppSpacing.gapMD,
                    OrderInfoSection(
                      title: 'Client Message',
                      children: [
                        Padding(
                          padding: EdgeInsets.all(AppSpacing.md),
                          child: Text(
                            _detail.reservation.clientMessage!,
                            style: context.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ],

                  AppSpacing.gapXXL,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    switch (_detail.reservation.status) {
      case ReservationStatus.pending:
        return Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => _updateStatus(ReservationStatus.confirmed),
                icon: const Icon(Icons.check_rounded),
                label: const Text('Confirm'),
              ),
            ),
            SizedBox(width: AppSpacing.sm),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _updateStatus(ReservationStatus.cancelled),
                icon: Icon(Icons.close_rounded, color: context.error),
                label: Text('Cancel',
                    style: TextStyle(color: context.error)),
                style: OutlinedButton.styleFrom(
                    side: BorderSide(color: context.error)),
              ),
            ),
          ],
        );
      case ReservationStatus.confirmed:
        return Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => _updateStatus(ReservationStatus.completed),
                icon: const Icon(Icons.done_all_rounded),
                label: const Text('Mark Completed'),
              ),
            ),
            SizedBox(width: AppSpacing.sm),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _updateStatus(ReservationStatus.cancelled),
                icon: Icon(Icons.close_rounded, color: context.error),
                label: Text('Cancel',
                    style: TextStyle(color: context.error)),
                style: OutlinedButton.styleFrom(
                    side: BorderSide(color: context.error)),
              ),
            ),
          ],
        );
      case ReservationStatus.completed:
      case ReservationStatus.cancelled:
        return Center(
          child: OrderStatusBadge(status: _detail.reservation.status, large: true),
        );
    }
  }

  String _formatDate(DateTime d) {
    const m = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${d.day} ${m[d.month - 1]} ${d.year}';
  }
}
