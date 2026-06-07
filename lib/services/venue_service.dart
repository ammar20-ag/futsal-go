import '../data/dummy_data.dart';
import '../models/venue_model.dart';

class VenueService {
  Future<List<VenueModel>> getVenues() async {
    // simulasi request API/database

    await Future.delayed(
      const Duration(seconds: 2),
    );

    return DummyData.venues;
  }
}