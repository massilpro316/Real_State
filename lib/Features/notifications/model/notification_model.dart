enum NotificationType {
  newListing,
  priceChange,
  viewingConfirmation,
  agentReply,
}

class AppNotification {
  final String id;
  final String title;
  final String body;
  final NotificationType type;
  final DateTime dateTime;
  bool isRead;
  final String? propertyId;
  final String? reservationId;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.dateTime,
    this.isRead = false,
    this.propertyId,
    this.reservationId,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      type: _typeFromString(json['type'] as String),
      dateTime: DateTime.parse(json['created_at'] as String),
      isRead: json['is_read'] as bool? ?? false,
      propertyId: json['property_id'] as String?,
      reservationId: json['reservation_id'] as String?,
    );
  }

  static NotificationType _typeFromString(String s) {
    switch (s) {
      case 'new_listing':
        return NotificationType.newListing;
      case 'price_change':
        return NotificationType.priceChange;
      case 'viewing_confirmation':
        return NotificationType.viewingConfirmation;
      case 'agent_reply':
        return NotificationType.agentReply;
      default:
        return NotificationType.newListing;
    }
  }

  AppNotification copyWith({bool? isRead}) {
    return AppNotification(
      id: id,
      title: title,
      body: body,
      type: type,
      dateTime: dateTime,
      isRead: isRead ?? this.isRead,
      propertyId: propertyId,
      reservationId: reservationId,
    );
  }
}
