/// Shared form validators and input normalizers used across the app.
abstract final class Validator {
  static final RegExp _mobileRegExp = RegExp(r'^\+?\d{10,15}$');

  /// Strips spaces and hyphens from a mobile number string.
  static String normalizeMobile(String value) =>
      value.replaceAll(RegExp(r'[\s\-]'), '').trim();

  /// Validates that a person's name is non-empty.
  static String? name(String? value) {
    if ((value?.trim() ?? '').isEmpty) {
      return 'Please enter your name';
    }
    return null;
  }

  /// Validates a mobile number (10 to 15 digits, optional leading `+`).
  static String? mobile(String? value) {
    final normalized = normalizeMobile(value ?? '');
    if (normalized.isEmpty) {
      return 'Please enter your mobile number';
    }
    if (!_mobileRegExp.hasMatch(normalized)) {
      return 'Enter a valid mobile number';
    }
    return null;
  }

  /// Validates a new password (non-empty and at least 6 characters).
  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) {
      return 'Please enter a password';
    }
    if (text.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  /// Validates that a password has been entered (used for login).
  static String? requiredPassword(String? value) {
    if ((value ?? '').isEmpty) {
      return 'Please enter your password';
    }
    return null;
  }

  /// Validates a group name (3 to 100 characters).
  static String? groupName(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) {
      return 'Please enter a group name';
    }
    if (text.length < 3) {
      return 'Group name must be at least 3 characters';
    }
    if (text.length > 100) {
      return 'Group name must be at most 100 characters';
    }
    return null;
  }
}
