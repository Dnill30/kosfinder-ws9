import 'package:flutter/material.dart';

class RoleGuard extends StatelessWidget {
  final String role;
  final List<String> allowedRoles;
  final Widget child;
  final Widget fallback;

  const RoleGuard({
    super.key,
    required this.role,
    required this.allowedRoles,
    required this.child,
    this.fallback = const SizedBox.shrink(),
  });

  @override
  Widget build(BuildContext context) {
    if (allowedRoles.contains(role)) {
      return child;
    }
    return fallback;
  }
}