import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String bookingKey =
      'booking_history';

  // CREATE
  Future<void> saveBooking(
      String booking) async {
    final prefs =
        await SharedPreferences.getInstance();

    final bookings =
        prefs.getStringList(
              bookingKey,
            ) ??
            [];

    bookings.add(booking);

    await prefs.setStringList(
      bookingKey,
      bookings,
    );
  }

  // READ
  Future<List<String>> getBookings()
      async {
    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getStringList(
          bookingKey,
        ) ??
        [];
  }

  // UPDATE
  Future<void> updateBooking(
    int index,
    String newBooking,
  ) async {
    final prefs =
        await SharedPreferences.getInstance();

    final bookings =
        prefs.getStringList(
              bookingKey,
            ) ??
            [];

    if (index >= 0 &&
        index < bookings.length) {
      bookings[index] =
          newBooking;

      await prefs.setStringList(
        bookingKey,
        bookings,
      );
    }
  }

  // DELETE
  Future<void> deleteBooking(
    int index,
  ) async {
    final prefs =
        await SharedPreferences.getInstance();

    final bookings =
        prefs.getStringList(
              bookingKey,
            ) ??
            [];

    if (index >= 0 &&
        index < bookings.length) {
      bookings.removeAt(index);

      await prefs.setStringList(
        bookingKey,
        bookings,
      );
    }
  }

  Future<void> clearBookings()
      async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.remove(
      bookingKey,
    );
  }
}