class PhleboModel {
  String id;
  String name;
  String mobile;
  double lat;
  double lng;
  double radius;
  List<String> villages;
  bool isAvailable;

  PhleboModel({
    required this.id,
    required this.name,
    required this.mobile,
    required this.lat,
    required this.lng,
    required this.radius,
    required this.villages,
    required this.isAvailable,
  });
}