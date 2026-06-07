import 'package:firebase_database/firebase_database.dart';

class FirebaseBookingService {

  final DatabaseReference _bookingRef =
      FirebaseDatabase.instance.ref(
        "bookings",
      );

  Future<void> addBooking(
    String booking,
  ) async {

    await _bookingRef.push().set({
      "name": booking,
    });
  }

  Future<void> updateBooking(
    String key,
    String booking,
  ) async {

    await _bookingRef.child(key).update({
      "name": booking,
    });
  }

  Future<void> deleteBooking(
    String key,
  ) async {

    await _bookingRef.child(key).remove();
  }

  Future<List<Map<String, dynamic>>>
      getBookings() async {

    final snapshot =
        await _bookingRef.get();

    if (!snapshot.exists) {
      return [];
    }

    final data =
        Map<String, dynamic>.from(
      snapshot.value as Map,
    );

    return data.entries.map((e) {
      return {
        "key": e.key,
        "name": e.value["name"],
      };
    }).toList();
  }
}