class PermissionModel {
  final bool canAssignBooking;
  final bool canAssignPhlebo;
  final bool canAssignRunner;
  final bool canAssignServicePoint;

  final bool canCreateUser;
  final bool canEditUser;
  final bool canDeleteUser;
  final bool canViewAnalytics;

  const PermissionModel({
    this.canAssignBooking = false,
    this.canAssignPhlebo = false,
    this.canAssignRunner = false,
    this.canAssignServicePoint = false,
    this.canCreateUser = false,
    this.canEditUser = false,
    this.canDeleteUser = false,
    this.canViewAnalytics = false,
  });

  /// 🔥 FROM FIRESTORE
  factory PermissionModel.fromMap(Map<String, dynamic>? map) {
    if (map == null) return const PermissionModel();

    return PermissionModel(
      canAssignBooking: map['canAssignBooking'] ?? false,
      canAssignPhlebo: map['canAssignPhlebo'] ?? false,
      canAssignRunner: map['canAssignRunner'] ?? false,
      canAssignServicePoint: map['canAssignServicePoint'] ?? false,

      canCreateUser: map['canCreateUser'] ?? false,
      canEditUser: map['canEditUser'] ?? false,
      canDeleteUser: map['canDeleteUser'] ?? false,
      canViewAnalytics: map['canViewAnalytics'] ?? false,
    );
  }

  /// 🔄 TO FIRESTORE
  Map<String, dynamic> toMap() {
    return {
      'canAssignBooking': canAssignBooking,
      'canAssignPhlebo': canAssignPhlebo,
      'canAssignRunner': canAssignRunner,
      'canAssignServicePoint': canAssignServicePoint,

      'canCreateUser': canCreateUser,
      'canEditUser': canEditUser,
      'canDeleteUser': canDeleteUser,
      'canViewAnalytics': canViewAnalytics,
    };
  }
}