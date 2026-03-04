import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InquiryMessageComposer extends StatelessWidget {
  final TextEditingController controller;

  const InquiryMessageComposer({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: 5,
      decoration: InputDecoration(
        hintText:
            "Hi, I'm interested in this property and would like to schedule a viewing...",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD.r),
        ),
      ),
    );
  }
}
