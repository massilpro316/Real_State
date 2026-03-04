import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';
import 'agency_orders_service.dart';

const _joinQuery = '''
  *,
  properties (id, title, city, images, price),
  client:profiles!client_id (id, name, phone, avatar_url),
  agency:profiles!agency_id (id, name)
''';

class AgencyOrdersServiceImpl implements AgencyOrdersService {
  @override
  Future<List<ReservationWithDetails>> fetchOrders(String agencyId) async {
    final data = await SupabaseConfig.client
        .from('reservations')
        .select(_joinQuery)
        .eq('agency_id', agencyId)
        .order('created_at', ascending: false);
    return (data as List)
        .map((e) => ReservationWithDetails.fromJson(e))
        .toList();
  }

  @override
  Future<void> updateStatus(String orderId, ReservationStatus status) async {
    await SupabaseConfig.client
        .from('reservations')
        .update({'status': status.name})
        .eq('id', orderId);
  }
}
