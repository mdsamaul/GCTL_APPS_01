class FormValidators {
  const FormValidators._();

  static String? required(String? value, {String message = 'This field is required'}) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  }

  static String? email(String? value, {String message = 'Enter a valid email'}) {
    if (value == null || value.isEmpty) return null;
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(value) ? null : message;
  }

  static String? minLength(
    String? value, {
    int min = 6,
    String? message,
  }) {
    if (value == null || value.isEmpty) return null;
    return value.length >= min
        ? null
        : (message ?? 'Minimum $min characters required');
  }

  static String? phone(String? value, {String message = 'Enter a valid phone number'}) {
    if (value == null || value.isEmpty) return null;
    final regex = RegExp(r'^\+?[0-9]{10,15}$');
    return regex.hasMatch(value.replaceAll(' ', '')) ? null : message;
  }

  static String? combine(String? value, List<String? Function(String?)> validators) {
    for (final validator in validators) {
      final result = validator(value);
      if (result != null) return result;
    }
    return null;
  }
}
