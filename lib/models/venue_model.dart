class VenueModel {
  final String id;
  final String name;
  final String owner;
  final String location;
  final String distance;
  final int price;
  final double rating;
  final int totalReviews;
  final int totalCourts;
  final int availableSlots;
  final int imageColor;
  final List<String> facilities;
  final bool isTopPick;
  final List<CourtModel> courts;

  VenueModel({
    required this.id,
    required this.name,
    required this.owner,
    required this.location,
    required this.distance,
    required this.price,
    required this.rating,
    required this.totalReviews,
    required this.totalCourts,
    required this.availableSlots,
    required this.imageColor,
    required this.facilities,
    required this.isTopPick,
    required this.courts,
  });
}

class CourtModel {
  final String id;
  final String name;
  final String type;
  final List<SlotModel> slots;

  CourtModel({
    required this.id,
    required this.name,
    required this.type,
    required this.slots,
  });
}

class SlotModel {
  final String time;
  final bool isBooked;

  SlotModel({required this.time, required this.isBooked});
}
