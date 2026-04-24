import 'package:flutter/material.dart';
import '../controllers/register_controller.dart';
import '../widgets/name_field.dart';
import '../widgets/email_field.dart';
import '../widgets/password_field.dart';
import '../widgets/role_dropdown.dart';
import '../widgets/agreement_checkbox.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _controller = RegisterController();

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  late String _role;
  late bool _agree;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    _role = "User";
    _agree = false;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleRegister() {
    if (_formKey.currentState!.validate() && _agree) {
      // Update form data di controller
      _controller.updateForm(
        _controller.formData.copyWith(
          name: nameController.text,
          email: emailController.text,
          password: passwordController.text,
          role: _role,
          agree: _agree,
        ),
      );

      // Tampilkan success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Registrasi Berhasil"),
          duration: Duration(seconds: 2),
        ),
      );

      // Reset form
      _resetForm();
    } else if (!_agree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Harap setujui syarat & ketentuan"),
        ),
      );
    }
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    setState(() {
      _role = "User";
      _agree = false;
    });
    _controller.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Registrasi"),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Nama Field
              NameField(
                controller: nameController,
                validator: _controller.validateName,
              ),
              const SizedBox(height: 15),

              // Email Field
              EmailField(
                controller: emailController,
                validator: _controller.validateEmail,
              ),
              const SizedBox(height: 15),

              // Password Field
              PasswordField(
                controller: passwordController,
                validator: _controller.validatePassword,
                label: "Password",
              ),
              const SizedBox(height: 15),

              // Confirm Password Field
              PasswordField(
                controller: confirmPasswordController,
                validator: (value) =>
                    _controller.validateConfirmPassword(
                  value,
                  passwordController.text,
                ),
                label: "Konfirmasi Password",
              ),
              const SizedBox(height: 15),

              // Role Dropdown
              RoleDropdown(
                value: _role,
                onChanged: (value) {
                  setState(() {
                    _role = value!;
                  });
                },
              ),
              const SizedBox(height: 10),

              // Agreement Checkbox
              AgreementCheckbox(
                value: _agree,
                onChanged: (value) {
                  setState(() {
                    _agree = value!;
                  });
                },
              ),
              const SizedBox(height: 20),

              // Register Button
              ElevatedButton(
                onPressed: _handleRegister,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    "Daftar",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
