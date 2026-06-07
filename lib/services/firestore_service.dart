import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {

  final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  Future<void> addBooking({
    required String venue,
    required String court,
    required int price,
  }) async {

    await _db
        .collection('bookings')
        .add({
      'venue': venue,
      'court': court,
      'price': price,
      'createdAt':
          Timestamp.now(),
    });
  }

  Stream<QuerySnapshot>
      getBookings() {

    return _db
        .collection('bookings')
        .orderBy(
          'createdAt',
          descending: true,
        )
        .snapshots();
  }

  Future<void> updateBooking(
    String docId,
    String venue,
  ) async {

    await _db
        .collection('bookings')
        .doc(docId)
        .update({
      'venue': venue,
    });
  }

  Future<void> deleteBooking(
    String docId,
  ) async {

    await _db
        .collection('bookings')
        .doc(docId)
        .delete();
  }
}