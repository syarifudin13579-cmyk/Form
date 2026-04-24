import '../models/register_form_model.dart';

class RegisterController {
  late RegisterFormModel _formData;

  RegisterController() {
    _formData = RegisterFormModel(
      name: '',
      email: '',
      password: '',
      confirmPassword: '',
      role: 'User',
      agree: false,
    );
  }

  RegisterFormModel get formData => _formData;

  /// Update nilai form
  void updateForm(RegisterFormModel data) {
    _formData = data;
  }

  /// Validasi nama
  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return "Nama wajib diisi";
    }
    if (value.length < 3) {
      return "Nama minimal 3 karakter";
    }
    return null;
  }

  /// Validasi email
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Email wajib diisi";
    }
    if (!value.contains("@") || !value.contains(".")) {
      return "Format email tidak valid";
    }
    return null;
  }

  /// Validasi password
  String? validatePassword(String? value) {
    if (value == null || value.length < 6) {
      return "Password minimal 6 karakter";
    }
    return null;
  }

  /// Validasi confirm password
  String? validateConfirmPassword(String? value, String password) {
    if (value != password) {
      return "Password tidak sama";
    }
    return null;
  }

  /// Validasi keseluruhan form
  bool isFormValid({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    required bool agree,
  }) {
    return validateName(name) == null &&
        validateEmail(email) == null &&
        validatePassword(password) == null &&
        validateConfirmPassword(confirmPassword, password) == null &&
        agree == true;
  }

  /// Reset form
  void reset() {
    _formData = RegisterFormModel(
      name: '',
      email: '',
      password: '',
      confirmPassword: '',
      role: 'User',
      agree: false,
    );
  }
}
