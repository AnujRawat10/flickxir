import 'package:flutter/services.dart';

class Validators {
  static String? phone(String? v) {
    if (v == null || v.trim().isEmpty) return 'Phone number is required';
    final digits = v.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10 || digits.length > 15) return 'Enter a valid phone number';
    return null;
  }

  static List<TextInputFormatter> digitsOnly([int? max]) => [
        FilteringTextInputFormatter.digitsOnly,
        if (max != null) LengthLimitingTextInputFormatter(max),
      ];
}
