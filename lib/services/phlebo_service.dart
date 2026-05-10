class PhleboService {
  final _db = FirebaseFirestore.instance;

  Future<void> addPhlebo(Map<String, dynamic> data) async {
    await _db.collection('phlebos').add(data);
  }

  Stream<QuerySnapshot> getPhlebos() {
    return _db.collection('phlebos').snapshots();
  }
}