import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Features/profile/model/user_model.dart';

class ReviewsNotifier extends AsyncNotifier<List<Review>> {
  @override
  Future<List<Review>> build() async => [];

  /// Fetch reviews for a given agency (used on agency profile screen)
  Future<List<Review>> fetchForAgency(String agencyId) async {
    final data = await SupabaseConfig.client
        .from('reviews')
        .select('*, reviewer:profiles!reviewer_id (name, avatar_url)')
        .eq('agency_id', agencyId)
        .order('created_at', ascending: false);
    return data.map((e) => Review.fromJson(e)).toList();
  }

  /// Submit a review — only allowed when reservation is completed
  Future<void> submitReview({
    required String reservationId,
    required String agencyId,
    required String? propertyId,
    required double rating,
    String? comment,
  }) async {
    // Guard: verify reservation is completed before inserting
    final res = await SupabaseConfig.client
        .from('reservations')
        .select('status, client_id')
        .eq('id', reservationId)
        .single();

    final currentUserId = SupabaseConfig.client.auth.currentUser!.id;
    if (res['status'] != 'completed' || res['client_id'] != currentUserId) {
      throw Exception('Review can only be submitted for your completed reservations.');
    }

    await SupabaseConfig.client.from('reviews').insert({
      'reviewer_id': currentUserId,
      'agency_id': agencyId,
      'property_id': propertyId,
      'reservation_id': reservationId,
      'rating': rating,
      'comment': comment,
    });
    ref.invalidateSelf();
  }
}

final reviewsProvider =
    AsyncNotifierProvider<ReviewsNotifier, List<Review>>(ReviewsNotifier.new);
