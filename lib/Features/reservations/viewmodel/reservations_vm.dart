import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Features/profile/model/user_model.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';

// Select string: joins properties, client profile and agency profile
const _joinQuery = '''
  *,
  properties (id, title, city, images, price),
  client:profiles!client_id (id, name, phone, avatar_url),
  agency:profiles!agency_id (id, name)
''';

class ReservationsNotifier
    extends AsyncNotifier<List<ReservationWithDetails>> {
  @override
  Future<List<ReservationWithDetails>> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null) return [];
    final role = await ref.watch(userRoleProvider.future);

    final List data;
    if (role == UserRole.agency) {
      data = await SupabaseConfig.client
          .from('reservations')
          .select(_joinQuery)
          .eq('agency_id', user.id)
          .order('created_at', ascending: false);
    } else {
      data = await SupabaseConfig.client
          .from('reservations')
          .select(_joinQuery)
          .eq('client_id', user.id)
          .order('created_at', ascending: false);
    }

    return data
        .map((e) => ReservationWithDetails.fromJson(e))
        .toList();
  }

  Future<void> create({
    required String propertyId,
    required String agencyId,
    required DateTime date,
    required TimeOfDay time,
    String? message,
  }) async {
    final clientId = SupabaseConfig.client.auth.currentUser!.id;
    await SupabaseConfig.client.from('reservations').insert({
      'property_id': propertyId,
      'client_id': clientId,
      'agency_id': agencyId,
      'requested_date': date.toIso8601String().split('T').first,
      'requested_time':
          '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:00',
      'client_message': message,
    });
    ref.invalidateSelf();
  }

  Future<void> updateStatus(
      String reservationId, ReservationStatus status) async {
    await SupabaseConfig.client
        .from('reservations')
        .update({'status': status.name})
        .eq('id', reservationId);
    ref.invalidateSelf();
  }
}

final reservationsProvider =
    AsyncNotifierProvider<ReservationsNotifier, List<ReservationWithDetails>>(
  ReservationsNotifier.new,
);
