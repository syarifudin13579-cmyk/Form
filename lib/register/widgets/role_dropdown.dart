import 'package:flutter/material.dart';

class RoleDropdown extends StatelessWidget {
  final String value;
  final Function(String?) onChanged;
  final List<String> roles;

  const RoleDropdown({
    super.key,
    required this.value,
    required this.onChanged,
    this.roles = const ["User", "Admin"],
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      items: roles
          .map(
            (role) => DropdownMenuItem(
              value: role,
              child: Text(role),
            ),
          )
          .toList(),
      onChanged: onChanged,
      decoration: const InputDecoration(
        labelText: "Role",
        border: OutlineInputBorder(),
      ),
    );
  }
}
