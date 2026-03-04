import 'package:flutter/material.dart';

extension FormattingExtension on BuildContext {
  String formatPrice(num price) {
    if (price >= 1000000000) {
      return '${(price / 1000000000).toStringAsFixed(1)}B CFA';
    } else if (price >= 1000000) {
      return '${(price / 1000000).toStringAsFixed(0)}M CFA';
    }
    return '${price.toInt()} CFA';
  }

  String formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String formatTime(TimeOfDay time) {
    final h = time.hour.toString().padLeft(2, '0');
    final m = time.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}
