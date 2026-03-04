import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';
import 'package:chamsou/Agency/properties/repositories/agency_properties_repository.dart';

class AgencyPropertiesNotifier extends AsyncNotifier<List<Property>> {
  @override
  Future<List<Property>> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null) return [];
    final repo = ref.read(agencyPropertiesRepositoryProvider);
    return repo.getProperties(user.id);
  }

  Future<void> createProperty(Map<String, dynamic> data) async {
    final repo = ref.read(agencyPropertiesRepositoryProvider);
    await repo.createProperty(data);
    ref.invalidateSelf();
  }

  Future<void> updateProperty(String id, Map<String, dynamic> updates) async {
    final repo = ref.read(agencyPropertiesRepositoryProvider);
    await repo.updateProperty(id, updates);
    ref.invalidateSelf();
  }

  Future<void> toggleActive(String id, bool isActive) async {
    final repo = ref.read(agencyPropertiesRepositoryProvider);
    await repo.toggleActive(id, isActive);
    ref.invalidateSelf();
  }

  Future<void> deleteProperty(String id) async {
    final repo = ref.read(agencyPropertiesRepositoryProvider);
    await repo.deleteProperty(id);
    ref.invalidateSelf();
  }
}

final agencyPropertiesProvider =
    AsyncNotifierProvider<AgencyPropertiesNotifier, List<Property>>(
  AgencyPropertiesNotifier.new,
);
