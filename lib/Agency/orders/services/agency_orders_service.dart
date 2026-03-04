import 'package:chamsou/Features/reservations/model/reservation_model.dart';

abstract class AgencyOrdersService {
  Future<List<ReservationWithDetails>> fetchOrders(String agencyId);
  Future<void> updateStatus(String orderId, ReservationStatus status);
}
