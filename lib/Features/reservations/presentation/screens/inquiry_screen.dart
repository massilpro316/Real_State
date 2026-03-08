import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Features/reservations/viewmodel/reservations_vm.dart';
import 'package:chamsou/Features/reservations/presentation/widgets/inquiry_property_card.dart';
import 'package:chamsou/Features/reservations/presentation/widgets/inquiry_date_time_picker.dart';
import 'package:chamsou/Features/reservations/presentation/widgets/inquiry_message_composer.dart';

class InquiryScreen extends ConsumerStatefulWidget {
  final Property property;

  const InquiryScreen({super.key, required this.property});

  @override
  ConsumerState<InquiryScreen> createState() => _InquiryScreenState();
}

class _InquiryScreenState extends ConsumerState<InquiryScreen> {
  final TextEditingController _messageController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  bool _sending = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 60)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  Future<void> _sendInquiry() async {
    if (_selectedDate == null || _messageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }
    setState(() => _sending = true);
    try {
      await ref.read(reservationsProvider.notifier).create(
            propertyId: widget.property.id,
            agencyId: widget.property.agencyId,
            date: _selectedDate!,
            time: _selectedTime ?? TimeOfDay.now(),
            message: _messageController.text.trim(),
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Inquiry sent successfully!')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.surface,
      appBar: AppBar(
        title: const Text('Contact '),
        backgroundColor: context.surface,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenMargin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InquiryPropertyCard(property: widget.property),
            AppSpacing.gapLG,
            Text('Preferred Viewing Date', style: context.titleMedium),
            AppSpacing.gapSM,
            InquiryDateTimePicker(
              selectedDate: _selectedDate,
              selectedTime: _selectedTime,
              onSelectDate: _selectDate,
              onSelectTime: _selectTime,
            ),
            AppSpacing.gapLG,
            Text('Your Message', style: context.titleMedium),
            AppSpacing.gapSM,
            InquiryMessageComposer(controller: _messageController),
            AppSpacing.gapXL,
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _sending ? null : _sendInquiry,
                child: _sending
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Send Inquiry'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
