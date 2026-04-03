import 'trip.dart';
import 'stay.dart';

class Booking {
  final String id;
  final String? stayId;
  final String? tripId;
  final DateTime startDate;
  final DateTime endDate;
  final double totalCost;
  final Stay? stay; // Populated for UI
  final Trip? trip; // Populated for UI

  Booking({
    required this.id,
    this.stayId,
    this.tripId,
    required this.startDate,
    required this.endDate,
    required this.totalCost,
    this.stay,
    this.trip,
  });
}
