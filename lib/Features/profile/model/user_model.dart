enum UserRole { client, agency }

class UserProfile {
  final String id;
  final String name;
  final String email; // from auth.currentUser — not stored in profiles table
  final String? phone;
  final String? avatarUrl;
  final UserRole role;
  final String? bio;
  final bool isVerified;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatarUrl,
    required this.role,
    this.bio,
    this.isVerified = false,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json, {String email = ''}) {
    return UserProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      email: email,
      phone: json['phone'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      role: UserRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRole.client,
      ),
      bio: json['bio'] as String?,
      isVerified: json['is_verified'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'phone': phone,
        'avatar_url': avatarUrl,
        'bio': bio,
      };

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    String? avatarUrl,
    String? bio,
    bool? isVerified,
  }) {
    return UserProfile(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      role: role,
      bio: bio ?? this.bio,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}

class Review {
  final String id;
  final String reviewerId;
  final String agencyId;
  final String? propertyId;
  final String reservationId;
  final double rating;
  final String? comment;
  final DateTime createdAt;
  final String reviewerName;
  final String? reviewerAvatar;

  Review({
    required this.id,
    required this.reviewerId,
    required this.agencyId,
    this.propertyId,
    required this.reservationId,
    required this.rating,
    this.comment,
    required this.createdAt,
    required this.reviewerName,
    this.reviewerAvatar,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    final reviewer = json['reviewer'] as Map<String, dynamic>? ?? {};
    return Review(
      id: json['id'] as String,
      reviewerId: json['reviewer_id'] as String,
      agencyId: json['agency_id'] as String,
      propertyId: json['property_id'] as String?,
      reservationId: json['reservation_id'] as String,
      rating: (json['rating'] as num).toDouble(),
      comment: json['comment'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      reviewerName: reviewer['name'] as String? ?? '',
      reviewerAvatar: reviewer['avatar_url'] as String?,
    );
  }
}
