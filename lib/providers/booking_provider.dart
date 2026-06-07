import 'package:flutter/material.dart';
import '../services/firebase_booking_service.dart';

class BookingProvider extends ChangeNotifier {

  final FirebaseBookingService _service =
      FirebaseBookingService();

  List<Map<String, dynamic>>
      _bookings = [];

  List<Map<String, dynamic>>
      get bookings => _bookings;

  Future<void> loadBookings() async {
    _bookings =
        await _service.getBookings();

    notifyListeners();
  }

  Future<void> addBooking(
    String booking,
  ) async {

    await _service.addBooking(
      booking,
    );

    await loadBookings();
  }

  Future<void> updateBooking(
    String key,
    String booking,
  ) async {

    await _service.updateBooking(
      key,
      booking,
    );

    await loadBookings();
  }

  Future<void> deleteBooking(
    String key,
  ) async {

    await _service.deleteBooking(
      key,
    );

    await loadBookings();
  }
}