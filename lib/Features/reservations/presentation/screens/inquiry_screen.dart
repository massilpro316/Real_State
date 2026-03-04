import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Features/reservations/presentation/widgets/inquiry_property_card.dart';
import 'package:chamsou/Features/reservations/presentation/widgets/inquiry_date_time_picker.dart';
import 'package:chamsou/Features/reservations/presentation/widgets/inquiry_message_composer.dart';

class InquiryScreen extends StatefulWidget {
  final Property property;

  const InquiryScreen({super.key, required this.property});

  @override
  State<InquiryScreen> createState() => _InquiryScreenState();
}

class _InquiryScreenState extends State<InquiryScreen> {
  final TextEditingController _messageController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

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

  void _sendInquiry() {
    if (_selectedDate == null || _messageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Inquiry sent successfully!')));
    Navigator.pop(context);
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
                onPressed: _sendInquiry,
                child: const Text('Send Inquiry'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
