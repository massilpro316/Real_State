import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Agency/clients/view_models/agency_clients_vm.dart';
import 'package:chamsou/Agency/clients/views/widgets/agency_user_card.dart';
import 'package:chamsou/Agency/clients/views/screens/agency_user_detail_screen.dart';

class AgencyUsersScreen extends ConsumerWidget {
  const AgencyUsersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clients = ref.watch(agencyClientsProvider);

    return Scaffold(
      backgroundColor: context.surface,
      appBar: AppBar(
        title: const Text('Clients'),
        backgroundColor: context.surface,
        automaticallyImplyLeading: false,
      ),
      body: clients.isEmpty
          ? _EmptyClients()
          : ListView.separated(
              padding: EdgeInsets.all(AppSpacing.screenMargin),
              itemCount: clients.length,
              separatorBuilder: (_, _) => SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final client = clients[index];
                return AgencyUserCard(
                  name: client.name,
                  phone: client.phone,
                  avatarUrl: client.avatarUrl,
                  reservationCount: client.reservationCount,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AgencyUserDetailScreen(
                        clientName: client.name,
                        clientPhone: client.phone,
                        clientAvatarUrl: client.avatarUrl,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _EmptyClients extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.people_outline_rounded,
            size: 48,
            color: context.onSurfaceVariant,
          ),
          AppSpacing.gapMD,
          Text(
            'No clients yet',
            style: context.bodyLarge?.copyWith(color: context.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
