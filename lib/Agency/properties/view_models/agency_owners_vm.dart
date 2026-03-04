import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Features/properties/model/owner_model.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';
import 'package:chamsou/Agency/properties/repositories/agency_properties_repository.dart';

class AgencyOwnersNotifier extends AsyncNotifier<List<Owner>> {
  @override
  Future<List<Owner>> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null) return [];
    final repo = ref.read(agencyPropertiesRepositoryProvider);
    return repo.getOwners(user.id);
  }

  Future<Owner> addOwner({
    required String fullName,
    required String phone,
    String? email,
  }) async {
    final user = ref.read(currentUserProvider);
    if (user == null) throw Exception('Not authenticated');
    final repo = ref.read(agencyPropertiesRepositoryProvider);
    final owner = await repo.createOwner(
      agencyId: user.id,
      fullName: fullName,
      phone: phone,
      email: email,
    );
    ref.invalidateSelf();
    return owner;
  }
}

final agencyOwnersProvider =
    AsyncNotifierProvider<AgencyOwnersNotifier, List<Owner>>(
  AgencyOwnersNotifier.new,
);
