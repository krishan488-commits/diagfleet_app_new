class PermissionModel {
  final bool canAssignBooking;
  final bool canCreateUser;
  final bool canDeleteUser;
  final bool canViewAnalytics;

  PermissionModel({
    required this.canAssignBooking,
    required this.canCreateUser,
    required this.canDeleteUser,
    required this.canViewAnalytics,
  });

  factory PermissionModel.fromMap(Map<String, dynamic>? data) {
    return PermissionModel(
      canAssignBooking: data?["canAssignBooking"] ?? false,
      canCreateUser: data?["canCreateUser"] ?? false,
      canDeleteUser: data?["canDeleteUser"] ?? false,
      canViewAnalytics: data?["canViewAnalytics"] ?? false,
    );
  }
}