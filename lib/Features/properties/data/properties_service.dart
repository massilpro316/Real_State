import 'package:chamsou/Features/properties/model/owner_model.dart';

abstract class PropertiesService {
  Future<List<Owner>> fetchOwnersForAgency(String agencyId);

  Future<Owner> createOwner({
    required String agencyId,
    required String fullName,
    required String phone,
    String? email,
  });

  Future<void> updateOwner(
    String ownerId, {
    String? fullName,
    String? phone,
    String? email,
  });
}
