import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Features/properties/model/owner_model.dart';

abstract class AgencyPropertiesService {
  Future<List<Property>> fetchProperties(String agencyId);
  Future<void> createProperty(Map<String, dynamic> data);
  Future<void> updateProperty(String id, Map<String, dynamic> updates);
  Future<void> toggleActive(String id, bool isActive);
  Future<void> deleteProperty(String id);
  Future<List<Owner>> fetchOwners(String agencyId);
  Future<Owner> createOwner({
    required String agencyId,
    required String fullName,
    required String phone,
    String? email,
  });
}
