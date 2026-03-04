import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Features/properties/model/owner_model.dart';
import 'package:chamsou/Agency/properties/services/agency_properties_service.dart';
import 'package:chamsou/Agency/properties/services/agency_properties_service_impl.dart';

class AgencyPropertiesRepository {
  final AgencyPropertiesService _service;

  AgencyPropertiesRepository(this._service);

  Future<List<Property>> getProperties(String agencyId) =>
      _service.fetchProperties(agencyId);

  Future<void> createProperty(Map<String, dynamic> data) =>
      _service.createProperty(data);

  Future<void> updateProperty(String id, Map<String, dynamic> updates) =>
      _service.updateProperty(id, updates);

  Future<void> toggleActive(String id, bool isActive) =>
      _service.toggleActive(id, isActive);

  Future<void> deleteProperty(String id) => _service.deleteProperty(id);

  Future<List<Owner>> getOwners(String agencyId) =>
      _service.fetchOwners(agencyId);

  Future<Owner> createOwner({
    required String agencyId,
    required String fullName,
    required String phone,
    String? email,
  }) =>
      _service.createOwner(
        agencyId: agencyId,
        fullName: fullName,
        phone: phone,
        email: email,
      );
}

final agencyPropertiesRepositoryProvider =
    Provider<AgencyPropertiesRepository>((ref) {
  return AgencyPropertiesRepository(AgencyPropertiesServiceImpl());
});
