/// User-related models for Rythu Connect.
///
/// Defines a minimal representation of a user and role for onboarding.
class UserProfile {
  UserProfile({
    required this.displayName,
    required this.role,
  });

  final String displayName;
  final UserRole role;
}

/// The role of the user within the app.
enum UserRole {
  farmer,
  buyer,
}

