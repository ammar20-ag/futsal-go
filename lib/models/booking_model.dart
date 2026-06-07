enum BookingStatus { confirmed, pending, completed, cancelled }

class BookingModel {
  final String id;
  final String venueName;
  final String courtName;
  final String date;
  final String time;
  final int totalPrice;
  final BookingStatus status;
  final List<String> players;

  BookingModel({
    required this.id,
    required this.venueName,
    required this.courtName,
    required this.date,
    required this.time,
    required this.totalPrice,
    required this.status,
    required this.players,
  });
}
