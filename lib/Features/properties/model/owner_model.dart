class Owner {
  final String id;
  final String agencyId;
  final String fullName;
  final String phone;
  final String? email;
  final DateTime createdAt;

  Owner({
    required this.id,
    required this.agencyId,
    required this.fullName,
    required this.phone,
    this.email,
    required this.createdAt,
  });

  factory Owner.fromJson(Map<String, dynamic> json) {
    return Owner(
      id: json['id'] as String,
      agencyId: json['agency_id'] as String,
      fullName: json['full_name'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'agency_id': agencyId,
        'full_name': fullName,
        'phone': phone,
        'email': email,
      };
}
