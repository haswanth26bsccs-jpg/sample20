/// Reusable input validation helpers.
class Validators {
  static String? validateName(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Name is required.';
    if (v.length < 2) return 'Name must be at least 2 characters.';
    return null;
  }

  static String? validateEmail(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email is required.';
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!regex.hasMatch(v)) return 'Enter a valid email address.';
    return null;
  }

  static String? validatePassword(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password is required.';
    if (v.length < 6) return 'Password must be at least 6 characters.';
    return null;
  }

  static String? validatePhone(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Phone number is required.';
    final digits = v.replaceAll(RegExp(r'[^0-9+]'), '');
    if (digits.length < 3 || digits.length > 16) {
      return 'Enter a valid phone number.';
    }
    return null;
  }

  static String? validateRequiredText(String? value, String label) {
    if ((value?.trim() ?? '').isEmpty) return '$label is required.';
    return null;
  }
}
