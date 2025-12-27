enum UserRole {
  manager,
  staff,
}

extension UserRoleExtension on UserRole {
  String get displayName {
    switch (this) {
      case UserRole.manager:
        return 'Manager';
      case UserRole.staff:
        return 'Staff';
    }
  }
}

