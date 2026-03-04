import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';

/// Amenity input + chip list used in the Add and Edit property forms.
class AgencyAmenitiesField extends StatelessWidget {
  final TextEditingController controller;
  final List<String> amenities;
  final VoidCallback onAdd;
  final ValueChanged<String> onDelete;
  final InputDecoration Function(String?) inputDeco;

  const AgencyAmenitiesField({
    super.key,
    required this.controller,
    required this.amenities,
    required this.onAdd,
    required this.onDelete,
    required this.inputDeco,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: controller,
                decoration: inputDeco('e.g. Swimming Pool'),
                onFieldSubmitted: (_) => onAdd(),
              ),
            ),
            SizedBox(width: AppSpacing.sm),
            IconButton.filled(
              onPressed: onAdd,
              icon: const Icon(Icons.add_rounded),
            ),
          ],
        ),
        if (amenities.isNotEmpty) ...[
          AppSpacing.gapSM,
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: amenities
                .map((a) => Chip(
                      label: Text(a),
                      onDeleted: () => onDelete(a),
                    ))
                .toList(),
          ),
        ],
      ],
    );
  }
}
