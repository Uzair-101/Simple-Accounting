//============Email Validation Function=================
String? emailValidator(String? value) {
  if (value == null || value.isEmpty) {
    return 'Email is required';
  }
  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  if (!emailRegex.hasMatch(value)) {
    return 'Enter a valid email';
  }
  return null;
}

//=============Password Validation Function===============

String? passwordValidator(String? value) {
  if (value == null || value.isEmpty) {
    return 'Password is required';
  } else if (value.length < 6) {
    return 'Password must be at least 6 characters';
  }
  return null;
}

//============Confirm Password Validation Function=================
String? confirmPasswordValidator(String? value, String password) {
  if (value == null || value.isEmpty) {
    return 'Please confirm your password';
  }
  if (value != password) {
    return 'Passwords do not match';
  }
  return null;
}

//=============Organization Name Validation Function==================
String? organizationNameValidator(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Organization name is required';
  }
  if (value.trim().length < 3) {
    return 'Name must be at least 3 characters long';
  }
  if (!RegExp(r"^[a-zA-Z0-9\s&\-.]+$").hasMatch(value.trim())) {
    return 'Invalid characters in organization name';
  }
  return null;
}
