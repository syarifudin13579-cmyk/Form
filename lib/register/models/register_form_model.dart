class RegisterFormModel {
  final String name;
  final String email;
  final String password;
  final String confirmPassword;
  final String role;
  final bool agree;

  RegisterFormModel({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.role,
    required this.agree,
  });

  // Copy with method untuk membuat instance baru dengan beberapa properti yang diubah
  RegisterFormModel copyWith({
    String? name,
    String? email,
    String? password,
    String? confirmPassword,
    String? role,
    bool? agree,
  }) {
    return RegisterFormModel(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      role: role ?? this.role,
      agree: agree ?? this.agree,
    );
  }

  @override
  String toString() {
    return 'RegisterFormModel(name: $name, email: $email, password: $password, role: $role, agree: $agree)';
  }
}
