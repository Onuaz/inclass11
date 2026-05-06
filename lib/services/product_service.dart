import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductService {
  final CollectionReference _products = FirebaseFirestore.instance.collection('products');

  Stream<QuerySnapshot> streamAll() => _products.orderBy('createdAt', descending: true).snapshots();

  Future<void> create(Product p) => _products.add(p.toMap());

  Future<void> update(String id, Map<String, dynamic> data) => _products.doc(id).update(data);

  Future<void> delete(String id) => _products.doc(id).delete();

  Stream<QuerySnapshot> searchByName(String query) {
    final q = query.toLowerCase();
    return _products
        .where('name', isGreaterThanOrEqualTo: q)
        .where('name', isLessThanOrEqualTo: q + '\uf8ff')
        .snapshots();
  }

  Stream<QuerySnapshot> filterByPrice(double minPrice, double maxPrice) {
    return _products
        .where('price', isGreaterThanOrEqualTo: minPrice)
        .where('price', isLessThanOrEqualTo: maxPrice)
        .snapshots();
  }
}
