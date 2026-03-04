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
import 'package:chamsou/Agency/properties/view_models/agency_properties_vm.dart';
import 'package:chamsou/Agency/properties/view_models/agency_owners_vm.dart';
import 'package:chamsou/Agency/properties/views/widgets/agency_form_section_label.dart';
import 'package:chamsou/Agency/properties/views/widgets/agency_active_toggle.dart';
import 'package:chamsou/Agency/properties/views/widgets/agency_amenities_field.dart';

class AgencyEditPropertyScreen extends ConsumerStatefulWidget {
  const AgencyEditPropertyScreen({super.key, required this.property});

  final Property property;

  @override
  ConsumerState<AgencyEditPropertyScreen> createState() =>
      _AgencyEditPropertyScreenState();
}

class _AgencyEditPropertyScreenState
    extends ConsumerState<AgencyEditPropertyScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _bedroomsCtrl;
  late final TextEditingController _bathroomsCtrl;
  late final TextEditingController _areaCtrl;
  late final TextEditingController _countryCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _fullAddressCtrl;
  final _amenityInputCtrl = TextEditingController();

  // State
  late String _selectedType;
  late TransactionType _transactionType;
  late PricePeriod _pricePeriod;
  late bool _isActive;
  late List<String> _amenities;

  /// Already-uploaded image URLs (from existing property).
  late List<String> _existingImageUrls;

  /// Newly picked local images (not yet uploaded).
  List<XFile> _pickedImages = [];

  /// Owner selection tracked by ID to avoid lookup issues.
  String? _selectedOwnerId;

  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final p = widget.property;
    _titleCtrl = TextEditingController(text: p.title);
    _descCtrl = TextEditingController(text: p.description ?? '');
    _priceCtrl = TextEditingController(text: p.price.toString());
    _bedroomsCtrl = TextEditingController(text: p.bedrooms.toString());
    _bathroomsCtrl = TextEditingController(text: p.bathrooms.toString());
    _areaCtrl = TextEditingController(text: p.area.toString());
    _countryCtrl = TextEditingController(text: p.country);
    _cityCtrl = TextEditingController(text: p.city);
    _fullAddressCtrl = TextEditingController(text: p.fullAddress ?? '');

    _selectedType = p.propertyType;
    _transactionType = p.transactionType;
    _pricePeriod = p.pricePeriod ?? PricePeriod.monthly;
    _isActive = p.isActive;
    _amenities = List<String>.from(p.amenities);
    _existingImageUrls = List<String>.from(p.images);
    _selectedOwnerId = p.ownerId;
  }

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

      // Upload any newly picked images and append their URLs.
      final newUrls = <String>[];
      for (final xfile in _pickedImages) {
        final bytes = await xfile.readAsBytes();
        final path =
            '$agencyId/${DateTime.now().millisecondsSinceEpoch}_${xfile.name}';
        await SupabaseConfig.client.storage
            .from('property-images')
            .uploadBinary(path, bytes);
        newUrls.add(SupabaseConfig.client.storage
            .from('property-images')
            .getPublicUrl(path));
      }

      final allImages = [..._existingImageUrls, ...newUrls];

      await ref.read(agencyPropertiesProvider.notifier).updateProperty(
        widget.property.id,
        {
          'owner_id': _selectedOwnerId,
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
          'images': allImages,
          'is_active': _isActive,
        },
      );

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error: $e')));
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
        title: const Text('Edit Property'),
        backgroundColor: context.surface,
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2))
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
              validator: (v) =>
                  v == null || v.isEmpty ? 'Required' : null,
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
                    icon: Icon(Icons.sell_outlined)),
                ButtonSegment(
                    value: TransactionType.rent,
                    label: Text('Rent'),
                    icon: Icon(Icons.key_outlined)),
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
              decoration: _inputDeco('e.g. 75000000')
                  .copyWith(suffixText: 'CFA'),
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
                      value: PricePeriod.monthly, label: Text('Monthly')),
                  ButtonSegment(
                      value: PricePeriod.yearly, label: Text('Yearly')),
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
                          FilteringTextInputFormatter.digitsOnly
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
                          FilteringTextInputFormatter.digitsOnly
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
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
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
              label: const Text('Add More Images'),
            ),
            if (_existingImageUrls.isNotEmpty || _pickedImages.isNotEmpty) ...[
              AppSpacing.gapSM,
              SizedBox(
                height: 100,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount:
                      _existingImageUrls.length + _pickedImages.length,
                  separatorBuilder: (_, _) =>
                      SizedBox(width: AppSpacing.xs),
                  itemBuilder: (context, i) {
                    // Existing network images first
                    if (i < _existingImageUrls.length) {
                      return Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(
                                AppSpacing.radiusMD),
                            child: Image.network(
                              _existingImageUrls[i],
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => Container(
                                width: 100,
                                height: 100,
                                color: context.surfaceContainerHighest,
                                child: Icon(Icons.broken_image_outlined,
                                    color: context.onSurfaceVariant),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: GestureDetector(
                              onTap: () => setState(() =>
                                  _existingImageUrls.removeAt(i)),
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: Colors.black54,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.close_rounded,
                                    size: 16, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      );
                    }
                    // Newly picked local images after existing
                    final localIdx = i - _existingImageUrls.length;
                    return Stack(
                      children: [
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMD),
                          child: Image.file(
                            File(_pickedImages[localIdx].path),
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: 4,
                          right: 4,
                          child: GestureDetector(
                            onTap: () => setState(
                                () => _pickedImages.removeAt(localIdx)),
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Colors.black54,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.close_rounded,
                                  size: 16, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],

            AppSpacing.gapMD,

            // ── Owner ─────────────────────────────────────────────
            AgencyFormSectionLabel('Owner'),
            ownersAsync.when(
              loading: () =>
                  const Center(child: CircularProgressIndicator()),
              error: (err, _) => Text('$err'),
              data: (owners) => Column(
                children: [
                  DropdownButtonFormField<String?>(
                    initialValue: _selectedOwnerId,
                    decoration: _inputDeco('Select owner'),
                    items: [
                      const DropdownMenuItem(
                          value: null, child: Text('No owner')),
                      ...owners.map((o) => DropdownMenuItem(
                            value: o.id,
                            child: Text(o.fullName),
                          )),
                    ],
                    onChanged: (v) =>
                        setState(() => _selectedOwnerId = v),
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
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Save Changes'),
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
            top: Radius.circular(AppSpacing.radiusXL)),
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
                setState(() => _selectedOwnerId = owner.id);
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
