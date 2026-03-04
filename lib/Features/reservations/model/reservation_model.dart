import 'package:flutter/material.dart';

enum ReservationStatus { pending, confirmed, completed, cancelled }

// ── Lean DB entity ──────────────────────────────────────────────────────────
class Reservation {
  final String id;
  final String propertyId;
  final String clientId;
  final String agencyId;
  final DateTime requestedDate;
  final TimeOfDay requestedTime;
  final String? clientMessage;
  ReservationStatus status;
  final DateTime createdAt;

  Reservation({
    required this.id,
    required this.propertyId,
    required this.clientId,
    required this.agencyId,
    required this.requestedDate,
    required this.requestedTime,
    this.clientMessage,
    required this.status,
    required this.createdAt,
  });

  factory Reservation.fromJson(Map<String, dynamic> json) {
    final timeParts = (json['requested_time'] as String).split(':');
    return Reservation(
      id: json['id'] as String,
      propertyId: json['property_id'] as String,
      clientId: json['client_id'] as String,
      agencyId: json['agency_id'] as String,
      requestedDate: DateTime.parse(json['requested_date'] as String),
      requestedTime: TimeOfDay(
        hour: int.parse(timeParts[0]),
        minute: int.parse(timeParts[1]),
      ),
      clientMessage: json['client_message'] as String?,
      status: ReservationStatus.values.firstWhere(
        (s) => s.name == json['status'],
        orElse: () => ReservationStatus.pending,
      ),
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}

// ── Rich UI DTO — assembled from join response ──────────────────────────────
class ReservationWithDetails {
  final Reservation reservation;
  final String propertyTitle;
  final String propertyCity;
  final String propertyImage;
  final int propertyPrice;
  final String agencyName;
  final String clientName;
  final String clientPhone;
  final String? clientAvatar;

  ReservationWithDetails({
    required this.reservation,
    required this.propertyTitle,
    required this.propertyCity,
    required this.propertyImage,
    required this.propertyPrice,
    required this.agencyName,
    required this.clientName,
    required this.clientPhone,
    this.clientAvatar,
  });

  /// Builds from a Supabase join response that includes:
  /// properties(*), client:profiles!client_id(*), agency:profiles!agency_id(name)
  factory ReservationWithDetails.fromJson(Map<String, dynamic> json) {
    final timeParts = (json['requested_time'] as String).split(':');

    final reservation = Reservation(
      id: json['id'] as String,
      propertyId: json['property_id'] as String,
      clientId: json['client_id'] as String,
      agencyId: json['agency_id'] as String,
      requestedDate: DateTime.parse(json['requested_date'] as String),
      requestedTime: TimeOfDay(
        hour: int.parse(timeParts[0]),
        minute: int.parse(timeParts[1]),
      ),
      clientMessage: json['client_message'] as String?,
      status: ReservationStatus.values.firstWhere(
        (s) => s.name == json['status'],
        orElse: () => ReservationStatus.pending,
      ),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

    final property = json['properties'] as Map<String, dynamic>? ?? {};
    final images = List<String>.from(property['images'] as List? ?? []);
    final client = json['client'] as Map<String, dynamic>? ?? {};
    final agency = json['agency'] as Map<String, dynamic>? ?? {};

    return ReservationWithDetails(
      reservation: reservation,
      propertyTitle: property['title'] as String? ?? '',
      propertyCity: property['city'] as String? ?? '',
      propertyImage: images.isNotEmpty ? images.first : '',
      propertyPrice: property['price'] as int? ?? 0,
      agencyName: agency['name'] as String? ?? '',
      clientName: client['name'] as String? ?? '',
      clientPhone: client['phone'] as String? ?? '',
      clientAvatar: client['avatar_url'] as String?,
    );
  }
}
