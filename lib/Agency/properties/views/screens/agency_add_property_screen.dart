import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Features/properties/model/owner_model.dart';
import 'package:chamsou/Agency/properties/view_models/agency_properties_vm.dart';
import 'package:chamsou/Agency/properties/view_models/agency_owners_vm.dart';
import 'package:chamsou/Agency/properties/views/widgets/agency_form_section_label.dart';
import 'package:chamsou/Agency/properties/views/widgets/agency_active_toggle.dart';
import 'package:chamsou/Agency/properties/views/widgets/agency_amenities_field.dart';

class AgencyAddPropertyScreen extends ConsumerStatefulWidget {
  const AgencyAddPropertyScreen({super.key});

  @override
  ConsumerState<AgencyAddPropertyScreen> createState() =>
      _AgencyAddPropertyScreenState();
}

class _AgencyAddPropertyScreenState
    extends ConsumerState<AgencyAddPropertyScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _bedroomsCtrl = TextEditingController(text: '0');
  final _bathroomsCtrl = TextEditingController(text: '0');
  final _areaCtrl = TextEditingController();
  final _countryCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _fullAddressCtrl = TextEditingController();
  final _amenityInputCtrl = TextEditingController();

  // State
  String _selectedType = propertyTypes.first;
  TransactionType _transactionType = TransactionType.sell;
  PricePeriod _pricePeriod = PricePeriod.monthly;
  bool _isActive = true;
  final List<String> _amenities = [];
  List<XFile> _pickedImages = [];
  Owner? _selectedOwner;
  bool _saving = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _priceCtrl.dispose();
    _bedroomsCtrl.dispose();
    _bathroomsCtrl.dispose();
    _areaCtrl.dispose();
    _countryCtrl.dispose();
    _cityCtrl.dispose();
    _fullAddressCtrl.dispose();
    _amenityInputCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    final picker = ImagePicker();
    final images = await picker.pickMultiImage(imageQuality: 80);
    if (images.isNotEmpty) {
      setState(() => _pickedImages = [..._pickedImages, ...images]);
    }
  }

  void _addAmenity() {
    final text = _amenityInputCtrl.text.trim();
    if (text.isEmpty || _amenities.contains(text)) return;
    setState(() => _amenities.add(text));
    _amenityInputCtrl.clear();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    try {
      final agencyId = SupabaseConfig.client.auth.currentUser!.id;

      // Upload images first
      final imageUrls = <String>[];
      for (final xfile in _pickedImages) {
        final bytes = await xfile.readAsBytes();
        final path =
            '$agencyId/${DateTime.now().millisecondsSinceEpoch}_${xfile.name}';
        await SupabaseConfig.client.storage
            .from('property-images')
            .uploadBinary(path, bytes);
        imageUrls.add(
          SupabaseConfig.client.storage
              .from('property-images')
              .getPublicUrl(path),
        );
      }

      await ref.read(agencyPropertiesProvider.notifier).createProperty({
        'agency_id': agencyId,
        'owner_id': _selectedOwner?.id,
        'title': _titleCtrl.text.trim(),
        'description': _descCtrl.text.trim().isEmpty
            ? null
            : _descCtrl.text.trim(),
        'property_type': _selectedType,
        'transaction_type': _transactionType.name,
        'price': int.parse(_priceCtrl.text.trim()),
        'price_period': _transactionType == TransactionType.rent
            ? _pricePeriod.name
            : null,
        'bedrooms': int.parse(_bedroomsCtrl.text),
        'bathrooms': int.parse(_bathroomsCtrl.text),
        'area': double.parse(_areaCtrl.text.trim()),
        'country': _countryCtrl.text.trim(),
        'city': _cityCtrl.text.trim(),
        'full_address': _fullAddressCtrl.text.trim().isEmpty
            ? null
            : _fullAddressCtrl.text.trim(),
        'amenities': _amenities,
        'images': imageUrls,
        'is_active': _isActive,
      });

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ownersAsync = ref.watch(agencyOwnersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Property'),
        backgroundColor: context.surface,
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(AppSpacing.screenMargin),
          children: [
            // ── Title ─────────────────────────────────────────────
            AgencyFormSectionLabel('Title'),
            TextFormField(
              controller: _titleCtrl,
              decoration: _inputDeco('e.g. Luxury Villa in Cocody'),
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),

            AppSpacing.gapMD,

            // ── Property Type ─────────────────────────────────────
            AgencyFormSectionLabel('Property Type'),
            DropdownButtonFormField<String>(
              initialValue: _selectedType,
              decoration: _inputDeco(null),
              items: propertyTypes
                  .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedType = v!),
            ),

            AppSpacing.gapMD,

            // ── Transaction Type ──────────────────────────────────
            AgencyFormSectionLabel('Transaction Type'),
            SegmentedButton<TransactionType>(
              segments: const [
                ButtonSegment(
                  value: TransactionType.sell,
                  label: Text('Sell'),
                  icon: Icon(Icons.sell_outlined),
                ),
                ButtonSegment(
                  value: TransactionType.rent,
                  label: Text('Rent'),
                  icon: Icon(Icons.key_outlined),
                ),
              ],
              selected: {_transactionType},
              onSelectionChanged: (s) =>
                  setState(() => _transactionType = s.first),
            ),

            AppSpacing.gapMD,

            // ── Price ─────────────────────────────────────────────
            AgencyFormSectionLabel('Price (CFA)'),
            TextFormField(
              controller: _priceCtrl,
              decoration: _inputDeco(
                'e.g. 75000000',
              ).copyWith(suffixText: 'CFA'),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: (v) {
                if (v == null || v.isEmpty) return 'Required';
                if (int.tryParse(v) == null || int.parse(v) <= 0) {
                  return 'Enter a valid price';
                }
                return null;
              },
            ),

            // Price Period (rent only)
            if (_transactionType == TransactionType.rent) ...[
              AppSpacing.gapMD,
              AgencyFormSectionLabel('Price Period'),
              SegmentedButton<PricePeriod>(
                segments: const [
                  ButtonSegment(
                    value: PricePeriod.monthly,
                    label: Text('Monthly'),
                  ),
                  ButtonSegment(
                    value: PricePeriod.yearly,
                    label: Text('Yearly'),
                  ),
                ],
                selected: {_pricePeriod},
                onSelectionChanged: (s) =>
                    setState(() => _pricePeriod = s.first),
              ),
            ],

            AppSpacing.gapMD,

            // ── Bedrooms / Bathrooms ──────────────────────────────
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AgencyFormSectionLabel('Bedrooms'),
                      TextFormField(
                        controller: _bedroomsCtrl,
                        decoration: _inputDeco('0'),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AgencyFormSectionLabel('Bathrooms'),
                      TextFormField(
                        controller: _bathroomsCtrl,
                        decoration: _inputDeco('0'),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            AppSpacing.gapMD,

            // ── Area ──────────────────────────────────────────────
            AgencyFormSectionLabel('Area (m²)'),
            TextFormField(
              controller: _areaCtrl,
              decoration: _inputDeco('e.g. 120.5').copyWith(suffixText: 'm²'),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Required';
                if (double.tryParse(v) == null) return 'Enter a valid number';
                return null;
              },
            ),

            AppSpacing.gapMD,

            // ── Country / City ────────────────────────────────────
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AgencyFormSectionLabel('Country'),
                      TextFormField(
                        controller: _countryCtrl,
                        decoration: _inputDeco('e.g. Côte d\'Ivoire'),
                        validator: (v) =>
                            v == null || v.isEmpty ? 'Required' : null,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AgencyFormSectionLabel('City'),
                      TextFormField(
                        controller: _cityCtrl,
                        decoration: _inputDeco('e.g. Abidjan'),
                        validator: (v) =>
                            v == null || v.isEmpty ? 'Required' : null,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            AppSpacing.gapMD,

            // ── Full Address ──────────────────────────────────────
            AgencyFormSectionLabel('Full Address (optional)'),
            TextFormField(
              controller: _fullAddressCtrl,
              decoration: _inputDeco('Street, neighbourhood…'),
            ),

            AppSpacing.gapMD,

            // ── Description ───────────────────────────────────────
            AgencyFormSectionLabel('Description (optional)'),
            TextFormField(
              controller: _descCtrl,
              decoration: _inputDeco('Describe the property…'),
              maxLines: 3,
            ),

            AppSpacing.gapMD,

            // ── Amenities ─────────────────────────────────────────
            AgencyFormSectionLabel('Amenities'),
            AgencyAmenitiesField(
              controller: _amenityInputCtrl,
              amenities: _amenities,
              onAdd: _addAmenity,
              onDelete: (a) => setState(() => _amenities.remove(a)),
              inputDeco: _inputDeco,
            ),

            AppSpacing.gapMD,

            // ── Images ────────────────────────────────────────────
            AgencyFormSectionLabel('Images'),
            OutlinedButton.icon(
              onPressed: _pickImages,
              icon: const Icon(Icons.add_photo_alternate_outlined),
              label: const Text('Pick Images'),
            ),
            if (_pickedImages.isNotEmpty) ...[
              AppSpacing.gapSM,
              SizedBox(
                height: 100,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _pickedImages.length,
                  separatorBuilder: (_, _) => SizedBox(width: AppSpacing.xs),
                  itemBuilder: (context, i) => Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusMD,
                        ),
                        child: Image.file(
                          File(_pickedImages[i].path),
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: GestureDetector(
                          onTap: () =>
                              setState(() => _pickedImages.removeAt(i)),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close_rounded,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            AppSpacing.gapMD,

            // ── Owner ─────────────────────────────────────────────
            AgencyFormSectionLabel('Owner'),
            ownersAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Text('$err'),
              data: (owners) => Column(
                children: [
                  DropdownButtonFormField<Owner?>(
                    initialValue: _selectedOwner,
                    decoration: _inputDeco('Select owner'),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('No owner'),
                      ),
                      ...owners.map(
                        (o) =>
                            DropdownMenuItem(value: o, child: Text(o.fullName)),
                      ),
                    ],
                    onChanged: (v) => setState(() => _selectedOwner = v),
                  ),
                  AppSpacing.gapSM,
                  TextButton.icon(
                    onPressed: () => _showAddOwnerSheet(context),
                    icon: const Icon(Icons.person_add_outlined),
                    label: const Text('Add New Owner'),
                  ),
                ],
              ),
            ),

            AppSpacing.gapMD,

            // ── Is Active ─────────────────────────────────────────
            AgencyActiveToggle(
              isActive: _isActive,
              onChanged: (v) => setState(() => _isActive = v),
            ),

            SizedBox(height: AppSpacing.xxl),

            // ── Save button ───────────────────────────────────────
            FilledButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Save Property'),
            ),

            AppSpacing.gapMD,
          ],
        ),
      ),
    );
  }

  void _showAddOwnerSheet(BuildContext context) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final emailCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXL),
        ),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screenMargin,
          AppSpacing.md,
          AppSpacing.screenMargin,
          MediaQuery.of(ctx).viewInsets.bottom + AppSpacing.screenMargin,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Add New Owner', style: context.titleMedium),
            AppSpacing.gapMD,
            TextFormField(
              controller: nameCtrl,
              decoration: _inputDeco('Full Name *'),
            ),
            AppSpacing.gapSM,
            TextFormField(
              controller: phoneCtrl,
              decoration: _inputDeco('Phone *'),
              keyboardType: TextInputType.phone,
            ),
            AppSpacing.gapSM,
            TextFormField(
              controller: emailCtrl,
              decoration: _inputDeco('Email (optional)'),
              keyboardType: TextInputType.emailAddress,
            ),
            AppSpacing.gapMD,
            FilledButton(
              onPressed: () async {
                if (nameCtrl.text.trim().isEmpty ||
                    phoneCtrl.text.trim().isEmpty) {
                  return;
                }
                final owner = await ref
                    .read(agencyOwnersProvider.notifier)
                    .addOwner(
                      fullName: nameCtrl.text.trim(),
                      phone: phoneCtrl.text.trim(),
                      email: emailCtrl.text.trim().isEmpty
                          ? null
                          : emailCtrl.text.trim(),
                    );
                setState(() => _selectedOwner = owner);
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Add Owner'),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDeco(String? hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: context.surfaceContainerLow,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
        borderSide: BorderSide.none,
      ),
    );
  }
}
