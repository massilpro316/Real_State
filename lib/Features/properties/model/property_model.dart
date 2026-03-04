import 'owner_model.dart';

enum TransactionType { rent, sell }

enum PricePeriod { monthly, yearly }

const List<String> propertyTypes = [
  'Villa',
  'Apartment',
  'Studio',
  'House',
  'Penthouse',
  'Office',
  'Shop',
  'Land',
  'Duplex',
  'Townhouse',
];

const List<String> amenitiesList = [
  'Air Conditioning',
  'Heating',
  'Swimming Pool',
  'Gym',
  'Parking',
  'Garden',
  'Balcony',
  'Elevator',
  'Security',
  'Furnished',
  'Pet Friendly',
  'WiFi',
  'TV',
  'Washer',
  'Dishwasher',
];

class Property {
  final String id;
  final String agencyId;
  final String? ownerId;
  final String title;
  final String? description;
  final String propertyType;
  final TransactionType transactionType;
  final int price;
  final int? previousPrice;
  final PricePeriod? pricePeriod; // non-null only when transactionType == rent
  final int bedrooms;
  final int bathrooms;
  final double area;
  final String country;
  final String city;
  final String? fullAddress;
  final List<String> amenities;
  final List<String> images;
  final bool isActive;
  final DateTime createdAt;

  // Populated only when fetched by agency (via owners join)
  final Owner? owner;

  Property({
    required this.id,
    required this.agencyId,
    this.ownerId,
    required this.title,
    this.description,
    required this.propertyType,
    required this.transactionType,
    required this.price,
    this.previousPrice,
    this.pricePeriod,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.country,
    required this.city,
    this.fullAddress,
    required this.amenities,
    required this.images,
    required this.isActive,
    required this.createdAt,
    this.owner,
  });

  factory Property.fromJson(Map<String, dynamic> json) {
    return Property(
      id: json['id'] as String,
      agencyId: json['agency_id'] as String,
      ownerId: json['owner_id'] as String?,
      title: json['title'] as String,
      description: json['description'] as String?,
      propertyType: json['property_type'] as String,
      transactionType: TransactionType.values.firstWhere(
        (e) => e.name == json['transaction_type'],
        orElse: () => TransactionType.sell,
      ),
      price: json['price'] as int,
      previousPrice: json['previous_price'] as int?,
      pricePeriod: json['price_period'] == null
          ? null
          : PricePeriod.values.firstWhere(
              (e) => e.name == json['price_period'],
              orElse: () => PricePeriod.monthly,
            ),
      bedrooms: json['bedrooms'] as int,
      bathrooms: json['bathrooms'] as int,
      area: (json['area'] as num).toDouble(),
      country: json['country'] as String,
      city: json['city'] as String,
      fullAddress: json['full_address'] as String?,
      amenities: List<String>.from(json['amenities'] as List? ?? []),
      images: List<String>.from(json['images'] as List? ?? []),
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
      owner: json['owners'] != null
          ? Owner.fromJson(json['owners'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'agency_id': agencyId,
        'owner_id': ownerId,
        'title': title,
        'description': description,
        'property_type': propertyType,
        'transaction_type': transactionType.name,
        'price': price,
        'previous_price': previousPrice,
        'price_period': pricePeriod?.name,
        'bedrooms': bedrooms,
        'bathrooms': bathrooms,
        'area': area,
        'country': country,
        'city': city,
        'full_address': fullAddress,
        'amenities': amenities,
        'images': images,
        'is_active': isActive,
      };

  Property copyWith({
    String? title,
    String? description,
    String? propertyType,
    TransactionType? transactionType,
    int? price,
    int? previousPrice,
    PricePeriod? pricePeriod,
    int? bedrooms,
    int? bathrooms,
    double? area,
    String? country,
    String? city,
    String? fullAddress,
    List<String>? amenities,
    List<String>? images,
    bool? isActive,
    String? ownerId,
    Owner? owner,
  }) {
    return Property(
      id: id,
      agencyId: agencyId,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      description: description ?? this.description,
      propertyType: propertyType ?? this.propertyType,
      transactionType: transactionType ?? this.transactionType,
      price: price ?? this.price,
      previousPrice: previousPrice ?? this.previousPrice,
      pricePeriod: pricePeriod ?? this.pricePeriod,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      area: area ?? this.area,
      country: country ?? this.country,
      city: city ?? this.city,
      fullAddress: fullAddress ?? this.fullAddress,
      amenities: amenities ?? this.amenities,
      images: images ?? this.images,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt,
      owner: owner ?? this.owner,
    );
  }
}
