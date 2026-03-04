import 'package:flutter/material.dart';
import 'package:chamsou/Features/notifications/model/notification_model.dart';
import 'package:chamsou/Features/profile/model/user_model.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';

// ── Amenities list for filter panel ───────────────────────────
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

// ── Mock properties ────────────────────────────────────────────
final List<Property> mockProperties = [
  Property(
    id: 'mock-prop-1',
    agencyId: 'mock-agency-1',
    title: 'Villa Prestige – Cocody Riviera',
    description:
        'Splendide villa moderne dans la résidence sécurisée de Riviera. '
        'Grand salon lumineux, cuisine équipée, 4 chambres en suite et '
        'piscine privée. Idéale pour famille expatriée.',
    propertyType: 'Villa',
    transactionType: TransactionType.rent,
    price: 1200000,
    previousPrice: 1500000,
    pricePeriod: PricePeriod.monthly,
    bedrooms: 4,
    bathrooms: 3,
    area: 320.0,
    country: 'Côte d\'Ivoire',
    city: 'Abidjan',
    fullAddress: 'Riviera 3, Cocody, Abidjan',
    amenities: ['Swimming Pool', 'Security', 'Air Conditioning', 'Parking', 'Garden'],
    images: [
      'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800',
      'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800',
      'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
    ],
    isActive: true,
    createdAt: DateTime(2025, 1, 15),
  ),
  Property(
    id: 'mock-prop-2',
    agencyId: 'mock-agency-1',
    title: 'Appartement Haut Standing – Plateau',
    description:
        'Appartement de standing au cœur du Plateau business district. '
        'Vue panoramique sur la lagune, finitions haut de gamme, '
        'sécurité 24h/24 avec gardien.',
    propertyType: 'Apartment',
    transactionType: TransactionType.rent,
    price: 750000,
    pricePeriod: PricePeriod.monthly,
    bedrooms: 3,
    bathrooms: 2,
    area: 145.0,
    country: 'Côte d\'Ivoire',
    city: 'Abidjan',
    fullAddress: 'Avenue Terrasson de Fougères, Plateau, Abidjan',
    amenities: ['Security', 'Elevator', 'Air Conditioning', 'WiFi', 'Balcony'],
    images: [
      'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800',
      'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
    ],
    isActive: true,
    createdAt: DateTime(2025, 2, 3),
  ),
  Property(
    id: 'mock-prop-3',
    agencyId: 'mock-agency-2',
    title: 'Villa Moderne à Vendre – Bingerville',
    description:
        'Belle villa sur grand terrain arboré à Bingerville. '
        'Architecture contemporaine, double garage, jardin paysagé. '
        'Quartier calme et résidentiel.',
    propertyType: 'Villa',
    transactionType: TransactionType.sell,
    price: 185000000,
    bedrooms: 5,
    bathrooms: 4,
    area: 450.0,
    country: 'Côte d\'Ivoire',
    city: 'Bingerville',
    fullAddress: 'Cité Palm Beach, Bingerville',
    amenities: ['Garden', 'Parking', 'Security', 'Swimming Pool'],
    images: [
      'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800',
      'https://images.unsplash.com/photo-1580587771525-78b9dba3b914?w=800',
      'https://images.unsplash.com/photo-1583608205776-bfd35f0d9f83?w=800',
    ],
    isActive: true,
    createdAt: DateTime(2025, 1, 28),
  ),
  Property(
    id: 'mock-prop-4',
    agencyId: 'mock-agency-1',
    title: 'Studio Meublé – Marcory Zone 4',
    description:
        'Studio entièrement meublé idéal pour étudiant ou professionnel. '
        'Cuisine équipée, internet inclus, proche du centre commercial.',
    propertyType: 'Studio',
    transactionType: TransactionType.rent,
    price: 180000,
    pricePeriod: PricePeriod.monthly,
    bedrooms: 0,
    bathrooms: 1,
    area: 35.0,
    country: 'Côte d\'Ivoire',
    city: 'Abidjan',
    fullAddress: 'Zone 4, Marcory, Abidjan',
    amenities: ['Furnished', 'WiFi', 'Air Conditioning'],
    images: [
      'https://images.unsplash.com/photo-1555435118-95499e8a7c5c?w=800',
      'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
    ],
    isActive: true,
    createdAt: DateTime(2025, 3, 10),
  ),
  Property(
    id: 'mock-prop-5',
    agencyId: 'mock-agency-2',
    title: 'Appartement F3 – Yopougon',
    description:
        'Bel appartement F3 dans résidence clôturée. Deux chambres confortables, '
        'salon spacieux, cuisine ouverte. Proche des transports en commun.',
    propertyType: 'Apartment',
    transactionType: TransactionType.rent,
    price: 280000,
    pricePeriod: PricePeriod.monthly,
    bedrooms: 2,
    bathrooms: 1,
    area: 80.0,
    country: 'Côte d\'Ivoire',
    city: 'Abidjan',
    fullAddress: 'Selmer, Yopougon, Abidjan',
    amenities: ['Security', 'Parking', 'Balcony'],
    images: [
      'https://images.unsplash.com/photo-1574362848149-11496d93a7c7?w=800',
    ],
    isActive: true,
    createdAt: DateTime(2025, 2, 20),
  ),
  Property(
    id: 'mock-prop-6',
    agencyId: 'mock-agency-1',
    title: 'Penthouse Luxe – Les 2 Plateaux',
    description:
        'Exceptionnel penthouse au 8ème étage avec terrasse panoramique '
        'sur la ville. Cuisine équipée haut de gamme, dressing, '
        'ascenseur privatif. Le summum du confort à Abidjan.',
    propertyType: 'Penthouse',
    transactionType: TransactionType.sell,
    price: 320000000,
    previousPrice: 350000000,
    bedrooms: 4,
    bathrooms: 3,
    area: 280.0,
    country: 'Côte d\'Ivoire',
    city: 'Abidjan',
    fullAddress: 'Les 2 Plateaux Vallons, Cocody, Abidjan',
    amenities: ['Air Conditioning', 'Elevator', 'Security', 'Gym', 'Balcony', 'Furnished'],
    images: [
      'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800',
      'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800',
    ],
    isActive: true,
    createdAt: DateTime(2025, 1, 5),
  ),
];

// ── Mock reservations ──────────────────────────────────────────
final List<ReservationWithDetails> mockReservations = [
  ReservationWithDetails(
    reservation: Reservation(
      id: 'mock-res-1',
      propertyId: 'mock-prop-1',
      clientId: 'mock-user-1',
      agencyId: 'mock-agency-1',
      requestedDate: DateTime(2025, 6, 15),
      requestedTime: const TimeOfDay(hour: 14, minute: 0),
      clientMessage: 'Je souhaite visiter la villa le plus tôt possible.',
      status: ReservationStatus.confirmed,
      createdAt: DateTime(2025, 6, 10),
    ),
    propertyTitle: 'Villa Prestige – Cocody Riviera',
    propertyCity: 'Abidjan',
    propertyImage:
        'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800',
    propertyPrice: 1200000,
    agencyName: 'Chamsou Immobilier',
    clientName: 'Konan Koffi',
    clientPhone: '+225 07 58 23 41 90',
  ),
  ReservationWithDetails(
    reservation: Reservation(
      id: 'mock-res-2',
      propertyId: 'mock-prop-2',
      clientId: 'mock-user-1',
      agencyId: 'mock-agency-1',
      requestedDate: DateTime(2025, 5, 20),
      requestedTime: const TimeOfDay(hour: 10, minute: 30),
      status: ReservationStatus.completed,
      createdAt: DateTime(2025, 5, 15),
    ),
    propertyTitle: 'Appartement Haut Standing – Plateau',
    propertyCity: 'Abidjan',
    propertyImage:
        'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800',
    propertyPrice: 750000,
    agencyName: 'Chamsou Immobilier',
    clientName: 'Konan Koffi',
    clientPhone: '+225 07 58 23 41 90',
  ),
  ReservationWithDetails(
    reservation: Reservation(
      id: 'mock-res-3',
      propertyId: 'mock-prop-4',
      clientId: 'mock-user-1',
      agencyId: 'mock-agency-1',
      requestedDate: DateTime(2025, 4, 5),
      requestedTime: const TimeOfDay(hour: 9, minute: 0),
      status: ReservationStatus.cancelled,
      createdAt: DateTime(2025, 4, 1),
    ),
    propertyTitle: 'Studio Meublé – Marcory Zone 4',
    propertyCity: 'Abidjan',
    propertyImage:
        'https://images.unsplash.com/photo-1555435118-95499e8a7c5c?w=800',
    propertyPrice: 180000,
    agencyName: 'Chamsou Immobilier',
    clientName: 'Konan Koffi',
    clientPhone: '+225 07 58 23 41 90',
  ),
];

// ── Mock notifications ─────────────────────────────────────────
final List<AppNotification> mockNotifications = [
  AppNotification(
    id: 'notif-1',
    title: 'Nouvelle annonce disponible',
    body: 'Une villa à Cocody correspond à vos critères de recherche.',
    type: NotificationType.newListing,
    dateTime: DateTime.now().subtract(const Duration(minutes: 25)),
    propertyId: 'mock-prop-1',
  ),
  AppNotification(
    id: 'notif-2',
    title: 'Baisse de prix !',
    body: 'La Villa Prestige – Cocody Riviera a baissé de 300 000 CFA.',
    type: NotificationType.priceChange,
    dateTime: DateTime.now().subtract(const Duration(hours: 3)),
    propertyId: 'mock-prop-1',
  ),
  AppNotification(
    id: 'notif-3',
    title: 'Réservation confirmée',
    body: 'Votre visite de l\'Appartement Plateau est confirmée pour demain à 14h.',
    type: NotificationType.viewingConfirmation,
    dateTime: DateTime.now().subtract(const Duration(days: 1)),
    reservationId: 'mock-res-1',
    isRead: true,
  ),
  AppNotification(
    id: 'notif-4',
    title: 'Message de l\'agence',
    body: 'L\'agence Chamsou Immobilier a répondu à votre demande de renseignements.',
    type: NotificationType.agentReply,
    dateTime: DateTime.now().subtract(const Duration(days: 3)),
    isRead: true,
  ),
];

// ── Mock user ──────────────────────────────────────────────────
final UserProfile mockUser = UserProfile(
  id: 'mock-user-1',
  name: 'Konan Koffi',
  email: 'konan.koffi@gmail.com',
  phone: '+225 07 58 23 41 90',
  avatarUrl: null,
  role: UserRole.client,
  bio: 'À la recherche de mon prochain chez-moi à Abidjan.',
  isVerified: true,
);
