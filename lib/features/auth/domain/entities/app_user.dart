/// Application role enforced in Supabase `public.user_profiles` via RLS.
enum UserRole {
  student('Student'),
  staff('Staff'),
  admin('Admin');

  const UserRole(this.label);

  final String label;

  bool get isStaff => this == UserRole.staff || this == UserRole.admin;

  static UserRole fromWire(String? value) {
    return switch (value) {
      'staff' => UserRole.staff,
      'admin' => UserRole.admin,
      _ => UserRole.student,
    };
  }
}

class AppUser {
  const AppUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.role,
  });

  final String id;
  final String email;
  final String displayName;
  final UserRole role;

  bool get isStaff => role.isStaff;
}
