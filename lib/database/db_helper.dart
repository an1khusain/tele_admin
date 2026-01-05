import 'package:admin/models/brand_model.dart';
import 'package:admin/models/telescope_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class DbHelper {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static final String _collectionAdmin = 'Admins';
  static final String _collectionTelescope = 'Telescopes';
  static final String _collectionBrand = 'Brands';

  static Future<bool> isAdmin(String uid) async {
    final snapshot = await _db.collection(_collectionAdmin).doc(uid).get();
    return snapshot.exists;
  }

  static Future<void> addBrand(Brand brand) async {
    final doc = _db.collection(_collectionBrand).doc();
    brand.id = doc.id;
    return doc.set(brand.toJson());
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getAllBrands() {
    return _db.collection(_collectionBrand).snapshots();
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getAllTelescopes() =>
      _db.collection(_collectionTelescope).snapshots();

  static Future<void> addTelescope(Telescope telescope) async {
    final doc = _db.collection(_collectionTelescope).doc();
    telescope.id = doc.id;
    return doc.set(telescope.toJson());
  }

  static updateTelescopeField(String id, Map<String, dynamic> map) {
    return _db.collection(_collectionTelescope).doc(id).update(map);
  }

  static Future<void> deleteTelescope(Telescope telescope) async {
    final doc = _db.collection(_collectionTelescope).doc(telescope.id);
    return doc.delete();
  }
}