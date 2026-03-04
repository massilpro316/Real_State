import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InquiryDateTimePicker extends StatelessWidget {
  final DateTime? selectedDate;
  final TimeOfDay? selectedTime;
  final VoidCallback onSelectDate;
  final VoidCallback onSelectTime;

  const InquiryDateTimePicker({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.onSelectDate,
    required this.onSelectTime,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _PickerTile(
          icon: Icons.calendar_today,
          label: selectedDate != null
              ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
              : 'Select Date',
          onTap: onSelectDate,
        )),
        AppSpacing.hGapSM,
        Expanded(child: _PickerTile(
          icon: Icons.access_time,
          label: selectedTime != null
              ? selectedTime!.format(context)
              : 'Select Time',
          onTap: onSelectTime,
        )),
      ],
    );
  }
}

class _PickerTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _PickerTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: context.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD.r),
        ),
        child: Row(
          children: [
            Icon(icon, color: context.primary),
            AppSpacing.hGapSM,
            Text(label, style: context.bodyMedium),
          ],
        ),
      ),
    );
  }
}
