class Validators {
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }
    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters long';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    final emailRegExp = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegExp.hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }
    final phoneRegExp = RegExp(r'^[+]?[0-9]{10,15}$');
    if (!phoneRegExp.hasMatch(value.trim().replaceAll(RegExp(r'[^0-9+]'), ''))) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  static String? validateBusinessType(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Business type is required';
    }
    return null;
  }

  static String? validateMessage(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Message is required';
    }
    if (value.trim().length < 10) {
      return 'Message must be at least 10 characters long';
    }
    return null;
  }

  static String? validateServices(List<String> services) {
    if (services.isEmpty) {
      return 'Please select at least one service';
    }
    return null;
  }

  static String? validateBudget(String? value) {
    // Budget is optional, so return null if empty
    return null;
  }
}