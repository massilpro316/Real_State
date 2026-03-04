import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Agency/orders/view_models/agency_orders_vm.dart';

class AgencyClient {
  final String name;
  final String phone;
  final String avatarUrl;
  final int reservationCount;

  const AgencyClient({
    required this.name,
    required this.phone,
    required this.avatarUrl,
    required this.reservationCount,
  });
}

final agencyClientsProvider = Provider<List<AgencyClient>>((ref) {
  final reservations = ref.watch(agencyOrdersProvider).value ?? [];
  final Map<String, AgencyClient> clientMap = {};
  for (final r in reservations) {
    final existing = clientMap[r.clientName];
    if (existing != null) {
      clientMap[r.clientName] = AgencyClient(
        name: existing.name,
        phone: existing.phone,
        avatarUrl: existing.avatarUrl,
        reservationCount: existing.reservationCount + 1,
      );
    } else {
      clientMap[r.clientName] = AgencyClient(
        name: r.clientName,
        phone: r.clientPhone,
        avatarUrl: r.clientAvatar ?? '',
        reservationCount: 1,
      );
    }
  }
  return clientMap.values.toList();
});
