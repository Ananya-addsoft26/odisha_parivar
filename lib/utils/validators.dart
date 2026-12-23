import 'package:get/get.dart';

/// Input validation helpers for authentication and registration forms.
class Validators {
  Validators._();

  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  static final RegExp _mobileRegex = RegExp(r'^\+?[0-9]{7,15}$');

  /// Validates an email address or mobile number (SRS UC-AUTH-01).
  static String? emailOrMobile(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'val_identifier_required'.tr;
    }
    final sanitizedPhone = trimmed.replaceAll(RegExp(r'[\s-]'), '');
    final isEmail = _emailRegex.hasMatch(trimmed);
    final isPhone = _mobileRegex.hasMatch(sanitizedPhone);

    if (!isEmail && !isPhone) {
      return 'val_identifier_invalid'.tr;
    }
    return null;
  }

  /// Validates a strict email address.
  static String? email(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'val_email_required'.tr;
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'val_email_invalid'.tr;
    }
    return null;
  }

  /// Validates a phone/mobile number.
  static String? mobile(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'val_mobile_required'.tr;
    }
    final sanitizedPhone = trimmed.replaceAll(RegExp(r'[\s-]'), '');
    if (!_mobileRegex.hasMatch(sanitizedPhone)) {
      return 'val_mobile_invalid'.tr;
    }
    return null;
  }

  /// Validates non-empty required text fields.
  static String? requiredText(String? value, String messageKey) {
    if ((value?.trim() ?? '').isEmpty) {
      return messageKey.tr;
    }
    return null;
  }

  /// Validates password presence and minimum length.
  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) {
      return 'val_password_required'.tr;
    }
    if (text.length < 6) {
      return 'val_password_min'.tr;
    }
    return null;
  }

  /// Validates password confirmation matches the original password.
  static String? confirmPassword(String? value, String original) {
    final baseError = password(value);
    if (baseError != null) return baseError;
    if (value != original) {
      return 'val_password_mismatch'.tr;
    }
    return null;
  }
}
