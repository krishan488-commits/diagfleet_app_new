import '../../features/auth/models/permission_model.dart';

/// 🔥 CENTRAL PERMISSION ENGINE
class PermissionConfig {

  /// 🔹 MAP BASED PERMISSION HANDLER (SCALABLE)
  static final Map<String, bool Function(PermissionModel)> _rules = {

    /// 👤 USER MANAGEMENT
    "CREATE_USER": (p) => p.canCreateUser,

    /// 📊 ANALYTICS
    "VIEW_ANALYTICS": (p) => p.canViewAnalytics,

    /// 💰 FINANCE
    "VIEW_FINANCE": (p) => p.canViewAnalytics,

    /// 🔧 FUTURE READY
    // "EDIT_BOOKING": (p) => p.canEditBooking,
    // "DELETE_BOOKING": (p) => p.canDeleteBooking,
  };

  //////////////////////////////////////////////////////////////

  /// 🔥 MAIN CHECK FUNCTION
  static bool check(String key, PermissionModel p) {
    final rule = _rules[key];

    /// 🔹 अगर rule define नहीं है → allow (safe default)
    if (rule == null) return true;

    return rule(p);
  }

  //////////////////////////////////////////////////////////////

  /// 🔥 SAFE CHECK (NULL SAFE)
  static bool checkSafe(String key, PermissionModel? p) {
    if (p == null) return false;
    return check(key, p);
  }

  //////////////////////////////////////////////////////////////

  /// 🔥 DEBUG / LOGGING (OPTIONAL)
  static void debugPermissions(PermissionModel p) {
    for (var entry in _rules.entries) {
      final result = entry.value(p);
      // ignore: avoid_print
      print("🔐 ${entry.key} → $result");
    }
  }
}