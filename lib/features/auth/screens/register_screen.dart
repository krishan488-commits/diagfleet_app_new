import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final stateCtrl = TextEditingController(text: "Haryana");
  final districtCtrl = TextEditingController();
  final blockCtrl = TextEditingController();
  final villageCtrl = TextEditingController();
  final pincodeCtrl = TextEditingController();
  final reportsToAdminCtrl = TextEditingController();
  final reportsToStateCtrl = TextEditingController();
  final reportsToDistrictCtrl = TextEditingController();
  final reportsToBdeCtrl = TextEditingController();
  final reportsToServicePointCtrl = TextEditingController();

  bool isLoading = false;
  bool obscurePassword = true;

  String selectedTitle = "Mr";
  String selectedRoleCode = "RUN";

  bool canCreateUser = false;
  bool canEditUser = false;
  bool canDeleteUser = false;
  bool canAssignBooking = true;
  bool canAssignPhlebo = false;
  bool canAssignRunner = false;
  bool canAssignServicePoint = false;
  bool canViewAnalytics = false;

  static const roleLabels = {
    "ADM": "Admin",
    "SH": "State Head",
    "DH": "District Head",
    "BDE": "BDE",
    "SP": "Service Point",
    "PHL": "Phlebo",
    "RUN": "Runner",
    "HM": "Health Mitra",
    "FIN": "Finance",
    "LAB": "Lab",
  };

  @override
  void dispose() {
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    emailCtrl.dispose();
    passCtrl.dispose();
    mobileCtrl.dispose();
    stateCtrl.dispose();
    districtCtrl.dispose();
    blockCtrl.dispose();
    villageCtrl.dispose();
    pincodeCtrl.dispose();
    reportsToAdminCtrl.dispose();
    reportsToStateCtrl.dispose();
    reportsToDistrictCtrl.dispose();
    reportsToBdeCtrl.dispose();
    reportsToServicePointCtrl.dispose();
    super.dispose();
  }

  String get fullName {
    return [
      firstNameCtrl.text.trim(),
      lastNameCtrl.text.trim(),
    ].where((part) => part.isNotEmpty).join(" ");
  }

  String? _required(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return "$label is required";
    }
    return null;
  }

  String? _emailValidator(String? value) {
    final text = value?.trim() ?? "";
    if (text.isEmpty) return "Email is required";
    if (!text.contains("@") || !text.contains(".")) return "Enter valid email";
    return null;
  }

  String? _passwordValidator(String? value) {
    final text = value ?? "";
    if (text.isEmpty) return "Password is required";
    if (text.length < 6) return "Minimum 6 characters required";
    return null;
  }

  String? _mobileValidator(String? value) {
    final text = value?.trim() ?? "";
    if (text.isEmpty) return "Mobile is required";
    if (text.length != 10) return "Enter 10 digit mobile number";
    return null;
  }

  String? _pincodeValidator(String? value) {
    final text = value?.trim() ?? "";
    if (text.isEmpty) return null;
    if (text.length != 6) return "Enter 6 digit pincode";
    return null;
  }

  String? _nullableText(TextEditingController controller) {
    final text = controller.text.trim();
    return text.isEmpty ? null : text;
  }

  List<String> _searchKeywords(String userId) {
    return {
      firstNameCtrl.text.trim().toLowerCase(),
      lastNameCtrl.text.trim().toLowerCase(),
      fullName.toLowerCase(),
      mobileCtrl.text.trim(),
      emailCtrl.text.trim().toLowerCase(),
      roleLabels[selectedRoleCode]!.toLowerCase(),
      selectedRoleCode.toLowerCase(),
      userId.toLowerCase(),
    }.where((item) => item.isNotEmpty).toList();
  }

  Future<void> register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailCtrl.text.trim(),
        password: passCtrl.text.trim(),
      );

      final uid = credential.user!.uid;
      final userId =
          "$selectedRoleCode-${DateTime.now().millisecondsSinceEpoch}";

      await FirebaseFirestore.instance.collection("users").doc(uid).set({
        "uid": uid,
        "userId": userId,
        "title": selectedTitle,
        "firstName": firstNameCtrl.text.trim(),
        "lastName": lastNameCtrl.text.trim(),
        "fullName": fullName,
        "email": emailCtrl.text.trim(),
        "mobile": mobileCtrl.text.trim(),
        "role": roleLabels[selectedRoleCode],
        "roleCode": selectedRoleCode,
        "state": _nullableText(stateCtrl),
        "district": _nullableText(districtCtrl),
        "block": _nullableText(blockCtrl),
        "village": _nullableText(villageCtrl),
        "pincode": _nullableText(pincodeCtrl),
        "reportsToAdmin": _nullableText(reportsToAdminCtrl),
        "reportsToState": _nullableText(reportsToStateCtrl),
        "reportsToDistrict": _nullableText(reportsToDistrictCtrl),
        "reportsToBde": _nullableText(reportsToBdeCtrl),
        "reportsToServicePoint": _nullableText(reportsToServicePointCtrl),
        "isActive": false,
        "isApproved": false,
        "isVerified": false,
        "status": "pending",
        "permissions": {
          "canCreateUser": canCreateUser,
          "canEditUser": canEditUser,
          "canDeleteUser": canDeleteUser,
          "canAssignBooking": canAssignBooking,
          "canAssignPhlebo": canAssignPhlebo,
          "canAssignRunner": canAssignRunner,
          "canAssignServicePoint": canAssignServicePoint,
          "canViewAnalytics": canViewAnalytics,
        },
        "searchKeywords": _searchKeywords(userId),
        "createdAt": FieldValue.serverTimestamp(),
        "updatedAt": FieldValue.serverTimestamp(),
        "lastLogin": null,
        "lastLoginAt": null,
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("User created. Approval is pending."),
        ),
      );

      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      String message = "Registration failed";

      if (e.code == "email-already-in-use") {
        message = "Email already registered";
      }
      if (e.code == "weak-password") {
        message = "Password too weak";
      }
      if (e.code == "invalid-email") {
        message = "Invalid email";
      }

      _show(message);
    } catch (e) {
      _show(e.toString().replaceAll("Exception: ", ""));
    }

    if (mounted) {
      setState(() => isLoading = false);
    }
  }

  void _show(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final compact = width < 760;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF111827),
        elevation: 0.5,
        title: const Text("Create User"),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 16 : 32,
              vertical: 24,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1040),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeaderCard(compact: compact),
                    const SizedBox(height: 18),
                    _Section(
                      title: "Identity",
                      icon: Icons.badge_outlined,
                      children: [
                        _FieldSlot(
                          compact: compact,
                          child: DropdownButtonFormField<String>(
                            value: selectedTitle,
                            decoration: _input("Title", Icons.person_outline),
                            items: const ["Mr", "Mrs", "Ms", "Dr"]
                                .map(
                                  (title) => DropdownMenuItem(
                                    value: title,
                                    child: Text(title),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) => setState(
                              () => selectedTitle = value ?? selectedTitle,
                            ),
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: firstNameCtrl,
                            textInputAction: TextInputAction.next,
                            decoration: _input("First Name", Icons.person),
                            validator: (value) =>
                                _required(value, "First name"),
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: lastNameCtrl,
                            textInputAction: TextInputAction.next,
                            decoration: _input("Last Name", Icons.person),
                            validator: (value) => _required(value, "Last name"),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _Section(
                      title: "Contact & Login",
                      icon: Icons.lock_outline,
                      children: [
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: emailCtrl,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            decoration: _input("Email", Icons.email_outlined),
                            validator: _emailValidator,
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: mobileCtrl,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.next,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            decoration: _input("Mobile", Icons.phone_outlined),
                            validator: _mobileValidator,
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: passCtrl,
                            obscureText: obscurePassword,
                            decoration:
                                _input("Password", Icons.key_outlined).copyWith(
                              suffixIcon: IconButton(
                                icon: Icon(
                                  obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                                onPressed: () => setState(
                                  () => obscurePassword = !obscurePassword,
                                ),
                              ),
                            ),
                            validator: _passwordValidator,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _Section(
                      title: "Role & Location",
                      icon: Icons.location_city_outlined,
                      children: [
                        _FieldSlot(
                          compact: compact,
                          child: DropdownButtonFormField<String>(
                            value: selectedRoleCode,
                            decoration: _input("Role", Icons.work_outline),
                            items: roleLabels.entries
                                .map(
                                  (entry) => DropdownMenuItem(
                                    value: entry.key,
                                    child:
                                        Text("${entry.value} (${entry.key})"),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) => setState(
                              () =>
                                  selectedRoleCode = value ?? selectedRoleCode,
                            ),
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: stateCtrl,
                            textInputAction: TextInputAction.next,
                            decoration: _input("State", Icons.map_outlined),
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: districtCtrl,
                            textInputAction: TextInputAction.next,
                            decoration:
                                _input("District", Icons.apartment_outlined),
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: blockCtrl,
                            textInputAction: TextInputAction.next,
                            decoration: _input("Block", Icons.grid_view),
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: villageCtrl,
                            textInputAction: TextInputAction.next,
                            decoration:
                                _input("Village", Icons.holiday_village),
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: pincodeCtrl,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(6),
                            ],
                            decoration:
                                _input("Pincode", Icons.pin_drop_outlined),
                            validator: _pincodeValidator,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _Section(
                      title: "Reporting",
                      icon: Icons.account_tree_outlined,
                      children: [
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: reportsToAdminCtrl,
                            decoration: _input(
                                "Reports To Admin", Icons.supervisor_account),
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: reportsToStateCtrl,
                            decoration: _input(
                              "Reports To State",
                              Icons.account_tree_outlined,
                            ),
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: reportsToDistrictCtrl,
                            decoration: _input(
                              "Reports To District",
                              Icons.account_tree_outlined,
                            ),
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: reportsToBdeCtrl,
                            decoration: _input(
                              "Reports To BDE",
                              Icons.account_tree_outlined,
                            ),
                          ),
                        ),
                        _FieldSlot(
                          compact: compact,
                          child: TextFormField(
                            controller: reportsToServicePointCtrl,
                            decoration: _input(
                              "Reports To Service Point",
                              Icons.account_tree_outlined,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _Section(
                      title: "Permissions",
                      icon: Icons.admin_panel_settings_outlined,
                      children: [
                        _PermissionTile(
                          label: "Create User",
                          value: canCreateUser,
                          onChanged: (value) =>
                              setState(() => canCreateUser = value),
                        ),
                        _PermissionTile(
                          label: "Edit User",
                          value: canEditUser,
                          onChanged: (value) =>
                              setState(() => canEditUser = value),
                        ),
                        _PermissionTile(
                          label: "Delete User",
                          value: canDeleteUser,
                          onChanged: (value) =>
                              setState(() => canDeleteUser = value),
                        ),
                        _PermissionTile(
                          label: "Assign Booking",
                          value: canAssignBooking,
                          onChanged: (value) =>
                              setState(() => canAssignBooking = value),
                        ),
                        _PermissionTile(
                          label: "Assign Phlebo",
                          value: canAssignPhlebo,
                          onChanged: (value) =>
                              setState(() => canAssignPhlebo = value),
                        ),
                        _PermissionTile(
                          label: "Assign Runner",
                          value: canAssignRunner,
                          onChanged: (value) =>
                              setState(() => canAssignRunner = value),
                        ),
                        _PermissionTile(
                          label: "Assign Service Point",
                          value: canAssignServicePoint,
                          onChanged: (value) =>
                              setState(() => canAssignServicePoint = value),
                        ),
                        _PermissionTile(
                          label: "View Analytics",
                          value: canViewAnalytics,
                          onChanged: (value) =>
                              setState(() => canViewAnalytics = value),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    _SubmitBar(
                      isLoading: isLoading,
                      onSubmit: register,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 20),
      filled: true,
      fillColor: const Color(0xFFF9FAFB),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.4),
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  final bool compact;

  const _HeaderCard({required this.compact});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 18 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.person_add_alt_1,
              color: Color(0xFF2563EB),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Professional User Registration",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF111827),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Create a Firebase Auth user and matching Firestore profile with role, reporting, location, and permissions.",
                  style: TextStyle(
                    height: 1.4,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _Section({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: const Color(0xFF2563EB)),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: children,
          ),
        ],
      ),
    );
  }
}

class _FieldSlot extends StatelessWidget {
  final bool compact;
  final Widget child;

  const _FieldSlot({
    required this.compact,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: compact ? double.infinity : 315,
      child: child,
    );
  }
}

class _PermissionTile extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _PermissionTile({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 232,
      child: SwitchListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        title: Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        value: value,
        activeColor: const Color(0xFF2563EB),
        onChanged: onChanged,
      ),
    );
  }
}

class _SubmitBar extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onSubmit;

  const _SubmitBar({
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              "New users are saved as pending until approved, activated, and verified.",
              style: TextStyle(color: Color(0xFF6B7280)),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            height: 48,
            child: FilledButton.icon(
              onPressed: isLoading ? null : onSubmit,
              icon: isLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.check_circle_outline),
              label: Text(isLoading ? "Creating..." : "Create User"),
            ),
          ),
        ],
      ),
    );
  }
}
