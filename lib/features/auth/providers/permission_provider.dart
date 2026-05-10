import 'package:flutter/material.dart';
import 'package:diagfleet_app/features/auth/models/permission_model.dart';

class PermissionProvider extends ChangeNotifier {

  /// 🔐 INTERNAL STATE
  PermissionModel? _permission;

  ////////////////////////////////////////////////////////////
  /// ✅ STANDARD GETTERS (BOTH SUPPORTED)

  /// 🔹 Primary getter (recommended)
  PermissionModel? get permission => _permission;

  /// 🔹 Alias getter (for compatibility with sidebar / old code)
  PermissionModel? get permissions => _permission;

  ////////////////////////////////////////////////////////////
  /// 🔥 SET PERMISSION (OBJECT)

  void setPermission(PermissionModel p) {
    _permission = p;
    notifyListeners();
  }

  ////////////////////////////////////////////////////////////
  /// 🔥 SET FROM MAP (FIRESTORE / API READY)

  void setFromMap(Map<String, dynamic> data) {
    _permission = PermissionModel.fromMap(data);
    notifyListeners();
  }

  ////////////////////////////////////////////////////////////
  /// 🔥 CLEAR (LOGOUT)

  void clear() {
    _permission = null;
    notifyListeners();
  }

  ////////////////////////////////////////////////////////////
  /// 🔥 SAFE CHECK (VERY USEFUL)

  bool hasPermission(bool Function(PermissionModel p) check) {
    if (_permission == null) return false;
    return check(_permission!);
  }
}