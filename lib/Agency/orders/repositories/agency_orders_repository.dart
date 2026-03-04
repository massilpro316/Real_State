import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';
import 'package:chamsou/Agency/orders/services/agency_orders_service.dart';
import 'package:chamsou/Agency/orders/services/agency_orders_service_impl.dart';

class AgencyOrdersRepository {
  final AgencyOrdersService _service;

  AgencyOrdersRepository(this._service);

  Future<List<ReservationWithDetails>> getOrders(String agencyId) =>
      _service.fetchOrders(agencyId);

  Future<void> updateStatus(String orderId, ReservationStatus status) =>
      _service.updateStatus(orderId, status);
}

final agencyOrdersRepositoryProvider = Provider<AgencyOrdersRepository>((ref) {
  return AgencyOrdersRepository(AgencyOrdersServiceImpl());
});
